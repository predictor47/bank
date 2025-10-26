# ICA UAE Services - AWS Deployment Guide

## Prerequisites
- AWS Account with billing enabled
- Domain name (optional)
- Lambda function already deployed: `https://lo1cs2i70l.execute-api.eu-north-1.amazonaws.com/default/ica-email-service`

## Option 1: AWS Amplify (Recommended - Easiest)

### Step 1: Prepare the code
1. Ensure all relative paths are correct
2. Verify Lambda endpoint is accessible from web
3. Test email functionality

### Step 2: Deploy to Amplify
1. Go to AWS Amplify Console
2. Choose "Deploy without Git provider"
3. Upload the entire folder as a ZIP file
4. Configure build settings if needed

### Step 3: Configure Domain (Optional)
1. In Amplify console, go to Domain management
2. Add your custom domain
3. Configure DNS records

## Option 2: AWS S3 + CloudFront

### Step 1: Create S3 Bucket
```bash
aws s3 mb s3://icauaeservices-website
aws s3 website s3://icauaeservices-website --index-document index.html
```

### Step 2: Upload files
```bash
aws s3 sync . s3://icauaeservices-website --delete
```

### Step 3: Create CloudFront Distribution
- Origin: S3 bucket
- Default root object: index.html
- Error pages: 404 -> /index.html

## Email Testing Commands

Test the Lambda function directly:
```bash
curl -X POST https://lo1cs2i70l.execute-api.eu-north-1.amazonaws.com/default/ica-email-service \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "step": "test",
    "data": {"test": "data"}
  }'
```

## CORS Configuration for Lambda

Ensure your Lambda function returns proper CORS headers:
```javascript
return {
    statusCode: 200,
    headers: {
        "Access-Control-Allow-Origin": "*",
        "Access-Control-Allow-Headers": "Content-Type",
        "Access-Control-Allow-Methods": "POST, OPTIONS"
    },
    body: JSON.stringify(response)
};
```

## Production Checklist
- [ ] Test all form submissions
- [ ] Verify email delivery
- [ ] Check mobile responsiveness
- [ ] Test all redirects
- [ ] Verify progress tracking
- [ ] Check error handling
