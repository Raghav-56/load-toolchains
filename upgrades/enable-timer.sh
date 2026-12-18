#!/bin/sh
set -eu

if ! systemctl --user show-environment >/dev/null 2>&1; then
    echo "No systemd user instance reachable. Skipping mise upgrade timer."
    exit 0
fi

systemctl --user daemon-reload
systemctl --user enable --now mise-upgrade.timer
