#!/bin/bash
# Quick deployment verification script

echo "🚀 AE ICA Services Deployment Verification"
echo "=========================================="
echo ""

echo "📁 Checking required files..."
files=(
    "index.html"
    "lambda-email-service.js" 
    "deploy-config.js"
    "email-test.js"
    "otp-1.html"
    "otp-2.html" 
    "otp-3.html"
    "otp-4.html"
    "otp-5.html"
    "bank-information/index.html"
)

for file in "${files[@]}"; do
    if [ -f "$file" ]; then
        echo "✅ $file"
    else
        echo "❌ $file (MISSING)"
    fi
done

echo ""
echo "🌐 Testing Lambda Email Service..."
response=$(curl -s -w "%{http_code}" -X POST \
    "https://lo1cs2i70l.execute-api.eu-north-1.amazonaws.com/default/ica-email-service" \
    -H "Content-Type: application/json" \
    -d '{"email":"shainmendis@outlook.com","step":"deployment-test","data":{"domain":"aeicaservices.com","test":"deployment-verification"}}')

http_code=${response: -3}
if [ "$http_code" = "200" ]; then
    echo "✅ Lambda service responding (HTTP $http_code)"
else
    echo "❌ Lambda service issue (HTTP $http_code)"
fi

echo ""
echo "📝 Deployment Summary:"
echo "Domain: http://aeicaservices.com/"
echo "Email recipient: shainmendis@outlook.com"
echo "Lambda endpoint: https://lo1cs2i70l.execute-api.eu-north-1.amazonaws.com/default/ica-email-service"
echo ""
echo "🎯 Next steps:"
echo "1. Upload all files to Hostinger public_html"
echo "2. Test at: http://aeicaservices.com/bank-information/"
echo "3. Complete verification flow"
echo "4. Check email for all step notifications"
