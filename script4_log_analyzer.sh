#!/bin/bash
# Script 4: Log File Analyzer
# Author: [Your Name] | Course: Open Source Software
# Purpose: Read a log file line by line, count keyword matches, and show last 5 hits
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error

# --- Accept command-line arguments ---
# $1 = log file path (required)
# $2 = search keyword (optional, defaults to "error")
LOGFILE=$1
KEYWORD=${2:-"error"}   # Use "error" as default if no second argument given
COUNT=0                  # Counter variable to track keyword matches

# --- Validate arguments: check a file path was provided ---
if [ -z "$LOGFILE" ]; then
    echo "Usage: $0 <logfile> [keyword]"
    echo "Example: $0 /var/log/syslog error"
    exit 1
fi

echo "=================================================="
echo "  Log File Analyzer"
echo "=================================================="

# --- Check that the specified file actually exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "Error: File '$LOGFILE' not found."
    echo "Common log file locations:"
    echo "  /var/log/syslog       (Debian/Ubuntu)"
    echo "  /var/log/messages     (Fedora/RHEL)"
    echo "  /var/log/auth.log     (authentication events)"
    exit 1
fi

# --- Check for empty file (do-while style retry concept) ---
# If file is empty, warn the user and exit cleanly
if [ ! -s "$LOGFILE" ]; then
    echo "Warning: '$LOGFILE' exists but is empty."
    echo "Try specifying a different log file."
    exit 0
fi

echo "  File   : $LOGFILE"
echo "  Keyword: '$KEYWORD' (case-insensitive)"
echo "  Size   : $(du -sh "$LOGFILE" | cut -f1)"
echo ""
echo "Scanning..."

# --- Main loop: read the log file one line at a time ---
# IFS= prevents stripping of leading/trailing whitespace
# -r prevents backslash interpretation
while IFS= read -r LINE; do
    # If the current line contains the keyword (case-insensitive with -i flag)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        # Increment the counter using arithmetic expansion
        COUNT=$((COUNT + 1))
    fi
done < "$LOGFILE"   # Redirect the file into the while loop as input

echo ""
echo "=================================================="
echo "  RESULT: '$KEYWORD' found $COUNT time(s) in:"
echo "  $LOGFILE"
echo "=================================================="

# --- If matches found, display the last 5 for context ---
if [ "$COUNT" -gt 0 ]; then
    echo ""
    echo "Last 5 matching lines:"
    echo "----------------------"
    # Pipe grep output (all matches) through tail to get the last 5
    grep -i "$KEYWORD" "$LOGFILE" | tail -5
    echo ""
fi

# --- Summary message based on count ---
if [ "$COUNT" -eq 0 ]; then
    echo "No matches found. Log looks clean for keyword '$KEYWORD'."
elif [ "$COUNT" -lt 10 ]; then
    echo "Low occurrence count — likely normal."
elif [ "$COUNT" -lt 100 ]; then
    echo "Moderate occurrence count — worth reviewing."
else
    echo "High occurrence count — investigate this log."
fi

echo "=================================================="
