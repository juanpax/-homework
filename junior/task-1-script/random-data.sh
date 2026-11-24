#!/usr/bin/env bash
set -euo pipefail

bytes_count=10
bytes_base64=$(openssl rand -base64 "$bytes_count") # generating a random string of 10 bytes in base64 format directly, we dont need to convert it manually, before the < was adding an extra line
bytes_base64_count=${#bytes_base64} 
combined_count=$((bytes_count + bytes_base64_count)) 

echo "Combined count: $combined_count" # there was a wrong character in the middlle 
echo "Bytes count: $bytes_count"
echo "Bytes base64: $bytes_base64" # also corrected variable name
echo "Bytes base64 count: $bytes_base64_count" #corrected wrong echo typo
