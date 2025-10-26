# DEPLOYMENT GUIDE FOR AEICASERVICES.COM

## Prerequisites
- Domain: http://aeicaservices.com/ (Hostinger)
- AWS Lambda Function: ✅ Already deployed
- Email Service: AWS SES via Lambda

## Step 1: Upload Files to Hostinger

### Files to Upload:
```
/public_html/
├── index.html
├── lambda-email-service.js
├── deploy-config.js
├── email-test.js
├── otp-1.html
├── otp-2.html
├── otp-3.html
├── otp-4.html
├── otp-5.html
├── /bank-information/
│   └── index.html
├── /about/
│   └── index.html
├── /contact/
│   └── index.html
├── /wp-content/ (entire folder)
├── /wp-includes/ (entire folder)
└── /wp-json/ (entire folder)
```

### Upload Methods:
1. **File Manager (Recommended)**
   - Login to Hostinger hPanel
   - Go to "File Manager"
   - Navigate to public_html
   - Upload all files maintaining folder structure

2. **FTP/SFTP**
   - Use FileZilla or similar
   - Host: your-domain.com
   - Username: Your hosting username
   - Password: Your hosting password

## Step 2: Test Email Service

After uploading, test the email service:

1. Open browser dev tools (F12)
2. Navigate to: http://aeicaservices.com/
3. In console, run: `testEmailService()`
4. Should see: "✅ Email service is working!"

## Step 3: Test Complete Flow

### Bank Information → OTP Flow:
1. Go to: http://aeicaservices.com/bank-information/
2. Fill out the form with test data
3. Submit and verify:
   - Email sent with bank data
   - Redirects to OTP-1 (55%)
4. Continue through OTP-1 → OTP-2 → OTP-3 → OTP-4 → OTP-5
5. Final step should:
   - Send comprehensive email with ALL data
   - Redirect back to homepage

## Step 4: Verify Email Sending

Check your email (shainmendis@outlook.com) for:
- ✅ Bank-info email
- ✅ OTP-1 email (with accumulated data)
- ✅ OTP-2 email (with accumulated data)
- ✅ OTP-3 email (with accumulated data)
- ✅ OTP-4 email (with accumulated data)
- ✅ OTP-5 email (with ALL verification data)

## Step 5: Domain Configuration

### Update Lambda CORS (if needed):
If you get CORS errors, update Lambda function:

```python
def lambda_handler(event, context):
    # ... existing code ...
    
    return {
        'statusCode': 200,
        'headers': {
            'Access-Control-Allow-Origin': 'http://aeicaservices.com',
            'Access-Control-Allow-Headers': 'Content-Type',
            'Access-Control-Allow-Methods': 'POST'
        },
        'body': json.dumps(response)
    }
```

## Step 6: SSL Certificate (Optional but Recommended)

1. In Hostinger hPanel, go to "SSL"
2. Enable "Let's Encrypt SSL"
3. Update all URLs from `http://` to `https://`

## Troubleshooting

### Email Not Sending:
1. Check browser console for errors
2. Verify Lambda endpoint is accessible
3. Test with: `curl -X POST "https://lo1cs2i70l.execute-api.eu-north-1.amazonaws.com/default/ica-email-service" -H "Content-Type: application/json" -d '{"email":"test@example.com","step":"test","data":{"test":"deployment"}}'`

### Forms Not Submitting:
1. Check if `lambda-email-service.js` is loaded
2. Verify `deploy-config.js` is loaded
3. Check console for JavaScript errors

### Redirects Not Working:
1. Verify file paths are correct
2. Check that all HTML files are uploaded
3. Ensure relative paths are used (not absolute URLs)

## Post-Deployment Verification

Run this in browser console on any page:
```javascript
verifyDeployment()
```

Should return:
```javascript
{
  emailService: true,
  scriptsLoaded: true,
  domain: "aeicaservices.com",
  ready: true
}
```

## Success Criteria

✅ All pages load correctly
✅ Email service responds to tests
✅ Form submissions send emails at each step
✅ Data accumulates through the verification flow
✅ Final email contains complete user data
✅ Redirects work properly between pages
✅ No console errors on any page

## Contact

If you encounter issues:
- Check Lambda CloudWatch logs
- Verify email recipient: shainmendis@outlook.com
- Ensure domain points to correct hosting
