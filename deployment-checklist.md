# AWS Deployment Checklist

## Pre-Deployment Preparation

### 1. File Structure Audit
- ✅ HTML files optimized
- ✅ CSS files minified
- ✅ JavaScript files optimized
- ✅ Images compressed
- ✅ PHP email service converted to Lambda

### 2. Domain Requirements
- Domain: icauaeservices.com
- SSL Certificate needed
- DNS management access required

### 3. AWS Services Required
- S3 (Static hosting)
- CloudFront (CDN)
- Route 53 (DNS)
- Certificate Manager (SSL)
- Lambda (Email service)
- API Gateway (Email endpoint)

## Deployment Steps

### Phase 1: S3 Setup
1. Create S3 bucket
2. Configure static website hosting
3. Upload files
4. Set bucket policy

### Phase 2: CloudFront Setup
1. Create distribution
2. Configure origin settings
3. Set custom domain
4. Enable compression

### Phase 3: SSL Certificate
1. Request certificate in ACM
2. Validate domain ownership
3. Associate with CloudFront

### Phase 4: Route 53 DNS
1. Create hosted zone
2. Configure A/AAAA records
3. Point to CloudFront distribution

### Phase 5: Lambda Email Service
1. Convert PHP to Lambda function
2. Set up API Gateway
3. Configure CORS
4. Update frontend URLs

## Post-Deployment
- Test all functionality
- Verify SSL certificate
- Check email service
- Performance optimization
