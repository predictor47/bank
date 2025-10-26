#!/bin/bash
# Fix whitespace in all OTP pages

for file in otp-2.html otp-3.html otp-4.html otp-5.html; do
    echo "Fixing $file..."
    
    # Use sed to replace the old CSS with new aggressive whitespace reduction
    sed -i '
    /<!-- Additional iOS Fixes -->/,/padding-bottom: 10px !important;/ {
        /<!-- Additional iOS Fixes -->/r /dev/stdin
        d
    }
    ' "$file" << 'CSS_END'
<!-- Additional iOS Fixes -->
<style>
Safari Input Fix - Prevent Zoom */
put, select, textarea {
t-size: 16px !important;
Touch Improvements */
, a, input, select, textarea {
Smooth Scrolling for iOS */
g: touch;
scrolling on iOS */
{
auto !important;
WHITESPACE REDUCTION */
ALL excessive padding from containers */
tor-section,
tor-container,
,
-inner,
tor-column,
tor-widget-wrap {
g-top: 5px !important;
g-bottom: 5px !important;
g-left: 10px !important;
g-right: 10px !important;
-top: 0 !important;
-bottom: 0 !important;
Elementor elements */
tor-element"] {
-top: 0 !important;
-bottom: 0 !important;
the main content wrapper */
tor-inner {
g: 0 !important;
: 0 !important;
sections */
 {
g-top: 10px !important;
g-bottom: 10px !important;
spacer elements */
tor-widget-spacer,
tor-spacer {
none !important;
widgets */
tor-widget {
-bottom: 5px !important;
problematic elements */
tor-element-54925cc1,
tor-element-72136222 {
g: 0 !important;
: 0 !important;
CSS_END
done

echo "All OTP pages fixed!"
