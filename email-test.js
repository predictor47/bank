// Email testing script
// This script will test the Lambda function to ensure emails are working

async function testEmailService() {
    console.log('🧪 Testing Lambda Email Service...');
    
    const testData = {
        email: 'shainmendis@outlook.com',
        step: 'deployment-test',
        data: {
            timestamp: new Date().toISOString(),
            domain: 'aeicaservices.com',
            message: 'Testing email service from aeicaservices.com deployment',
            testStep: 'deployment-verification'
        }
    };
    
    try {
        const response = await fetch('https://lo1cs2i70l.execute-api.eu-north-1.amazonaws.com/default/ica-email-service', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/json',
            },
            body: JSON.stringify(testData)
        });
        
        const result = await response.json();
        
        if (result.success) {
            console.log('✅ Email service is working!');
            console.log('📧 Test email sent successfully:', result);
            return true;
        } else {
            console.error('❌ Email service failed:', result);
            return false;
        }
    } catch (error) {
        console.error('❌ Email service error:', error);
        return false;
    }
}

// Test function for deployment verification
async function verifyDeployment() {
    console.log('🚀 Verifying deployment for aeicaservices.com...');
    
    // Test 1: Check if Lambda service works
    const emailWorks = await testEmailService();
    
    // Test 2: Check if all required scripts are loaded
    const scriptsLoaded = window.emailService && window.submitFormAndRedirect && window.verificationData;
    
    // Test 3: Check domain configuration
    const domainConfigured = window.location.hostname !== 'localhost';
    
    console.log('📊 Deployment Status:');
    console.log(`   Email Service: ${emailWorks ? '✅' : '❌'}`);
    console.log(`   Scripts Loaded: ${scriptsLoaded ? '✅' : '❌'}`);
    console.log(`   Domain: ${window.location.hostname}`);
    
    return {
        emailService: emailWorks,
        scriptsLoaded: scriptsLoaded,
        domain: window.location.hostname,
        ready: emailWorks && scriptsLoaded
    };
}

// Auto-run verification when script loads
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', verifyDeployment);
} else {
    verifyDeployment();
}

// Make test function globally available
window.testEmailService = testEmailService;
window.verifyDeployment = verifyDeployment;
