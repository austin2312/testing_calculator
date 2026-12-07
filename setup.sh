#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

VENV=".venv"

if [ ! -d "$VENV" ]; then
  if command -v python3 >/dev/null 2>&1; then
    python3 -m venv "$VENV"
  else
    python -m venv "$VENV"
  fi
fi

source "$VENV/bin/activate"
python -m pip install --upgrade pip
pip install -r requirements.txt

echo
echo "Virtual environment ready: $VENV"
echo "Activate it with: source $VENV/bin/activate"
