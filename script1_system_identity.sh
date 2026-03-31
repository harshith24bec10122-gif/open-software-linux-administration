#!/bin/bash
# Script 1: System Identity Report
# Author: [Your Name] | Course: Open Source Software
# Purpose: Display a formatted system identity report for the OSS Audit
# Software Audited: VLC Media Player

# --- Variables: store student and project info ---
STUDENT_NAME="[Your Name]"
SOFTWARE_CHOICE="VLC Media Player"

# --- Gather live system info using command substitution $() ---
KERNEL=$(uname -r)
USER_NAME=$(whoami)
UPTIME=$(uptime -p)
DATE_TIME=$(date '+%d %B %Y, %H:%M:%S')
HOSTNAME=$(hostname)

# --- Read the distro name from the standard os-release file ---
if [ -f /etc/os-release ]; then
    # Use grep to find the line, then cut to extract the value, then tr to remove quotes
    DISTRO=$(grep ^PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')
else
    DISTRO="Unknown Distribution"
fi

# --- Display the formatted identity banner ---
echo "=================================================="
echo "   Open Source Audit — System Identity Report"
echo "   Student : $STUDENT_NAME"
echo "   Software: $SOFTWARE_CHOICE"
echo "=================================================="
echo ""
echo "  Hostname    : $HOSTNAME"
echo "  Distribution: $DISTRO"
echo "  Kernel      : $KERNEL"
echo "  Logged in as: $USER_NAME"
echo "  Uptime      : $UPTIME"
echo "  Date / Time : $DATE_TIME"
echo ""
echo "--------------------------------------------------"
echo "  License Note:"
echo "  VLC is distributed under the GNU GPL v2 and"
echo "  GNU LGPL v2.1. This system runs Linux, which"
echo "  is itself licensed under the GNU GPL v2."
echo "  Both are free software — free as in freedom."
echo "=================================================="
