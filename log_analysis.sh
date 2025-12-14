#!/bin/bash

# Check if log file is provided
if [ -z "$1" ]; then
  echo "Usage: $0 <access_log_file>"
  exit 1
fi

LOGFILE="$1"

if [ ! -f "$LOGFILE" ]; then
  echo "Error: File does not exist"
  exit 1
fi

echo "Top 5 IP addresses with most requests"
awk '{print $1}' "$LOGFILE" | sort | uniq -c | sort -nr | head -5
echo

echo "Top 5 most requested paths"
awk -F\" '{print $2}' "$LOGFILE" | awk '{print $2}' | sort | uniq -c | sort -nr | head -5
echo

echo "Top 5 response status codes"
awk '{print $9}' "$LOGFILE" | sort | uniq -c | sort -nr | head -5
echo

echo "Top 5 user agents"
awk -F\" '{print $6}' "$LOGFILE" | sort | uniq -c | sort -nr | head -5

