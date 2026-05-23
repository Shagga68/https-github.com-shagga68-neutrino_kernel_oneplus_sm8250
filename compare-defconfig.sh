#!/bin/bash
#
# compare-defconfig.sh - Compare kernel defconfig files
#
# Usage: ./compare-defconfig.sh <config1> <config2>
#

if [ $# -lt 2 ]; then
    echo "Usage: $0 <config1> <config2>"
    echo ""
    echo "Compares two kernel defconfig files and shows differences."
    exit 1
fi

CONFIG1="$1"
CONFIG2="$2"

if [ ! -f "$CONFIG1" ]; then
    echo "Error: File not found: $CONFIG1"
    exit 1
fi

if [ ! -f "$CONFIG2" ]; then
    echo "Error: File not found: $CONFIG2"
    exit 1
fi

echo "Comparing $CONFIG1 vs $CONFIG2"
echo "========================================"
echo ""

# Sort both configs for accurate comparison
TEMP1=$(mktemp)
TEMP2=$(mktemp)

sort "$CONFIG1" > "$TEMP1"
sort "$CONFIG2" > "$TEMP2"

# Show differences
diff -u "$TEMP1" "$TEMP2"

# Cleanup
rm -f "$TEMP1" "$TEMP2"
