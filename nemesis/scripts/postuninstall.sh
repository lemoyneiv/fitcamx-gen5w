#!/system/bin/sh
# NEMESIS postuninstall hook for FITCAMX Dashcam.
# Removes the optional LivePatch Wi-Fi permission companion if it was queued on a unit without wireless.projection.
N=${ROOT:-}/system/xbin/nemesis
if [ -d "${ROOT:-}/data/nemesis/apps/fitcamx.wifi-perm" ] && [ -x "$N" ]; then
    "$N" queue uninstall fitcamx.wifi-perm >/dev/null 2>&1 || true
fi
exit 0
