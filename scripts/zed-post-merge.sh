#!/usr/bin/env bash

# Apply shared Zed settings after a pull/merge into main brings in changes to them.

set -euo pipefail

settings_file=zed/settings.shared.jsonc

if [[ $(git branch --show-current) != main ]]; then
    exit 0
fi

# ORIG_HEAD points to HEAD before the merge (also set for fast-forward pulls).
if ! git rev-parse --verify --quiet ORIG_HEAD >/dev/null; then
    exit 0
fi

if git diff --quiet ORIG_HEAD HEAD -- "$settings_file"; then
    exit 0
fi

printf '%s changed, applying Zed settings...\n' "$settings_file"
python3 zed/apply_settings.py
