#!/usr/bin/env python3
"""Scenario-specific checks. This is NOT a FHIR schema/profile validator or a SIL test."""
from copy import deepcopy
from datetime import datetime
from pathlib import Path
import json
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
FILES = [ROOT / 'fsh-generated/resources/Bundle-ilw-case01-final.json',
         ROOT / 'input/examples/Bundle-ilw-case02-rejected.json',
         ROOT / 'input/examples/Bundle-ilw-case04-preliminary.json']


def res(bundle):
    return {entry['resource']['id']: entry['resource'] for entry in bundle['entry']}


def refs(value):
    if isinstance(value, dict):
        if 'reference' in value:
            yield value['reference']
        for item in value.values():
            yield from refs(item)
    elif isinstance(value, list):
        for item in value:
            yield from refs(item)


def reference_check(bundle):
    entries = bundle['entry']
    keys = [e['resource']['resourceType'] + '/' + e['resource']['id'] for e in entries]
    urls = [e['fullUrl'] for e in entries]
    assert len(set(keys)) == len(keys), 'Duplicate resource identity'
    assert len(set(urls)) == len(urls), 'Duplicate fullUrl'
    allowed = set(keys + urls)
    for entry in entries:
        resource = entry['resource']
        suffix = resource['resourceType'] + '/' + resource['id']
        assert entry['fullUrl'].endswith('/' + suffix), 'fullUrl/resource mismatch'
        for ref in refs(resource):
            assert ref in allowed, f'Unresolved reference: {ref}'


def lineage_check(bundle):
    for name in ('ilw-specimen-internal', 'ilw-specimen-external'):
        if name in res(bundle):
            assert not res(bundle)[name].get('parent'), 'Relabelling is not biological derivation'


def origin_check(bundle):
    r = res(bundle)
    for name in ('ilw-syph-result', 'ilw-syph-ratio', 'ilw-syph-conclusion'):
        if name in r:
            assert r[name]['performer'] == [{'reference': 'Organization/ilw-lab-b'}], name
    report = r.get('ilw-report-b')
    if report:
        assert report['performer'] == [{'reference': 'Organization/ilw-lab-b'}]
        assert report['resultsInterpreter'] == [{'reference': 'PractitionerRole/ilw-validator-role-b'}]
    if 'ilw-provenance-a' in r:
        p = r['ilw-provenance-a']
        assert p['target'] == [{'reference': 'DiagnosticReport/ilw-report-a'}]
        assert p['entity'][0]['role'] == 'source'
        assert p['entity'][0]['what']['reference'] == 'DiagnosticReport/ilw-report-b'
        output_refs = {x['reference'] for x in r['ilw-report-a']['result']}
        assert {x['reference'] for x in r['ilw-report-b']['result']} <= output_refs


def time_check(bundle):
    limit = datetime.fromisoformat(bundle['timestamp'])
    for resource in res(bundle).values():
        for key in ('issued', 'recorded', 'authoredOn', 'lastModified', 'receivedTime'):
            if key in resource:
                assert datetime.fromisoformat(resource[key]) <= limit, f'Future {resource["id"]}.{key}'
        if resource['resourceType'] == 'Specimen' and 'receivedTime' in resource:
            collected = datetime.fromisoformat(resource['collection']['collectedDateTime'])
            received = datetime.fromisoformat(resource['receivedTime'])
            assert collected <= received, 'Reception before collection'


def must_reject(check, bundle, mutate):
    bad = deepcopy(bundle)
    mutate(res(bad))
    try:
        check(bad)
    except (AssertionError, ValueError):
        return
    raise AssertionError('The negative fixture was not rejected')


def main():
    missing = [str(p.relative_to(ROOT)) for p in FILES if not p.is_file()]
    if missing:
        raise SystemExit('Build SUSHI and derive examples first. Missing: ' + ', '.join(missing))
    bundles = [json.loads(p.read_text(encoding='utf-8')) for p in FILES]
    nominal, rejected, preliminary = bundles
    n, r, p = map(res, bundles)
    checks = []

    def run(name, fn):
        try:
            fn()
            checks.append({'id': name, 'status': 'passed'})
            print('PASS ' + name)
        except Exception as exc:
            checks.append({'id': name, 'status': 'failed', 'detail': str(exc)})
            print('FAIL ' + name + ': ' + str(exc))

    def bundle_check():
        for b in bundles:
            assert b['resourceType'] == 'Bundle' and b['type'] == 'collection'
            assert all('request' not in e and 'response' not in e for e in b['entry'])

    def scope_check():
        assert len(n) == 19
        assert n['ilw-order-local']['specimen'] != n['ilw-order-a']['specimen']
        assert n['ilw-order-local']['performer'] == [{'reference': 'Organization/ilw-lab-a'}]

    def orders_check():
        assert n['ilw-order-a']['identifier'] != n['ilw-order-b']['identifier']
        assert n['ilw-order-b']['basedOn'] == [{'reference': 'ServiceRequest/ilw-order-a'}]
        assert n['ilw-order-a']['code']['coding'][0]['code'] == 'BW_sero_dep_EXT'
        assert n['ilw-order-b']['code']['coding'][0]['code'] == 'Syph_dep'
        assert 'basedOn' not in n['ilw-order-a'], 'Do not invent an original prescription'

    def identity_check():
        ids = n['ilw-specimen-external']['identifier']
        assert len(ids) == 2 and len({i['system'] for i in ids}) == 2
        assert n['ilw-specimen-external']['receivedTime'] == '2026-10-15T18:00:00+02:00'
        assert n['ilw-order-b']['authoredOn'] == '2026-10-15T18:30:00+02:00'

    def states_check():
        assert n['ilw-task']['status'] == 'completed'
        assert n['ilw-task']['focus']['reference'] == 'ServiceRequest/ilw-order-a'
        assert n['ilw-task']['output'][0]['valueReference']['reference'] == 'DiagnosticReport/ilw-report-b'
        assert n['ilw-report-b']['status'] == 'final'

    def results_check():
        assert n['ilw-hiv-index']['valueQuantity']['value'] == 0.18
        assert n['ilw-syph-ratio']['valueQuantity']['value'] == 0.04
        assert len(n['ilw-report-b']['result']) == 3
        for b in bundles:
            for x in res(b).values():
                if x['resourceType'] == 'Observation':
                    values = [k for k in x if k.startswith('value')]
                    assert len(values) <= 1
                    assert not (values and 'dataAbsentReason' in x)

    def rejected_check():
        assert r['ilw-task']['status'] == 'rejected' and r['ilw-task'].get('statusReason')
        assert 'output' not in r['ilw-task']
        assert r['ilw-order-a']['status'] == 'active'
        assert not any(x['resourceType'] in ('Observation', 'DiagnosticReport') for x in r.values())
        assert 'receivedTime' not in r['ilw-specimen-external']
        assert len(r['ilw-specimen-external']['identifier']) == 1

    def preliminary_check():
        assert p['ilw-task']['status'] == 'in-progress'
        assert p['ilw-order-b']['status'] == 'active'
        assert p['ilw-report-b']['status'] == 'preliminary'
        assert p['ilw-syph-result']['status'] == 'preliminary'
        assert len(p['ilw-report-b']['result']) == 1
        assert 'ilw-report-a' not in p and 'ilw-syph-ratio' not in p

    def privacy_check():
        for b in bundles:
            patient = res(b)['ilw-patient']
            assert patient['name'][0]['family'] == 'EXEMPLE'
            assert not any(k in patient for k in ('address', 'telecom', 'birthDate'))
            for x in res(b).values():
                for identifier in x.get('identifier', []):
                    assert identifier['system'].startswith('https://example.org/')

    def config_check():
        config = (ROOT / 'sushi-config.yaml').read_text(encoding='utf-8')
        assert 'fhirVersion: 4.0.1' in config and 'id: hl7.fhir.fr.ilw' in config
        assert 'hl7.fhir.fr.example' not in config
        pages = config.split('pages:', 1)[1].split('menu:', 1)[0]
        for name in re.findall(r'^  ([a-z0-9-]+\.md):', pages, re.M):
            assert (ROOT / 'input/pagecontent' / name).is_file(), name
        assert not list((ROOT / 'input/fsh').rglob('FrPatient*.fsh'))

    run('T-BUNDLE', bundle_check)
    run('T-SCOPE', scope_check)
    run('T-ORDERS', orders_check)
    run('T-IDENTITY', identity_check)
    run('T-REFERENCES', lambda: [reference_check(b) for b in bundles])
    run('T-LINEAGE', lambda: [lineage_check(b) for b in bundles])
    run('T-TIME', lambda: [time_check(b) for b in bundles])
    run('T-STATES', states_check)
    run('T-RESULTS', results_check)
    run('T-ORIGIN', lambda: [origin_check(b) for b in bundles])
    run('T-REJECTED', rejected_check)
    run('T-PRELIMINARY', preliminary_check)
    run('T-PRIVACY', privacy_check)
    run('T-CONFIG', config_check)
    run('T-NEG-REFERENCE', lambda: must_reject(reference_check, nominal,
        lambda x: x['ilw-task']['for'].update(reference='Patient/missing')))
    run('T-NEG-ORIGIN', lambda: must_reject(origin_check, nominal,
        lambda x: x['ilw-syph-result'].update(performer=[{'reference': 'Organization/ilw-lab-a'}])))
    run('T-NEG-LINEAGE', lambda: must_reject(lineage_check, nominal,
        lambda x: x['ilw-specimen-external'].update(parent=[{'reference': 'Specimen/ilw-specimen-internal'}])))
    run('T-NEG-TIME', lambda: must_reject(time_check, nominal,
        lambda x: x['ilw-specimen-external'].update(receivedTime='2026-10-14T18:00:00+02:00')))
    result = {'scope': 'scenario coherence only; not FHIR or clinical conformance',
              'passed': sum(c['status'] == 'passed' for c in checks),
              'failed': sum(c['status'] == 'failed' for c in checks), 'checks': checks}
    target = ROOT / 'qa/design-tests.json'
    target.parent.mkdir(exist_ok=True)
    target.write_text(json.dumps(result, indent=2) + '\n', encoding='utf-8')
    return 1 if result['failed'] else 0


if __name__ == '__main__':
    sys.exit(main())
