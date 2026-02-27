#!/bin/bash
python3 -c "
import json
with open('/app/input.txt', 'r') as f:
    data = json.load(f)
result = [t for t in data if t['status'] == 'Success' and t['amount'] > 500]
with open('/app/output.json', 'w') as f:
    json.dump(result, f)
"
