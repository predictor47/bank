#!/bin/bash
echo "=== CHECKING MISSING FILES ==="
files=(
  "wp-includes/js/dist/hooks.min.js"
  "wp-includes/js/dist/i18n.min.js"
  "wp-includes/js/jquery/ui/core.min.js"
  "wp-includes/js/wp-emoji-release.min.js"
)

for file in "${files[@]}"; do
  if [ ! -f "$file" ]; then
    echo "❌ MISSING: $file"
  else
    echo "✅ EXISTS: $file"
  fi
done
