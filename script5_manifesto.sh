#!/bin/bash
# Script 5: Open Source Manifesto Generator
# Author: [Your Name] | Course: Open Source Software
# Purpose: Generate a personalised open-source philosophy statement from user input
# Concepts: read -p, string concatenation, output redirection (>), date, cat, alias

echo "=================================================="
echo "  Open Source Manifesto Generator"
echo "  VLC Media Player OSS Audit — [Your Name]"
echo "=================================================="
echo ""
echo "Answer three questions to generate your manifesto."
echo "(Your answers will be woven into a philosophy statement)"
echo ""

# --- Gather user input interactively using read -p ---
# -p allows an inline prompt string
read -p "1. Name one open-source tool you use every day: " TOOL
read -p "2. In one word, what does 'freedom' mean to you? " FREEDOM
read -p "3. Name one thing you would build and share freely: " BUILD

# --- Validate that the user provided non-empty answers ---
if [ -z "$TOOL" ] || [ -z "$FREEDOM" ] || [ -z "$BUILD" ]; then
    echo "Error: All three questions must be answered."
    exit 1
fi

# --- Generate timestamp and output filename ---
# date command formats the date as a readable string and as a file-safe timestamp
DATE=$(date '+%d %B %Y')
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')

# String concatenation: combine username and timestamp into filename
OUTPUT="manifesto_$(whoami)_${TIMESTAMP}.txt"

echo ""
echo "Generating your manifesto..."
echo ""

# --- Write manifesto to file using output redirection ---
# > creates/overwrites the file; >> appends subsequent lines

echo "=============================================" > "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO"                  >> "$OUTPUT"
echo "  Generated on : $DATE"                       >> "$OUTPUT"
echo "  Author       : $(whoami)"                  >> "$OUTPUT"
echo "=============================================" >> "$OUTPUT"
echo ""                                             >> "$OUTPUT"

# --- Compose the philosophy paragraph using the user's three answers ---
# Variables $TOOL, $FREEDOM, $BUILD are embedded via string concatenation
echo "Every day, I rely on $TOOL — not because a corporation"         >> "$OUTPUT"
echo "told me to, but because someone, somewhere, chose to build it"  >> "$OUTPUT"
echo "and give it away. That act of generosity is what $FREEDOM"      >> "$OUTPUT"
echo "means to me in the context of software: not just the absence"   >> "$OUTPUT"
echo "of a price tag, but the presence of a right."                   >> "$OUTPUT"
echo ""                                                                >> "$OUTPUT"
echo "The right to read the code. The right to change it."            >> "$OUTPUT"
echo "The right to share it. The right to understand the tools"       >> "$OUTPUT"
echo "that shape your world."                                         >> "$OUTPUT"
echo ""                                                                >> "$OUTPUT"
echo "I believe that software which serves the public should be open" >> "$OUTPUT"
echo "to the public. When tools are locked away, the world is shaped" >> "$OUTPUT"
echo "only by whoever holds the key."                                 >> "$OUTPUT"
echo ""                                                                >> "$OUTPUT"
echo "One day, I intend to build $BUILD and release it freely —"      >> "$OUTPUT"
echo "because I have stood on the shoulders of giants who did"        >> "$OUTPUT"
echo "the same for me. This is my commitment to the open-source"      >> "$OUTPUT"
echo "community. This is my manifesto."                               >> "$OUTPUT"
echo ""                                                                >> "$OUTPUT"
echo "  — $(whoami) | $DATE"                                          >> "$OUTPUT"
echo "============================================="                  >> "$OUTPUT"

# --- Display the saved manifesto using cat ---
echo "Manifesto saved to: $OUTPUT"
echo ""
cat "$OUTPUT"

# --- Alias concept (demonstrated as a comment) ---
# Aliases are shell session shortcuts defined in ~/.bashrc.
# Example alias for this script:
#   alias manifesto='bash ~/oss-audit-scripts/script5_manifesto.sh'
# After adding this line to ~/.bashrc and running 'source ~/.bashrc',
# you can simply type 'manifesto' in any terminal to run this script.
echo ""
echo "Tip: Add this line to ~/.bashrc to create a permanent alias:"
echo "  alias manifesto='bash $(realpath $0)'"
echo "Then run: source ~/.bashrc"
echo "Now you can just type 'manifesto' from anywhere!"
echo "=================================================="
