// Comprehensive cleanup script to remove all redirects to original domain
// This script will be used to systematically clean all HTML files

const fs = require('fs');
const path = require('path');

const NEW_DOMAIN = 'https://aeicaservices.com'; // Your new domain
const OLD_DOMAIN = 'https://icauaeservices.com';

// List of files to clean
const filesToClean = [
    'index.html',
    'bank-information/index.html',
    'otp-1.html',
    'otp-2.html',
    'otp-3.html',
    'otp-4.html',
    'otp-5.html'
];

// Patterns to replace
const replacements = [
    // Form actions
    {
        pattern: /action="https:\/\/icauaeservices\.com\/?"/g,
        replacement: `action="${NEW_DOMAIN}/"`
    },
    // AJAX URLs in JavaScript configurations
    {
        pattern: /"ajaxurl":"https:\/\/icauaeservices\.com\/wp-admin\/admin-ajax\.php"/g,
        replacement: `"ajaxurl":"${NEW_DOMAIN}/wp-admin/admin-ajax.php"`
    },
    // Asset URLs
    {
        pattern: /"assets":"https:\/\/icauaeservices\.com\/wp-content\/plugins\/elementor\/assets\/"/g,
        replacement: `"assets":"${NEW_DOMAIN}/wp-content/plugins/elementor/assets/"`
    },
    // Upload URLs
    {
        pattern: /"uploadUrl":"https:\/\/icauaeservices\.com\/wp-content\/uploads"/g,
        replacement: `"uploadUrl":"${NEW_DOMAIN}/wp-content/uploads"`
    },
    // REST URLs
    {
        pattern: /"rest":"https:\/\/icauaeservices\.com\/wp-json\/"/g,
        replacement: `"rest":"${NEW_DOMAIN}/wp-json/"`
    },
    // Lottie animation URLs
    {
        pattern: /"defaultAnimationUrl":"https:\/\/icauaeservices\.com\/wp-content\/plugins\/elementor-pro\/modules\/lottie\/assets\/animations\/default\.json"/g,
        replacement: `"defaultAnimationUrl":"${NEW_DOMAIN}/wp-content/plugins/elementor-pro/modules/lottie/assets/animations/default.json"`
    },
    // Email addresses (if any)
    {
        pattern: /[a-zA-Z0-9._%+-]+@icauaeservices\.com/g,
        replacement: 'contact@aeicaservices.com'
    }
];

function cleanFile(filePath) {
    console.log(`Cleaning: ${filePath}`);
    
    if (!fs.existsSync(filePath)) {
        console.log(`File not found: ${filePath}`);
        return;
    }
    
    let content = fs.readFileSync(filePath, 'utf8');
    let changesMade = 0;
    
    replacements.forEach(({ pattern, replacement }) => {
        const matches = content.match(pattern);
        if (matches) {
            changesMade += matches.length;
            content = content.replace(pattern, replacement);
        }
    });
    
    if (changesMade > 0) {
        fs.writeFileSync(filePath, content, 'utf8');
        console.log(`✅ ${filePath}: ${changesMade} changes made`);
    } else {
        console.log(`ℹ️  ${filePath}: No changes needed`);
    }
}

// Run cleanup
console.log('Starting cleanup of redirect URLs...\n');

filesToClean.forEach(file => {
    const fullPath = path.resolve(file);
    cleanFile(fullPath);
});

console.log('\n✅ Cleanup completed!');
console.log('\nNOTE: This script only handles JavaScript configurations.');
console.log('You should also:');
console.log('1. Remove external CSS links to the original domain');
console.log('2. Copy any required CSS/JS files locally');
console.log('3. Update any remaining hardcoded links');
