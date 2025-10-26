#!/bin/bash
# AWS Amplify Deployment Script for aeicaservices.com

set -e

echo "🚀 Preparing aeicaservices.com for AWS Amplify..."

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo -e "${RED}❌ Git not found. Please install Git first.${NC}"
    exit 1
fi

echo -e "${BLUE}📁 Initializing Git repository...${NC}"

# Initialize git if not already done
if [ ! -d ".git" ]; then
    git init
    echo -e "${GREEN}✅ Git repository initialized${NC}"
fi

# Create .gitignore
cat > .gitignore << EOF
# Dependencies
node_modules/
npm-debug.log*

# Build outputs
build/
dist/

# Environment variables
.env
.env.local
.env.production

# IDE files
.vscode/
.idea/
*.swp
*.swo

# OS files
.DS_Store
Thumbs.db

# Logs
*.log

# Temporary files
*.tmp
*.temp
EOF

# Add all files
git add .

# Check if there are changes to commit
if git diff --staged --quiet; then
    echo -e "${YELLOW}⚠️  No changes to commit${NC}"
else
    # Commit changes
    git commit -m "Deploy aeicaservices.com - $(date '+%Y-%m-%d %H:%M:%S')"
    echo -e "${GREEN}✅ Changes committed${NC}"
fi

echo -e "${BLUE}📋 Ready for AWS Amplify deployment!${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Push this repository to GitHub/GitLab:"
echo "   git remote add origin https://github.com/your-username/aeicaservices.git"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "2. Go to AWS Amplify Console:"
echo "   https://console.aws.amazon.com/amplify/"
echo ""
echo "3. Click 'Host your web app'"
echo "4. Connect your GitHub/GitLab repository"
echo "5. Select branch: main"
echo "6. Deploy!"
echo ""
echo "7. Add custom domain: aeicaservices.com"
echo "8. Update Hostinger DNS with Amplify's CNAME records"
echo ""
echo -e "${GREEN}🎉 Repository ready for deployment!${NC}"

# Display repository info
echo -e "${BLUE}📊 Repository status:${NC}"
echo "Files ready for deployment:"
ls -la *.html *.js 2>/dev/null | head -10
