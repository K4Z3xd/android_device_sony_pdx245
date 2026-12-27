#!/bin/bash
set -euo pipefail
TOP=${1:-$(pwd)}
PATCH_DIR=$(cd "$(dirname "$0")" && pwd)
git -C "$TOP/frameworks/base" apply --3way "$PATCH_DIR/frameworks_base.patch"
git -C "$TOP/packages/apps/Settings" apply --3way "$PATCH_DIR/packages_apps_Settings.patch"
git -C "$TOP/hardware/sony" apply --3way "$PATCH_DIR/hardware_sony_sepolicy.patch"
git -C "$TOP/vendor/lineage" apply --3way "$PATCH_DIR/vendor_lineage_no_adbroot.patch"
git -C "$TOP/device/lineage/sepolicy" apply --3way "$PATCH_DIR/lineage_sepolicy_no_adbroot.patch"
echo 'All patches applied!'
