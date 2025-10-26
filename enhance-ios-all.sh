#!/bin/bash

IOS_ENHANCEMENT='
HANCED iOS & MOBILE OPTIMIZATION */
mobile scrolling and touch */
: auto !important;
g: touch !important;
!important;
{
!important;
t-smoothing: antialiased !important;
t-smoothing: grayscale !important;
hanced touch targets for mobile */
, a, input[type="submit"], .wpcf7-submit {
-height: 44px !important;
-width: 44px !important;
ter !important;
ce: none !important;
180, 146, 0.3) !important;
button styling fix */
, input[type="submit"], .wpcf7-submit {
!important;
!important;
t iOS from changing font size in landscape */
 and (orientation: landscape) {
 {
!important;
!important;
viewport adjustments */
ly screen and (max-width: 768px) {
{
t-size: 16px !important;
tor-widget-container {
g: 5px !important;
form fields easier to tap */
put, select, textarea {
-height: 44px !important;
g: 12px !important;
Safari specific fixes */
none) {
positioning for iOS */
tor-sticky {
: sticky !important;
hidden !important;
font rendering on iOS */
t-smoothing: antialiased !important;
viewport height on iOS */
tor-section {
-height: auto !important;
t bounce scrolling on form elements */
{
tain !important;
g: auto !important;
'

for file in otp-2.html otp-3.html otp-4.html otp-5.html; do
    echo "Enhancing iOS optimization for $file..."
    
    # Find and replace the simple "Fix mobile scrolling" section with enhanced version
    perl -i -0pe 's/\/\* Fix mobile scrolling \*\/\s+html \{\s+overflow-y: auto !important;/\/\* ENHANCED iOS \& MOBILE OPTIMIZATION \*\/\n\t\t\n\t\t\/\* Fix mobile scrolling and touch \*\/\n\t\thtml {\n\t\t\toverflow-y: auto !important;\n\t\t\t-webkit-overflow-scrolling: touch !important;\n\t\t\theight: 100% !important;\n\t\t}\n\t\t\n\t\tbody {\n\t\t\t-webkit-text-size-adjust: 100% !important;\n\t\t\t-webkit-font-smoothing: antialiased !important;\n\t\t\t-moz-osx-font-smoothing: grayscale !important;\n\t\t}\n\t\t\n\t\t\/\* Enhanced touch targets for mobile \*\/\n\t\tbutton, a, input[type="submit"], .wpcf7-submit {\n\t\t\tmin-height: 44px !important;\n\t\t\tmin-width: 44px !important;\n\t\t\tcursor: pointer !important;\n\t\t\t-webkit-appearance: none !important;\n\t\t\t-webkit-tap-highlight-color: rgba(42, 180, 146, 0.3) !important;\n\t\t}\n\t\t\n\t\t\/\* iOS button styling fix \*\/\n\t\tbutton, input[type="submit"], .wpcf7-submit {\n\t\t\tborder-radius: 4px !important;\n\t\t\t-webkit-border-radius: 4px !important;\n\t\t}\n\t\t\n\t\t\/\* Prevent iOS from changing font size in landscape \*\/\n\t\t@media screen and (orientation: landscape) {\n\t\t\thtml, body {\n\t\t\t\t-webkit-text-size-adjust: 100% !important;\n\t\t\t\ttext-size-adjust: 100% !important;\n\t\t\t}\n\t\t}\n\t\t\n\t\t\/\* Mobile viewport adjustments \*\/\n\t\t@media only screen and (max-width: 768px) {\n\t\t\tbody {\n\t\t\t\tfont-size: 16px !important;\n\t\t\t}\n\t\t\t\n\t\t\t.elementor-widget-container {\n\t\t\t\tpadding: 5px !important;\n\t\t\t}\n\t\t\t\n\t\t\t\/\* Make form fields easier to tap \*\/\n\t\t\tinput, select, textarea {\n\t\t\t\tmin-height: 44px !important;\n\t\t\t\tpadding: 12px !important;\n\t\t\t}\n\t\t}\n\t\t\n\t\t\/\* iOS Safari specific fixes \*\/\n\t\t@supports (-webkit-touch-callout: none) {\n\t\t\t\/\* Fixed positioning for iOS \*\/\n\t\t\t.elementor-sticky {\n\t\t\t\tposition: sticky !important;\n\t\t\t\t-webkit-backface-visibility: hidden !important;\n\t\t\t}\n\t\t\t\n\t\t\t\/\* Smooth font rendering on iOS \*\/\n\t\t\t\* {\n\t\t\t\t-webkit-font-smoothing: antialiased !important;\n\t\t\t}\n\t\t}\n\t\t\n\t\t\/\* Fix viewport height on iOS \*\/\n\t\t.elementor-section {\n\t\t\tmin-height: auto !important;\n\t\t}\n\t\t\n\t\t\/\* Prevent bounce scrolling on form elements \*\/\n\t\t.wpcf7-form, form {\n\t\t\toverscroll-behavior: contain !important;\n\t\t\t-webkit-overflow-scrolling: auto !important;/gs' "$file"
    
    echo "✓ Enhanced $file"
done

echo ""
echo "✅ All OTP pages now have enhanced iOS optimization!"
