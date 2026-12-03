#!/usr/bin/env python3
"""Fail on Publisher errors; retain warnings for explicit review, never suppress them."""
from pathlib import Path
import json
import sys

path = Path(__file__).resolve().parents[1] / 'output/qa.json'
if not path.is_file():
    raise SystemExit('Missing output/qa.json: a completed Publisher build is required.')
qa = json.loads(path.read_text(encoding='utf-8'))
errors = qa.get('errs')
if not isinstance(errors, int):
    raise SystemExit('Unsupported QA schema: cannot establish the error count.')
print(json.dumps({k: qa[k] for k in ('errs', 'warnings', 'hints') if k in qa}, indent=2))
sys.exit(1 if errors else 0)
