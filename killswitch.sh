#!/bin/bash
# AWS Free Tier limit is 100GB. We trigger shutdown at 95GB.
LIMIT=95

# Get monthly outgoing data (tx) from vnstat
TX_BYTES=$(vnstat --json m | jq '.interfaces[0].traffic.total.tx')
TX_GB=$(echo "scale=2; $TX_BYTES/1024/1024/1024" | bc)

echo "Current monthly usage: $TX_GB GB"

if (( $(echo "$TX_GB > $LIMIT" | bc -l) )); then
    echo "Limit exceeded! Shutting down server."
    sudo poweroff
fi