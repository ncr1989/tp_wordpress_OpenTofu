#!/bin/bash
INVENTORY="ansible/inventory.ini"
TITLE="Mon site WordPress"

IP=$(awk '/ansible_host=/ {
    for (i=1; i<=NF; i++) {
        if ($i ~ /^ansible_host=/) {
            sub(/^ansible_host=/, "", $i)
            print $i
            exit
        }
    }
}' "$INVENTORY")

if [ -z "$IP" ]; then
    echo "TEST ÉCHOUÉ : adresse IP introuvable."
    exit 1
fi

URL="http://$IP"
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
