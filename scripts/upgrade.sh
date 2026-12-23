#!/bin/sh
set -eu
exec sh "$(dirname "$0")/python.sh" "$(dirname "$0")/template.py" upgrade "$@"
