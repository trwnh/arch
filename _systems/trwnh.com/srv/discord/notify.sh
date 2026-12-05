#!/usr/bin/bash

INSTANCE=$1

curl \
-X POST \
-H "Content-Type: application/json" \
-d '{"username": "trwnh.com", "content": "'"$1"'"}' \
$DISCORD_STATUS_WEBHOOK_URL
