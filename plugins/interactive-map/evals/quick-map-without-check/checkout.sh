#!/usr/bin/env bash
# Checks out whoogle-search at a fixed commit into ./whoogle-search.
set -euo pipefail
git init -q whoogle-search
cd whoogle-search
git fetch -q --depth 1 https://github.com/benbusby/whoogle-search 0543f86528678ab60a20b3049483975add6b6e40
git checkout -q FETCH_HEAD
