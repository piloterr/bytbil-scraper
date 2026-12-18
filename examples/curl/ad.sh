#!/usr/bin/env bash
# Bytbil Ad API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./ad.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/bytbil/ad" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.bytbil.com/kronobergs-lan/personbil-a4-avant-2-0-tdi-s-tronic-standard-auto-vinterdack-7822-19598375
