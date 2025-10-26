// Production deployment configuration
const PRODUCTION_CONFIG = {
    domain: 'https://aeicaservices.com',
    lambdaEndpoint: 'https://lo1cs2i70l.execute-api.eu-north-1.amazonaws.com/default/ica-email-service',
    emailRecipient: 'shainmendis@outlook.com'
};

// Replace domain-specific URLs for production
document.addEventListener('DOMContentLoaded', function() {
    // Update any hardcoded icauaeservices.com URLs to aeicaservices.com
    const links = document.querySelectorAll('a[href*="icauaeservices.com"]');
    links.forEach(link => {
        if (link.href.includes('icauaeservices.com')) {
            link.href = link.href.replace('https://icauaeservices.com', PRODUCTION_CONFIG.domain);
        }
    });
    
    // Update form actions
    const forms = document.querySelectorAll('form[action*="icauaeservices.com"]');
    forms.forEach(form => {
        if (form.action.includes('icauaeservices.com')) {
            form.action = form.action.replace('https://icauaeservices.com', PRODUCTION_CONFIG.domain);
        }
    });
    
    console.log('🌐 Production URLs updated for:', PRODUCTION_CONFIG.domain);
});
