#!/bin/bash
# Copyright (c) 2026 David Kane W6MZT
# Co-authored by Claude Opus 5.5 (Anthropic)
#
# Licensed under the GNU General Public License v3.0.
#
# Launcher for this fork (David's version). It starts little_gucci.py
# directly instead of commstat.py, so commstat.py's self-update never runs and
# an update downloaded into updates/ can't overwrite this fork's changes.
# It still does commstat.py's other start-up jobs: create traffic.db3 from the
# template on first run, and clear the Linux platform theme setting.

# Go to the CommStat folder
cd "$(dirname "$0")" || exit 1

# First run: create the database from the template (as commstat.py does)
if [ ! -e traffic.db3 ]; then
    if [ -e traffic.db3.template ]; then
        cp traffic.db3.template traffic.db3 && echo "Created traffic.db3 from template"
    else
        echo "Error: traffic.db3.template not found" >&2
        exit 1
    fi
fi

# Stop the desktop's global menu integration from taking the menu bar (as commstat.py does)
export QT_QPA_PLATFORMTHEME=

# Run CommStat without the updater
exec python3 little_gucci.py "$@"
