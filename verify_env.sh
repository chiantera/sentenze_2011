#!/bin/bash
# Verify the existence of the critical start-of-track files for the multi-agent pipeline

echo "Verifying PDF integrity for Track Start Files..."

files=(
"2011_101.pdf"
"2011_201.pdf"
"2011_301.pdf"
"2011_401.pdf"
"2011_501.pdf"
"2011_601.pdf"
"2011_701.pdf"
"2011_809.pdf"
)

all_ok=true

for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "[OK] Found $file"
        # Optional: Check if readable by pdftotext
        if pdftotext -layout "$file" - | head -n 1 > /dev/null 2>&1; then
            echo "   -> Readable by pdftotext"
        else
            echo "   -> [ERROR] Corrupt or unreadable PDF"
            all_ok=false
        fi
    else
        echo "[MISSING] Would assign to agent but file not found: $file"
        all_ok=false
    fi
done

if [ "$all_ok" = true ]; then
    echo "SUCCESS: All tracks are ready for assignment."
else
    echo "WARNING: Some tracks have missing or corrupt start files."
fi
