#!/bin/sh
set -eu
python -m venv .venv
. .venv/bin/activate
pip install -e .
echo installed diablo-iv-tool
# rzf3-c1e5
