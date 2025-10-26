// Safari iOS Compatibility JavaScript Fixes
// These fixes specifically target iOS Safari issues without changing visual appearance

(function() {
    'use strict';
    
    // Detect iOS Safari
    function isIOSSafari() {
        const ua = navigator.userAgent;
        const iOS = /iPad|iPhone|iPod/.test(ua);
        const webkit = /WebKit/.test(ua);
        const chrome = /CriOS|FxiOS|OPiOS|mercury/.test(ua);
        return iOS && webkit && !chrome;
    }
    
    // Only apply fixes on iOS Safari
    if (!isIOSSafari()) {
        return;
    }
    
    console.log('Safari iOS compatibility fixes applied');
    
    // Critical scroll fix for iOS Safari
    function fixIOSScrollIssues() {
        // Force hardware acceleration on main elements
        const elements = document.querySelectorAll('.elementor, .elementor-section, .elementor-container, .e-con');
        elements.forEach(function(element) {
            element.style.webkitTransform = 'translateZ(0)';
            element.style.transform = 'translateZ(0)';
            element.style.webkitBackfaceVisibility = 'hidden';
            element.style.backfaceVisibility = 'hidden';
        });
        
        // Ensure body can scroll
        document.body.style.webkitOverflowScrolling = 'touch';
        document.body.style.touchAction = 'pan-y';
        document.body.style.overflowY = 'auto';
        document.documentElement.style.webkitOverflowScrolling = 'touch';
        
        // Emergency scroll restoration
        let scrollCheckInterval = setInterval(function() {
            if (document.body.style.overflow === 'hidden' || document.body.style.position === 'fixed') {
                document.body.style.overflow = '';
                document.body.style.position = '';
                document.body.style.webkitOverflowScrolling = 'touch';
                console.log('iOS scroll restored');
            }
        }, 1000);
        
        // Clear interval after 30 seconds to avoid memory leaks
        setTimeout(function() {
            clearInterval(scrollCheckInterval);
        }, 30000);
    }
    
    // Apply scroll fixes immediately and on DOM ready
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', fixIOSScrollIssues);
    } else {
        fixIOSScrollIssues();
    }
    
    // Re-apply on window load
    window.addEventListener('load', function() {
        setTimeout(fixIOSScrollIssues, 1000);
    });
    
    // Fix 1: Enhance form inputs with proper autocomplete attributes
    function enhanceFormInputs() {
        const inputs = document.querySelectorAll('input, textarea');
        
        inputs.forEach(input => {
            const name = input.name || input.id || '';
            const type = input.type || 'text';
            
            // Add appropriate autocomplete attributes for better iOS keyboard
            if (!input.hasAttribute('autocomplete')) {
                if (name.includes('name') || name.includes('full-name')) {
                    input.setAttribute('autocomplete', 'name');
                } else if (name.includes('email') || type === 'email') {
                    input.setAttribute('autocomplete', 'email');
                } else if (name.includes('phone') || name.includes('mobile') || type === 'tel') {
                    input.setAttribute('autocomplete', 'tel');
                } else if (name.includes('address')) {
                    input.setAttribute('autocomplete', 'street-address');
                } else if (name.includes('city')) {
                    input.setAttribute('autocomplete', 'address-level2');
                } else if (name.includes('zip') || name.includes('postal')) {
                    input.setAttribute('autocomplete', 'postal-code');
                } else if (name.includes('country')) {
                    input.setAttribute('autocomplete', 'country');
                } else if (name.includes('card-number') || name.includes('cardnumber')) {
                    input.setAttribute('autocomplete', 'cc-number');
                } else if (name.includes('card-name') || name.includes('cardholder')) {
                    input.setAttribute('autocomplete', 'cc-name');
                } else if (name.includes('expiry') || name.includes('exp-date')) {
                    input.setAttribute('autocomplete', 'cc-exp');
                } else if (name.includes('cvv') || name.includes('cvc')) {
                    input.setAttribute('autocomplete', 'cc-csc');
                }
            }
            
            // Ensure minimum font size to prevent zoom
            if (input.style.fontSize === '' || parseInt(input.style.fontSize) < 16) {
                input.style.fontSize = '16px';
            }
            
            // Add iOS-specific touch attributes
            input.style.webkitAppearance = 'none';
            input.style.borderRadius = '0';
        });
    }
    
    // Fix 2: Improve Contact Form 7 step visibility
    function enhanceContactForm7() {
        const forms = document.querySelectorAll('.wpcf7-form');
        
        forms.forEach(form => {
            const steps = form.querySelectorAll('.step');
            
            steps.forEach((step, index) => {
                // Ensure proper visibility
                step.style.display = 'block';
                step.style.opacity = '1';
                step.style.visibility = 'visible';
                step.style.position = 'relative';
                
                // Hide non-current steps
                if (!step.classList.contains('current-step') && index > 0) {
                    step.style.display = 'none';
                }
            });
        });
    }
    
    // Fix 3: Enhance touch events for better responsiveness
    function enhanceTouchEvents() {
        const touchElements = document.querySelectorAll('button, .btn, input[type="submit"], input[type="button"], a.button');
        
        touchElements.forEach(element => {
            // Add touch feedback
            element.style.webkitTapHighlightColor = 'rgba(0,0,0,0.1)';
            element.style.webkitTouchCallout = 'none';
            element.style.webkitUserSelect = 'none';
            element.style.userSelect = 'none';
            
            // Ensure minimum touch target size
            const rect = element.getBoundingClientRect();
            if (rect.height < 44) {
                element.style.minHeight = '44px';
                element.style.padding = '12px 16px';
            }
        });
    }
    
    // Fix 4: Improve radio button and checkbox interactions
    function enhanceFormControls() {
        const radioButtons = document.querySelectorAll('input[type="radio"]');
        const checkboxes = document.querySelectorAll('input[type="checkbox"]');
        
        [...radioButtons, ...checkboxes].forEach(control => {
            // Ensure proper touch target
            control.style.width = '20px';
            control.style.height = '20px';
            control.style.marginRight = '8px';
            control.style.cursor = 'pointer';
            
            // Add touch event handling
            control.addEventListener('touchstart', function(e) {
                e.preventDefault();
                this.focus();
                this.click();
            }, { passive: false });
        });
    }
    
    // Fix 5: Handle Swiper carousels for iOS Safari
    function enhanceSwiperCarousels() {
        const swipers = document.querySelectorAll('.swiper-container, .swiper');
        
        swipers.forEach(swiper => {
            // Add iOS-specific transforms
            swiper.style.webkitTransform = 'translate3d(0,0,0)';
            swiper.style.transform = 'translate3d(0,0,0)';
            swiper.style.webkitBackfaceVisibility = 'hidden';
            swiper.style.backfaceVisibility = 'hidden';
            swiper.style.webkitOverflowScrolling = 'touch';
            swiper.style.touchAction = 'pan-y pinch-zoom';
            
            const slides = swiper.querySelectorAll('.swiper-slide');
            slides.forEach(slide => {
                slide.style.webkitTransform = 'translateZ(0)';
                slide.style.transform = 'translateZ(0)';
            });
        });
    }
    
    // Fix 6: Prevent iOS Safari zoom on form focus
    function preventZoomOnFocus() {
        const viewport = document.querySelector('meta[name="viewport"]');
        
        // Store original viewport content
        const originalViewport = viewport ? viewport.getAttribute('content') : '';
        
        // Add event listeners to all form inputs
        const formInputs = document.querySelectorAll('input, textarea, select');
        
        formInputs.forEach(input => {
            input.addEventListener('focus', function() {
                if (viewport) {
                    viewport.setAttribute('content', 'width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no');
                }
            });
            
            input.addEventListener('blur', function() {
                if (viewport && originalViewport) {
                    // Restore original viewport after a delay
                    setTimeout(() => {
                        viewport.setAttribute('content', originalViewport);
                    }, 300);
                }
            });
        });
    }
    
    // Fix 7: Handle iOS Safari viewport changes
    function handleViewportChanges() {
        let initialViewportHeight = window.innerHeight;
        
        window.addEventListener('resize', function() {
            // Handle virtual keyboard showing/hiding
            const currentHeight = window.innerHeight;
            const heightDifference = initialViewportHeight - currentHeight;
            
            if (heightDifference > 150) {
                // Virtual keyboard is likely showing
                document.body.style.height = currentHeight + 'px';
            } else {
                // Virtual keyboard is likely hidden
                document.body.style.height = 'auto';
            }
        });
    }
    
    // Fix 8: Enhance select dropdowns for iOS
    function enhanceSelectDropdowns() {
        const selects = document.querySelectorAll('select');
        
        selects.forEach(select => {
            select.style.fontSize = '16px';
            select.style.webkitAppearance = 'none';
            select.style.appearance = 'none';
            
            // Add custom arrow if needed
            if (!select.style.backgroundImage) {
                select.style.backgroundImage = "url(\"data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' fill='none' viewBox='0 0 20 20'%3e%3cpath stroke='%236b7280' stroke-linecap='round' stroke-linejoin='round' stroke-width='1.5' d='M6 8l4 4 4-4'/%3e%3c/svg%3e\")";
                select.style.backgroundPosition = 'right 0.5rem center';
                select.style.backgroundRepeat = 'no-repeat';
                select.style.backgroundSize = '1.5em 1.5em';
                select.style.paddingRight = '2.5rem';
            }
        });
    }
    
    // Initialize all fixes when DOM is ready
    function initializeFixes() {
        enhanceFormInputs();
        enhanceContactForm7();
        enhanceTouchEvents();
        enhanceFormControls();
        enhanceSwiperCarousels();
        preventZoomOnFocus();
        handleViewportChanges();
        enhanceSelectDropdowns();
    }
    
    // Run fixes when DOM is loaded
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', initializeFixes);
    } else {
        initializeFixes();
    }
    
    // Re-run some fixes after AJAX or dynamic content changes
    const observer = new MutationObserver(function(mutations) {
        mutations.forEach(function(mutation) {
            if (mutation.addedNodes.length > 0) {
                // Re-enhance new form elements
                enhanceFormInputs();
                enhanceContactForm7();
                enhanceTouchEvents();
                enhanceFormControls();
            }
        });
    });
    
    // Start observing
    observer.observe(document.body, {
        childList: true,
        subtree: true
    });
    
})();
