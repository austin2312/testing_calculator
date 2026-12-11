#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

if [ ! -d out ]; then
  bash build.sh
fi

robot --pythonpath tests/02_swing/lib/remoteswinglibrary-2.3.3.jar --outputdir tests/results "$@" tests

# remove intermediate outputs, keep the HTML reports (same as run_tests.cmd)
rm -f tests/results/*.log tests/results/*.out tests/results/*.err tests/results/output.xml
