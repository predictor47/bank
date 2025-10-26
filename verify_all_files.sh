#!/bin/bash
echo "=== VERIFYING ALL REFERENCED FILES ==="
missing=0

# Core WordPress JS
files=(
  "wp-includes/js/dist/hooks.min.js"
  "wp-includes/js/dist/i18n.min.js"
  "wp-includes/js/jquery/ui/core.min.js"
  "wp-includes/js/wp-emoji-release.min.js"
  "wp-includes/js/jquery/jquery.min.js"
  "wp-includes/js/jquery/jquery-migrate.min.js"
)

echo "--- Core WordPress Files ---"
for file in "${files[@]}"; do
  if [ ! -f "$file" ]; then
    echo "❌ $file"
    ((missing++))
  fi
done

# Plugin files
echo ""
echo "--- Plugin Files ---"
plugin_files=(
  "wp-content/plugins/country-phone-field-contact-form-7/assets/css/intlTelInput.min.css"
  "wp-content/plugins/country-phone-field-contact-form-7/assets/css/countrySelect.min.css"
  "wp-content/plugins/country-phone-field-contact-form-7/assets/js/intlTelInput.min.js"
  "wp-content/plugins/country-phone-field-contact-form-7/assets/js/countrySelect.min.js"
  "wp-content/plugins/cf7-conditional-fields/js/scripts.js"
  "wp-content/plugins/elementor/assets/css/widget-progress.min.css"
)

for file in "${plugin_files[@]}"; do
  if [ ! -f "$file" ]; then
    echo "❌ $file"
    ((missing++))
  fi
done

echo ""
if [ $missing -eq 0 ]; then
  echo "✅ All checked files exist!"
else
  echo "⚠️  $missing files are missing"
fi
