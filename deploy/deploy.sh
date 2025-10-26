#!/bin/bash

# AWS Deployment Script for ICA UAE Services
echo "🚀 Starting AWS Deployment for ICA UAE Services..."

# Set variables
BUCKET_NAME="icauaeservices-website"
DISTRIBUTION_ID=""  # Will be set after CloudFront creation
REGION="eu-north-1"

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "❌ AWS CLI is not installed. Please install it first."
    echo "Download from: https://aws.amazon.com/cli/"
    exit 1
fi

# Check if user is logged in to AWS
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ Not authenticated with AWS. Please run 'aws configure' first."
    exit 1
fi

echo "✅ AWS CLI is configured."

# Create S3 bucket for website hosting
echo "📦 Creating S3 bucket: $BUCKET_NAME"
aws s3api create-bucket \
    --bucket $BUCKET_NAME \
    --region $REGION \
    --create-bucket-configuration LocationConstraint=$REGION

# Enable static website hosting
echo "🌐 Enabling static website hosting..."
aws s3 website s3://$BUCKET_NAME \
    --index-document index.html \
    --error-document error.html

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

aws s3api put-bucket-policy \
    --bucket $BUCKET_NAME \
    --policy file://bucket-policy.json

# Upload website files
echo "📤 Uploading website files..."
aws s3 sync ../ s3://$BUCKET_NAME \
    --exclude "deploy/*" \
    --exclude ".git/*" \
    --exclude "*.md" \
    --exclude ".DS_Store" \
    --delete

echo "✅ Deployment completed!"
echo "🌐 Website URL: http://$BUCKET_NAME.s3-website.$REGION.amazonaws.com"
echo ""
echo "Next steps:"
echo "1. Set up CloudFront distribution for better performance"
echo "2. Configure custom domain"
echo "3. Set up SSL certificate"
