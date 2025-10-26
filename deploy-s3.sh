#!/bin/bash
# AWS S3 Deployment Script for aeicaservices.com

set -e

echo "🚀 Deploying aeicaservices.com to AWS S3..."

# Configuration
BUCKET_NAME="aeicaservices-website-bucket"
REGION="eu-north-1"
CLOUDFRONT_DISTRIBUTION_ID="" # Add this after creating CloudFront

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}📁 Checking files...${NC}"

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo -e "${RED}❌ AWS CLI not found. Please install AWS CLI first.${NC}"
    exit 1
fi

# Check if bucket exists
if ! aws s3 ls "s3://$BUCKET_NAME" 2>&1 >/dev/null; then
    echo -e "${BLUE}🪣 Creating S3 bucket: $BUCKET_NAME${NC}"
    
    # Create bucket
    aws s3 mb "s3://$BUCKET_NAME" --region $REGION
    
    # Enable static website hosting
    aws s3 website "s3://$BUCKET_NAME" \
        --index-document index.html \
        --error-document index.html
    
    # Set bucket policy for public read access
    cat > bucket-policy.json << EOF
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::$BUCKET_NAME/*"
    }
  ]
}
EOF
    
    aws s3api put-bucket-policy --bucket $BUCKET_NAME --policy file://bucket-policy.json
    rm bucket-policy.json
    
    echo -e "${GREEN}✅ Bucket created and configured${NC}"
fi

echo -e "${BLUE}📤 Uploading files to S3...${NC}"

# Sync files to S3
aws s3 sync . "s3://$BUCKET_NAME" \
    --exclude "*.md" \
    --exclude "*.sh" \
    --exclude ".git/*" \
    --exclude "bucket-policy.json" \
    --delete

# Set correct content types for key files
aws s3 cp "s3://$BUCKET_NAME/lambda-email-service.js" "s3://$BUCKET_NAME/lambda-email-service.js" --content-type "application/javascript"
aws s3 cp "s3://$BUCKET_NAME/deploy-config.js" "s3://$BUCKET_NAME/deploy-config.js" --content-type "application/javascript"
aws s3 cp "s3://$BUCKET_NAME/email-test.js" "s3://$BUCKET_NAME/email-test.js" --content-type "application/javascript"

echo -e "${GREEN}✅ Upload complete!${NC}"

# Get website endpoint
WEBSITE_ENDPOINT=$(aws s3api get-bucket-website --bucket $BUCKET_NAME --query 'IndexDocument.Suffix' --output text 2>/dev/null || echo "")
if [ -n "$WEBSITE_ENDPOINT" ]; then
    echo -e "${BLUE}🌐 Website URL: http://$BUCKET_NAME.s3-website.$REGION.amazonaws.com${NC}"
fi

# Invalidate CloudFront if distribution ID is provided
if [ -n "$CLOUDFRONT_DISTRIBUTION_ID" ]; then
    echo -e "${BLUE}🔄 Invalidating CloudFront cache...${NC}"
    aws cloudfront create-invalidation \
        --distribution-id $CLOUDFRONT_DISTRIBUTION_ID \
        --paths "/*"
    echo -e "${GREEN}✅ CloudFront invalidation started${NC}"
fi

echo -e "${GREEN}🎉 Deployment completed successfully!${NC}"
echo -e "${BLUE}Next steps:${NC}"
echo "1. Create CloudFront distribution pointing to S3 bucket"
echo "2. Request SSL certificate for aeicaservices.com"
echo "3. Update Hostinger DNS to point to CloudFront"
echo "4. Test email service at: https://aeicaservices.com"
