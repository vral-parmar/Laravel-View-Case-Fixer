#!/bin/bash

LOG_FILE="fix-home-replacements.log"
> "$LOG_FILE"

echo "🔍 Scanning for .home. in view references..."

# Search all .php and .blade.php files except vendor and storage
grep -rl --exclude-dir={vendor,storage,node_modules} --include=*.php --include=*.blade.php '\.home\.' . | while read -r file; do
    MATCHES=$(grep -n '\.home\.' "$file")

    if [[ -n "$MATCHES" ]]; then
        echo -e "\n📄 File: $file" | tee -a "$LOG_FILE"
        echo "$MATCHES" | tee -a "$LOG_FILE"

        # Make the replacement
        sed -i 's/\.home\./\.Home\./g' "$file"

        echo "✅ Replaced .home. with .Home. in $file" | tee -a "$LOG_FILE"
    fi
done

echo -e "\n✅ Done. Log saved to $LOG_FILE"
