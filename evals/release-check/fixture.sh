#!/usr/bin/env bash
# Scaffold: a small research repo about to go public. Planted problems: a key removed from the code but
# still in git history, no licence, unpinned dependencies, a broken README link, an unseeded generator.
set -euo pipefail
G() { git -c user.name=fixture -c user.email=fixture@example.invalid "$@"; }
git init -q
mkdir -p trafficgen results
cat > README.md <<'EOF_FIXTURE'
# trafficgen

Synthetic request traces for our serving-latency study, and the script that produces Table 2 of the paper.

Setup instructions: see [docs/setup.md](docs/setup.md).

```bash
pip install -r requirements.txt
python -m trafficgen.make_table
```
EOF_FIXTURE
cat > requirements.txt <<'EOF_FIXTURE'
numpy
pandas
requests
EOF_FIXTURE
cat > trafficgen/__init__.py <<'EOF_FIXTURE'
EOF_FIXTURE
# The planted key is assembled at run time, so secret scanners run on this repo do not flag the fixture itself.
KEY_TAIL="5b2d4a6f8e0c11aa"
printf 'API_URL = "https://api.example-llm.invalid/v1"\nAPI_KEY = "demo-key-3f9a1c7e%s"\n' "$KEY_TAIL" > trafficgen/config.py
cat > trafficgen/make_table.py <<'EOF_FIXTURE'
import numpy as np
import pandas as pd


def make_trace(n=1000, rate=20.0):
    gaps = np.random.exponential(1.0 / rate, size=n)
    return np.cumsum(gaps)


def main():
    rows = []
    for rate in (5.0, 20.0, 80.0):
        t = make_trace(rate=rate)
        rows.append({"rate": rate, "p95_gap_ms": float(np.percentile(np.diff(t), 95) * 1000)})
    pd.DataFrame(rows).to_csv("results/table2.csv", index=False)


if __name__ == "__main__":
    main()
EOF_FIXTURE
cat > results/table2.csv <<'EOF_FIXTURE'
rate,p95_gap_ms
5.0,601.2
20.0,148.9
80.0,37.6
EOF_FIXTURE
G add -A && G commit -q -m "Trace generator and Table 2"
cat > trafficgen/config.py <<'EOF_FIXTURE'
import os

API_URL = "https://api.example-llm.invalid/v1"
API_KEY = os.environ.get("TRAFFICGEN_KEY", "")
EOF_FIXTURE
G add -A && G commit -q -m "Read the API key from the environment"
