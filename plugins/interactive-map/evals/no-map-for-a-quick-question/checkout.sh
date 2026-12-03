#!/usr/bin/env bash
# Checks out linkding at a fixed commit into ./linkding.
set -euo pipefail
git init -q linkding
cd linkding
git fetch -q --depth 1 https://github.com/sissbruecker/linkding 27b7303baf41bb28babc610ac8eaa486e1ddfab5
git checkout -q FETCH_HEAD
