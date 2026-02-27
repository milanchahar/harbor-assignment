#!/bin/bash
mkdir -p /logs/verifier

python3 -c "
import json, os, time

file_path = '/app/output.json'

if not os.path.exists(file_path):
    print(0.0)
    exit()

file_mod_time = os.path.getmtime(file_path)
if (time.time() - file_mod_time) > 60:
    print(0.0)
    exit()

try:
    with open(file_path, 'r') as f:
        data = json.load(f)
    ids = sorted([t['id'] for t in data])
    if ids == [1, 4]:
        print(1.0)
    else:
        print(0.0)
except:
    print(0.0)
" > /logs/verifier/reward.txt
