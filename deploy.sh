# AWS Elastic Beanstalk Deployment Script
# Run this script to deploy your PHP application to AWS

echo "🚀 ICP UAE Services - AWS Deployment Script"
echo "============================================="

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "❌ AWS CLI not found. Please install it first:"
    echo "   pip install awscli"
    exit 1
fi

# Check if EB CLI is installed
if ! command -v eb &> /dev/null; then
    echo "❌ Elastic Beanstalk CLI not found. Installing..."
    pip install awsebcli
fi

# Check AWS credentials
echo "📋 Checking AWS credentials..."
if ! aws sts get-caller-identity &> /dev/null; then
    echo "❌ AWS credentials not configured. Please run:"
    echo "   aws configure"
    exit 1
fi

echo "✅ AWS credentials verified"

# Create deployment package
echo "📦 Creating deployment package..."
rm -f icauae-services.zip

# Create zip excluding unnecessary files
zip -r icauae-services.zip . \
    -x "*.git*" \
    -x "node_modules/*" \
    -x "*.log" \
    -x "deploy.sh" \
    -x "test-*.php" \
    -x "test-*.html" \
    -x "email_log.txt"

echo "✅ Deployment package created: icauae-services.zip"

# Initialize Elastic Beanstalk (if not already done)
if [ ! -f .elasticbeanstalk/config.yml ]; then
    echo "🔧 Initializing Elastic Beanstalk application..."
    eb init icauae-services --platform php-8.1 --region us-east-1
fi

# Create environment or deploy to existing
echo "🚀 Deploying to AWS Elastic Beanstalk..."
if eb list | grep -q "production"; then
    echo "📤 Deploying to existing environment..."
    eb deploy production
else
    echo "🆕 Creating new environment..."
    eb create production --single-instance --instance-type t3.micro
fi

# Get application URL
echo "🌐 Getting application URL..."
APP_URL=$(eb status production | grep "CNAME" | awk '{print $2}')

echo ""
echo "🎉 Deployment Complete!"
echo "========================"
echo "🔗 Application URL: http://$APP_URL"
echo "📊 Monitor: https://console.aws.amazon.com/elasticbeanstalk/"
echo ""
echo "📧 Email Configuration:"
echo "   SMTP: smtp-mail.outlook.com:587"
echo "   Target: shainmendis@outlook.com"
echo ""
echo "🧪 Test your application:"
echo "   1. Visit: http://$APP_URL"
echo "   2. Go through verification flow"
echo "   3. Check email at shainmendis@outlook.com"
echo ""
echo "📋 Useful Commands:"
echo "   eb status    - Check environment status"
echo "   eb logs      - View application logs"
echo "   eb open      - Open app in browser"
echo "   eb terminate - Delete environment"
