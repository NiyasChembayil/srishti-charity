#!/usr/bin/env bash
# From repo root: bash scripts/seed_and_run.sh
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT/backend"
python manage.py migrate
python manage.py seed_demo
exec python manage.py runserver "$@"
