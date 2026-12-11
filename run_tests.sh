#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -d out ]; then
  bash build.sh
fi

# The RemoteSwingLibrary jar ships generated keyword documentation containing
# invalid escape sequences (\`, \$), which triggers SyntaxWarnings on import.
# Ignore exactly that warning message; all other warnings stay visible.
export PYTHONWARNINGS="${PYTHONWARNINGS:+$PYTHONWARNINGS:}ignore:invalid escape:SyntaxWarning"

robot --pythonpath tests/swing/lib/remoteswinglibrary-2.3.3.jar --outputdir tests/results "$@" tests

# remove intermediate outputs, keep the HTML reports (same as run_tests.cmd)
rm -f tests/results/*.log tests/results/*.out tests/results/*.err tests/results/output.xml
