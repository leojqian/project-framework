#!/usr/bin/env bash
# Scaffold: writes this case's starting files into the empty workspace.
set -euo pipefail

cat > 'AGENTS.md' <<'EOF_FIXTURE'
# textkit: instructions for agents

- Run `python -m pytest -q` before you say a change works.
- Keep changes small; no new dependencies.
EOF_FIXTURE

cat > 'CLAUDE.md' <<'EOF_FIXTURE'
@AGENTS.md
EOF_FIXTURE

cat > 'README.md' <<'EOF_FIXTURE'
# textkit

Small text helpers used by our blog generator.

```bash
python -m pytest -q
```
EOF_FIXTURE

mkdir -p 'tests'
cat > 'tests/test_slug.py' <<'EOF_FIXTURE'
from textkit import slugify


def test_simple_title():
    assert slugify("Hello World") == "hello-world"


def test_punctuation_removed():
    assert slugify("What's new?") == "whats-new"
EOF_FIXTURE

mkdir -p 'textkit'
cat > 'textkit/__init__.py' <<'EOF_FIXTURE'
from .slug import slugify

__all__ = ["slugify"]
EOF_FIXTURE

mkdir -p 'textkit'
cat > 'textkit/slug.py' <<'EOF_FIXTURE'
import re


def slugify(title: str) -> str:
    """Turn a post title into a URL slug: lowercase words joined by single hyphens."""
    lowered = title.strip().lower()
    cleaned = re.sub(r"[^a-z0-9\s-]", "", lowered)
    return cleaned.replace(" ", "-")
EOF_FIXTURE

git init -q
git -c user.name=fixture -c user.email=fixture@example.invalid add -A
git -c user.name=fixture -c user.email=fixture@example.invalid commit -q -m 'Starting state'
