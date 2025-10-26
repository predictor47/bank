# AWS Lambda Deployment Package
# Run these commands to deploy your FREE email service

# 1. Create deployment package
mkdir lambda-email-service
cd lambda-email-service
cp ../lambda-email-handler.js index.js

# 2. Create package.json
cat > package.json << 'EOF'
{
  "name": "ica-email-service",
  "version": "1.0.0",
  "description": "Free email service for ICA UAE verification",
  "main": "index.js",
  "dependencies": {
    "aws-sdk": "^2.1400.0"
  }
}
EOF

# 3. Install dependencies (if needed - aws-sdk is pre-installed in Lambda)
# npm install

# 4. Create deployment ZIP
zip -r ../ica-email-service.zip .

echo "✅ Deployment package created: ica-email-service.zip"
echo ""
echo "🚀 Next steps:"
echo "1. Go to AWS Lambda Console"
echo "2. Create Function → Author from scratch"
echo "3. Function name: ica-email-service"
echo "4. Runtime: Node.js 18.x"
echo "5. Upload ica-email-service.zip"
echo "6. Add trigger: API Gateway (HTTP API)"
echo "7. Copy the API endpoint URL"
