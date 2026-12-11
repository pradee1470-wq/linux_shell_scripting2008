#!/bin/bash

echo "WEBSITE CHECKER"

read -p "Enter website name: " website

if [[ "$website" != http://* && "$website" != https://* ]]; then
    website="https://$website"
fi

response=$(curl -L -s -o /dev/null \
-w "%{http_code} %{time_total}" \
--max-time 10 "$website")

status=$(echo "$response" | awk '{print $1}')
time=$(echo "$response" | awk '{print $2}')

if [[ "$status" =~ ^[0-9]+$ ]] && [ "$status" -ge 200 ] && [ "$status" -lt 400 ]; then
    echo "Website Status: ONLINE"
    echo "Response Time: $time seconds"
else
    echo "Website Status: OFFLINE or unreachable"
fi
