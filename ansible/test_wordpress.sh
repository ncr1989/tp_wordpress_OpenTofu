#!/bin/bash

URL="http://192.168.122.105"
TITLE="Mon site WordPress"

RESPONSE=$(curl -s -L -w "\n%{http_code}" "$URL")
HTTP_CODE=$(echo "$RESPONSE" | tail -n 1)
CONTENT=$(echo "$RESPONSE" | sed '$d')

if [ "$HTTP_CODE" = "200" ] && echo "$CONTENT" | grep -q "$TITLE"; then
    echo "TEST OK : WordPress répond correctement."
    exit 0
else
    echo "TEST ÉCHOUÉ : site inaccessible ou titre absent."
    exit 1
fi
