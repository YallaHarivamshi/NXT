#!/bin/bash

URL="${1:-}"
LOG_FILE="$HOME/problem-2-scripting/app_health.log"

if [ -z "$URL" ]; then
    echo "Usage: $0 <application-url>"
    exit 1
fi

echo "Checking application: $URL"

HTTP_CODE=$(curl -L -sS -o /dev/null \
-w "%{http_code}" \
--connect-timeout 5 \
--max-time 10 "$URL" 2>/dev/null)

if [[ "$HTTP_CODE" =~ ^2[0-9]{2}$ ]]; then
    STATUS="UP"
    MESSAGE="Application is working correctly"
else
    STATUS="DOWN"
    MESSAGE="Application is unavailable or returned an unexpected HTTP status"
fi

echo "$(date '+%Y-%m-%d %H:%M:%S') | URL: $URL | STATUS: $STATUS | HTTP: ${HTTP_CODE:-000} | $MESSAGE" | tee -a "$LOG_FILE"

if [ "$STATUS" = "DOWN" ]; then
    exit 1
fi

exit 0
