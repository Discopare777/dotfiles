#!/usr/bin/env bash

# Get the network interface currently used for the default route
interface=$(ip route get 8.8.8.8 2>/dev/null | awk '{print $5}')

# Check if the interface starts with 'e' (ethernet) or 'w' (wifi)
if [[ "$interface" == e* ]]; then
    echo "󰈀"
elif [[ "$interface" == w* ]]; then
    echo ""
else
    echo "󰤭" # Disconnected icon
fi
