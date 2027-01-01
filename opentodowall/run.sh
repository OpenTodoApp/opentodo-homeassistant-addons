#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
# Hands the add-on's options to the app. /data is the add-on's own folder, and part of Home Assistant's backup.
set -euo pipefail

option() { jq -r --arg k "$1" '.[$k] // empty' /data/options.json; }

value="$(option setup_code)"
if [ -n "${value}" ]; then export OTW_SETUP_CODE="${value}"; fi
value="$(option public_url)"
if [ -n "${value}" ]; then export OTW_PUBLIC_URL="${value}"; fi
if [ "$(option allow_private)" = true ]; then export OTW_ALLOW_PRIVATE=true; fi
exec /usr/bin/opentodowall
