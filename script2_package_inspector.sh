#!/bin/bash
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Course: Open Source Software
# Purpose: Check if VLC is installed, display its metadata, and print a philosophy note
# Usage: ./script2_package_inspector.sh [package_name]
#        Defaults to 'vlc' if no argument is given

# --- Accept optional package name argument; default to vlc ---
PACKAGE=${1:-"vlc"}

echo "============================================"
echo "  FOSS Package Inspector"
echo "  Checking package: $PACKAGE"
echo "============================================"

# --- Detect which package manager is available on this system ---
if command -v rpm &>/dev/null; then
    PKG_MANAGER="rpm"
elif command -v dpkg &>/dev/null; then
    PKG_MANAGER="dpkg"
else
    echo "Error: No supported package manager found (rpm or dpkg required)."
    exit 1
fi

echo "  Package manager detected: $PKG_MANAGER"
echo ""

# --- Check installation status and display details ---
if [ "$PKG_MANAGER" = "rpm" ]; then
    # RPM-based system (Fedora, CentOS, RHEL)
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "$PACKAGE is INSTALLED."
        echo ""
        echo "Package details (via rpm -qi):"
        echo "------------------------------"
        # Pipe rpm query output through grep to extract key fields only
        rpm -qi "$PACKAGE" | grep -E 'Version|License|Summary|URL'
    else
        echo "$PACKAGE is NOT installed."
        echo "Install with: sudo dnf install $PACKAGE"
    fi
else
    # Debian-based system (Ubuntu, Debian, Linux Mint)
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo "$PACKAGE is INSTALLED."
        echo ""
        echo "Package details (via dpkg):"
        echo "---------------------------"
        # Use apt-cache show for richer metadata if available
        if command -v apt-cache &>/dev/null; then
            apt-cache show "$PACKAGE" 2>/dev/null | grep -E '^Version|^Homepage|^Description'
        else
            dpkg -l "$PACKAGE" | grep "^ii"
        fi
    else
        echo "$PACKAGE is NOT installed."
        echo "Install with: sudo apt install $PACKAGE"
    fi
fi

echo ""
echo "--- Open Source Philosophy Note ---"

# --- Case statement: match package name to a philosophy note ---
case "$PACKAGE" in
    vlc)
        echo "VLC: Born in a French university, shared with the world."
        echo "It plays everything because it believes you own your media." ;;
    httpd|apache2)
        echo "Apache: The web server that built the open internet."
        echo "Powers over 30% of all websites — completely free." ;;
    mysql|mariadb)
        echo "MySQL/MariaDB: Open source at the heart of millions of apps."
        echo "MySQL's dual-license model is a study in open-source economics." ;;
    git)
        echo "Git: Linus Torvalds built it in two weeks when proprietary tools failed him."
        echo "Now it underpins virtually all software development on Earth." ;;
    python3|python)
        echo "Python: A language shaped entirely by community consensus."
        echo "The PSF license is one of the most permissive in open source." ;;
    firefox)
        echo "Firefox: A nonprofit's principled stand for an open, user-respecting web."
        echo "Without Firefox, Google Chrome might be the only browser that matters." ;;
    libreoffice)
        echo "LibreOffice: Born from a community fork of OpenOffice."
        echo "A lesson in what happens when a community refuses to be owned." ;;
    *)
        echo "$PACKAGE: Another open-source tool standing on community shoulders."
        echo "Check its license at https://spdx.org/licenses/" ;;
esac

echo "============================================"
