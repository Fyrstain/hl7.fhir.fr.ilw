#!/usr/bin/env python3
"""Check semantic reproducibility; always restore the committed inputs after checking."""
from pathlib import Path
import json
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
PATHS = [ROOT / 'input/examples' / ('Bundle-' + name + '.json')
         for name in ('ilw-case02-rejected', 'ilw-case04-preliminary')]


def main():
    missing = [str(p) for p in PATHS if not p.is_file()]
    if missing:
        raise SystemExit('Missing committed inputs: ' + ', '.join(missing))
    original = {p: p.read_bytes() for p in PATHS}
    try:
        subprocess.run([sys.executable, str(ROOT / 'scripts/derive_examples.py')],
                       cwd=ROOT, check=True)
        changed = [p.name for p in PATHS
                   if json.loads(p.read_bytes()) != json.loads(original[p])]
        if changed:
            raise SystemExit('Regenerate and commit changed examples: ' + ', '.join(changed))
        print('PASS: both committed examples match the generator (JSON semantics).')
    finally:
        for path, data in original.items():
            path.write_bytes(data)
    return 0


if __name__ == '__main__':
    sys.exit(main())
