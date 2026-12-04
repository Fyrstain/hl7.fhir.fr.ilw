#!/usr/bin/env python3
"""Check EU inheritance and FR Core imposeProfile with positive and negative cases.

Requires standalone HL7 validator_cli.jar 7.0.9. Synthetic example.org URLs are
explicitly allowed, as in Publisher example validation; no invariant is disabled.
The mutant omits PI.use and does not declare any profile in meta.profile.
"""
from copy import deepcopy
from pathlib import Path
import hashlib
import json
import os
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
GENERATED = ROOT / 'fsh-generated/resources'
QA = ROOT / 'qa/profile-validation'
VALIDATOR = Path(os.environ.get('VALIDATOR_JAR', str(ROOT / 'input-cache/validator_cli.jar')))
VALIDATOR_SHA256 = '231fad8b6787b29c78d58057aec29210261c1c2c7436669fb8283e76a5b0c350'
ILW = 'http://hl7.fr/fhir/fr/ilw/StructureDefinition/'
EU_BASE = 'http://hl7.eu/fhir/base/StructureDefinition/'
EU_LAB = 'http://hl7.eu/fhir/laboratory/StructureDefinition/'
FR = 'https://hl7.fr/ig/fhir/core/StructureDefinition/'
IMPOSE = 'http://hl7.org/fhir/StructureDefinition/structuredefinition-imposeProfile'
PROFILES = {
    'fr-ilw-patient': (EU_BASE + 'patient-eu-core', 'fr-core-patient'),
    'fr-ilw-organization': (EU_BASE + 'organization-eu-core', 'fr-core-organization'),
    'fr-ilw-practitioner': (EU_BASE + 'practitioner-eu-core', 'fr-core-practitioner'),
    'fr-ilw-practitioner-role': (EU_BASE + 'practitionerRole-eu-core', 'fr-core-practitioner-role'),
    'fr-ilw-service-request': (EU_LAB + 'ServiceRequest-eu-lab', None),
    'fr-ilw-specimen': (EU_LAB + 'Specimen-eu-lab', None),
    'fr-ilw-observation': (EU_LAB + 'Observation-resultslab-eu-lab', None),
    'fr-ilw-diagnostic-report': (EU_LAB + 'DiagnosticReport-eu-lab', None),
    'fr-ilw-composition': (EU_LAB + 'Composition-eu-lab', None),
    'fr-ilw-document': (EU_LAB + 'Bundle-eu-lab', None),
}


def read(path):
    return json.loads(path.read_text(encoding='utf-8'))


def write(path, value):
    path.write_text(json.dumps(value, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')


def references(value):
    if isinstance(value, dict):
        if isinstance(value.get('reference'), str):
            yield value['reference']
        for child in value.values():
            yield from references(child)
    elif isinstance(value, list):
        for child in value:
            yield from references(child)


def check_document(document):
    assert document['type'] == 'document'
    assert document['entry'][0]['resource']['resourceType'] == 'Composition'
    assert len(document['entry']) == 10
    indexed = {}
    for entry in document['entry']:
        resource = entry['resource']
        assert any(p.startswith(ILW) for p in resource['meta']['profile'])
        key = resource['resourceType'] + '/' + resource['id']
        indexed[key] = resource
        indexed[entry['fullUrl']] = resource
    visited = set()
    pending = [document['entry'][0]['resource']]
    while pending:
        resource = pending.pop()
        key = resource['resourceType'] + '/' + resource['id']
        if key in visited:
            continue
        visited.add(key)
        for reference in references(resource):
            assert reference in indexed, 'Unresolved document reference: ' + reference
            pending.append(indexed[reference])
    assert len(visited) == 10, 'Every document entry must be reachable from Composition'


def validate(label, instance, profile):
    source = QA / (label + '.json')
    output = QA / (label + '-outcome.json')
    write(source, instance)
    output.unlink(missing_ok=True)
    cmd = ['java', '-Xmx4g', '-jar', str(VALIDATOR), str(source), '-version', '4.0.1',
           '-ig', str(ROOT / 'output/package.tgz'), '-profile', profile,
           '-allow-example-urls', 'true', '-output', str(output)]
    with (QA / (label + '.log')).open('w', encoding='utf-8') as log:
        result = subprocess.run(cmd, cwd=ROOT, stdout=log, stderr=subprocess.STDOUT,
                                timeout=300, check=False)
    if not output.is_file():
        raise RuntimeError(label + ': validator did not produce an OperationOutcome; see log')
    outcome = read(output)
    if outcome.get('resourceType') != 'OperationOutcome':
        raise RuntimeError(label + ': unexpected output type')
    errors = [i for i in outcome.get('issue', []) if i.get('severity') in ('error', 'fatal')]
    return {'test': label, 'profile': profile, 'exit_code': result.returncode,
            'error_count': len(errors), 'errors': errors}


def main():
    QA.mkdir(parents=True, exist_ok=True)
    for id_, (parent, fr) in PROFILES.items():
        definition = read(GENERATED / ('StructureDefinition-' + id_ + '.json'))
        assert definition['baseDefinition'].split('|')[0] == parent, id_
        imposed = [e.get('valueCanonical') for e in definition.get('extension', [])
                   if e['url'] == IMPOSE]
        if fr:
            assert imposed == [FR + fr + '|2.2.0'], (id_, imposed)
        else:
            assert not imposed, 'Do not invent a FR Core laboratory parent: ' + id_
    check_document(read(GENERATED / 'Bundle-ilw-eu-document.json'))
    print('PASS: 10 EU parents, 4 imposed FR profiles and document forward reachability', flush=True)
    if not VALIDATOR.is_file():
        raise SystemExit('Install HL7 validator_cli.jar 7.0.9 in input-cache or set VALIDATOR_JAR; see CI.')
    with VALIDATOR.open('rb') as stream:
        digest = hashlib.file_digest(stream, 'sha256').hexdigest()
    if digest != VALIDATOR_SHA256:
        raise SystemExit('Unexpected validator checksum: ' + digest)
    patient = read(GENERATED / 'Patient-ilw-eu-patient.json')
    patient.pop('meta', None)
    mutated = deepcopy(patient)
    assert mutated['identifier'][0]['type']['coding'][0]['code'] == 'PI'
    del mutated['identifier'][0]['use']
    cases = []
    for label, instance, profile in (
            ('positive-ilw', patient, ILW + 'fr-ilw-patient'),
            ('mutated-eu-control', mutated, EU_BASE + 'patient-eu-core'),
            ('mutated-ilw-impose', mutated, ILW + 'fr-ilw-patient')):
        case = validate(label, instance, profile)
        cases.append(case)
        write(QA / 'results.json', cases)
        print(case['test'] + ': ' + str(case['error_count']) + ' error(s)', flush=True)
    assert cases[0]['error_count'] == 0 and cases[0]['exit_code'] == 0, 'Valid ILW Patient rejected'
    assert cases[1]['error_count'] == 0 and cases[1]['exit_code'] == 0, 'EU control rejected'
    assert cases[2]['error_count'] > 0, 'FR Core imposeProfile was not enforced'
    expected = [error for error in cases[2]['errors']
                if 'identifier:PI.use' in error.get('details', {}).get('text', '')
                and FR + 'fr-core-patient' in error.get('details', {}).get('text', '')]
    assert expected, 'Expected the FR Core PI.use minimum-cardinality error, not another failure'
    print('PASS: removing PI.use passes EU alone and fails ILW through imposed FR Core')
    return 0


if __name__ == '__main__':
    sys.exit(main())
