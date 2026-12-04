#!/usr/bin/env python3
"""Record public profile definitions used by the build for reproducible review."""
from pathlib import Path
import json

PACKAGES = ('hl7.fhir.eu.laboratory#2.1.0', 'hl7.fhir.eu.base#2.0.1',
            'hl7.fhir.fr.core#2.2.0', 'hl7.fhir.uv.extensions.r4#5.4.1')
TYPES = {'Patient', 'Organization', 'Practitioner', 'PractitionerRole',
         'Specimen', 'ServiceRequest', 'Observation', 'DiagnosticReport',
         'Composition', 'Bundle'}
root = Path(__file__).resolve().parents[1]
cache = Path.home() / '.fhir/packages'
result = {}
for package in PACKAGES:
    items = []
    for path in sorted((cache / package / 'package').glob('StructureDefinition-*.json')):
        data = json.loads(path.read_text(encoding='utf-8'))
        if data.get('type') in TYPES or 'imposeProfile' in data.get('url', ''):
            items.append({k: data[k] for k in ('id', 'url', 'name', 'version', 'type',
                         'baseDefinition', 'extension', 'differential', 'snapshot') if k in data})
    result[package] = items
(root / 'qa').mkdir(exist_ok=True)
(root / 'qa/dependency-definitions.json').write_text(
    json.dumps(result, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
print({k: len(v) for k, v in result.items()})
