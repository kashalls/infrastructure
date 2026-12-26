#!/bin/sh
set -eu
cd /secrets/pocket-id
printf 'user = "%s:%s"\n' "$(cat client_id)" "$(cat client_secret)" |
  curl -sSf --max-time 8 -K - \
    -d grant_type=client_credentials \
    --data-urlencode "resource=$CLAUDE_CODE_MCP_SERVER_URL" \
    "$(cat token_url)" |
  node -e 'const t = JSON.parse(require("fs").readFileSync(0)).access_token; console.log(JSON.stringify({ Authorization: "Bearer " + t }))'
