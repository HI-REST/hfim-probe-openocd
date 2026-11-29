#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 HI-REST and the HFIM contributors
# SPDX-License-Identifier: MIT
# Nothing to fetch: this package runs the system's OpenOCD. Refuse here,
# not at the first campaign, when there is none or it is older than 0.12.
set -euo pipefail
command -v openocd >/dev/null || { echo "no openocd on PATH: sudo apt-get install openocd"; exit 1; }
v="$(openocd --version 2>&1 | head -1)"
case "$v" in
    *" 0.12."*|*" 0.13."*|*" 0.14."*|*" v0.12."*|*" v0.13."*) echo "found: $v" ;;
    *) echo "OpenOCD 0.12 or newer needed, found: $v"; exit 1 ;;
esac
