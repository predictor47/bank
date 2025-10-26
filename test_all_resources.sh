#!/bin/bash
echo "=== TESTING ALL CRITICAL RESOURCES ==="
errors=0
success=0

# Test critical CSS files
css_files=(
  "wp-content/plugins/contact-form-7/includes/css/styles.css"
  "wp-content/plugins/elementor/assets/css/frontend.min.css"
  "wp-content/themes/hello-elementor/assets/css/reset.css"
  "wp-content/uploads/elementor/css/post-61.css"
  "wp-content/uploads/elementor/css/post-1045.css"
)

echo "--- Testing CSS Files ---"
for file in "${css_files[@]}"; do
  status=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:8000/$file")
  if [ "$status" = "200" ]; then
    ((success++))
    echo "✅ $file"
  else
    ((errors++))
    echo "❌ $file (HTTP $status)"
  fi
done

# Test critical JS files
js_files=(
  "wp-includes/js/jquery/jquery.min.js"
  "wp-includes/js/dist/hooks.min.js"
  "wp-content/plugins/elementor/assets/js/frontend.min.js"
  "wp-content/plugins/contact-form-7/includes/js/index.js"
)

echo ""
echo "--- Testing JS Files ---"
for file in "${js_files[@]}"; do
  status=$(curl -s -o /dev/null -w "%{http_code}" "http://localhost:8000/$file")
  if [ "$status" = "200" ]; then
    ((success++))
    echo "✅ $file"
  else
    ((errors++))
    echo "❌ $file (HTTP $status)"
  fi
done

echo ""
echo "================================"
echo "✅ Success: $success"
echo "❌ Errors: $errors"
echo "================================"
