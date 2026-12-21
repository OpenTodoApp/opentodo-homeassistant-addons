#!/usr/bin/with-contenv bashio
# shellcheck shell=bash
# Turns the add-on's options, which Home Assistant writes to /data/options.json, into variables and starts Read.
set -euo pipefail
option() { jq -r --arg k "$1" '.[$k] // empty | tostring' /data/options.json; }
OTR_PUBLIC_URL=$(option public_url)
OTR_SETUP_CODE=$(option setup_code)
OTR_ALLOW_PRIVATE=$(option allow_private)
OTR_LOG_LEVEL=$(option log_level)
export OTR_PUBLIC_URL OTR_SETUP_CODE OTR_ALLOW_PRIVATE OTR_LOG_LEVEL
exec /usr/bin/opentodoread
