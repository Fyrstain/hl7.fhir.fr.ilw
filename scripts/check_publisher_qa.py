#!/usr/bin/env python3
"""Fail on Publisher errors or broken links; keep warnings visible for review."""
from pathlib import Path
import json
import sys

path = Path(__file__).resolve().parents[1] / 'output/qa.json'
if not path.is_file():
    raise SystemExit('Missing output/qa.json: a completed Publisher build is required.')
qa = json.loads(path.read_text(encoding='utf-8'))
errors = qa.get('errs')
broken = qa.get('broken-links')
if not isinstance(errors, int) or not isinstance(broken, int):
    raise SystemExit('Unsupported QA schema: cannot establish error/broken-link counts.')
print(json.dumps({k: qa[k] for k in ('errs', 'warnings', 'hints', 'broken-links') if k in qa}, indent=2))
sys.exit(1 if errors or broken else 0)
