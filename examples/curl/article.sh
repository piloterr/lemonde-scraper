#!/usr/bin/env bash
# Le Monde Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/lemonde/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.lemonde.fr/international/article/2026/12/28/cuba-les-etats-unis-bombardent-le-port-de-la-havane-la-premiere-offensive-americaine-depuis-1961_6826044_3210.html
