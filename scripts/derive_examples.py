#!/usr/bin/env python3
"""Derive explicitly hypothetical scenario snapshots from the SUSHI nominal bundle."""
from copy import deepcopy
from pathlib import Path
import json
import sys

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / 'fsh-generated/resources/Bundle-ilw-case01-final.json'
OUT = ROOT / 'input/examples'


def resources(bundle):
    return {entry['resource']['id']: entry['resource'] for entry in bundle['entry']}


def subset(base, ids, name, stamp):
    bundle = deepcopy(base)
    bundle['id'] = name
    bundle['identifier']['value'] = name.upper()
    bundle['timestamp'] = stamp
    bundle['entry'] = [e for e in bundle['entry'] if e['resource']['id'] in ids]
    for resource in resources(bundle).values():
        if 'text' in resource:
            resource['text'] = {
                'status': 'generated',
                'div': '<div xmlns="http://www.w3.org/1999/xhtml"><p>'
                       + name + ' / ' + resource['id']
                       + ' : variante fictive de conception, sans usage clinique.</p></div>'
            }
    return bundle


def main():
    if not BASE.is_file():
        raise SystemExit('Run sushi . first: nominal bundle is missing.')
    base = json.loads(BASE.read_text(encoding='utf-8'))
    stamp = '2026-10-15T10:30:00+02:00'
    rejected = subset(base, {
        'ilw-patient', 'ilw-lab-a', 'ilw-lab-b', 'ilw-specimen-external',
        'ilw-order-a', 'ilw-task'
    }, 'ilw-case02-rejected', stamp)
    rr = resources(rejected)
    rr['ilw-order-a']['status'] = 'active'
    task = rr['ilw-task']
    task.update(status='rejected', lastModified=stamp,
                statusReason={'text': 'Variante fictive : examen non pris en charge par B.'})
    task.pop('input', None)
    task.pop('output', None)
    specimen = rr['ilw-specimen-external']
    specimen.pop('receivedTime', None)
    specimen['identifier'] = [i for i in specimen['identifier'] if '/lab-a/' in i['system']]
    for container in specimen.get('container', []):
        container['identifier'] = [i for i in container.get('identifier', [])
                                   if '/lab-a/' in i['system']]
        container['description'] = 'Tube dedie chez A ; non encore recu par B dans cette variante.'
    specimen['note'] = [{'text': 'Refus avant reception physique : aucune identite B attribuee.'}]

    stamp = '2026-10-15T18:45:00+02:00'
    ids = set(resources(base)) - {
        'ilw-report-a', 'ilw-provenance-a', 'ilw-syph-ratio', 'ilw-syph-conclusion'
    }
    preliminary = subset(base, ids, 'ilw-case04-preliminary', stamp)
    rp = resources(preliminary)
    for name in ('ilw-order-a', 'ilw-order-b'):
        rp[name]['status'] = 'active'
    rp['ilw-task'].update(status='in-progress', lastModified=stamp)
    rp['ilw-syph-result'].update(status='preliminary', issued=stamp)
    report = rp['ilw-report-b']
    report.update(status='preliminary', issued=stamp,
                  result=[{'reference': 'Observation/ilw-syph-result'}])
    report.pop('conclusion', None)

    OUT.mkdir(parents=True, exist_ok=True)
    for bundle in (rejected, preliminary):
        path = OUT / ('Bundle-' + bundle['id'] + '.json')
        path.write_text(json.dumps(bundle, ensure_ascii=False, indent=2) + '\n', encoding='utf-8')
        print(f'{path.relative_to(ROOT)}: {len(bundle["entry"])} resources')
    return 0


if __name__ == '__main__':
    sys.exit(main())
