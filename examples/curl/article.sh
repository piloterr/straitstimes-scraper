#!/usr/bin/env bash
# The Straits Times Article API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./article.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/straitstimes/article" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.straitstimes.com/business/us-goods-trade-deficit-hits-a-record-on-ai-led-imports-surge
