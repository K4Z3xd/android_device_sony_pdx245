#!/bin/bash
set -euo pipefail
TOP=${1:-$(pwd)}
PATCH_DIR=$(cd "$(dirname "$0")" && pwd)
echo 'Applying frameworks/base patch...'
git -C "$TOP/frameworks/base" apply --3way "$PATCH_DIR/frameworks_base.patch"
echo 'Applying packages/apps/Settings patch...'
git -C "$TOP/packages/apps/Settings" apply --3way "$PATCH_DIR/packages_apps_Settings.patch"
echo 'All patches applied!'
