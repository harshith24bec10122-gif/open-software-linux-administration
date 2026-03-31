#!/bin/bash
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Course: Open Source Software
# Purpose: Audit disk usage and permissions for key system and VLC-specific directories

# --- Define the list of system directories to audit as an array ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/lib" "/usr/share")

echo "=================================================="
echo "  Disk and Permission Auditor"
echo "  System: $(hostname) | Date: $(date '+%d %B %Y')"
echo "=================================================="
echo ""
echo "System Directory Audit"
echo "----------------------"

# Print a formatted table header using printf for column alignment
printf "%-22s %-12s %-10s %-10s %-10s\n" "Directory" "Permissions" "Owner" "Group" "Size"
echo "--------------------------------------------------------------------"

# --- For loop: iterate over each directory in the DIRS array ---
for DIR in "${DIRS[@]}"; do
    # Test if the path is a valid directory before processing
    if [ -d "$DIR" ]; then
        # Use awk to extract specific fields from ls -ld output:
        # Field 1 = permissions string, Field 3 = owner, Field 4 = group
        PERMS=$(ls -ld "$DIR" | awk '{print $1}')
        OWNER=$(ls -ld "$DIR" | awk '{print $3}')
        GROUP=$(ls -ld "$DIR" | awk '{print $4}')
        # du -sh gives human-readable size; cut extracts the size field (before the tab)
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-22s %-12s %-10s %-10s %-10s\n" "$DIR" "$PERMS" "$OWNER" "$GROUP" "$SIZE"
    else
        # Directory does not exist on this system
        printf "%-22s %s\n" "$DIR" "[does not exist]"
    fi
done

echo ""
echo "=================================================="
echo "  VLC-Specific Directory Check"
echo "=================================================="

# --- List of directories that VLC uses on Linux ---
VLC_DIRS=(
    "/usr/bin/vlc"
    "/usr/lib/vlc"
    "/usr/lib/vlc/plugins"
    "/usr/share/vlc"
    "/usr/share/doc/vlc"
    "$HOME/.config/vlc"
)

echo ""
printf "%-35s %-15s %-10s\n" "VLC Path" "Permissions" "Status"
echo "-----------------------------------------------------------"

for VDIR in "${VLC_DIRS[@]}"; do
    if [ -d "$VDIR" ] || [ -f "$VDIR" ]; then
        # Get permissions for file or directory
        PERMS=$(ls -ld "$VDIR" | awk '{print $1}')
        printf "%-35s %-15s %-10s\n" "$VDIR" "$PERMS" "FOUND"
    else
        printf "%-35s %-15s %-10s\n" "$VDIR" "---" "NOT FOUND"
    fi
done

echo ""
echo "Note: 'NOT FOUND' entries indicate VLC is not installed"
echo "or uses a different path on this distribution."
echo "=================================================="
