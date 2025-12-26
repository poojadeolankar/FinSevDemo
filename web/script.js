/**
 * FinSevDemo - Interactive Frontend Script
 * Features: Product details modal, CTA handling, Navigation toggle, Accessibility
 */

// ============================================
// PRODUCT DATA
// ============================================

const products = {
    equity: {
        name: 'Diversified Equity Fund',
        category: 'MUTUAL FUND',
        description: 'Invest in a diversified portfolio of blue-chip companies. Historically, equity funds have delivered 12-15% annual returns over long periods (10+ years). Low expense ratio ensures you keep more of your returns.',
        returns: '12-15%',
        risk: 'Medium',
        minInvestment: '₹500',
        rating: '4.8/5',
        investors: '2,400+',
        details: {
            overview: 'Perfect for long-term wealth building with moderate risk tolerance.',
            features: [
                'Diversified portfolio of 50+ blue-chip companies',
                'Professional fund management',
                'Low expense ratio of 0.5%',
                'Quarterly performance reports',
                'Easy withdrawal anytime'
            ],
            risks: [
                'Market volatility affects returns',
                'Past returns do not guarantee future performance',
                'Subject to market corrections',
                'Requires long-term commitment (5+ years)'
            ],
            suitableFor: [
                'Young professionals building wealth',
                'Long-term investors',
                'Those with moderate risk tolerance',
                'Goal-based investing'
            ]
        }
    },
    fd: {
        name: '1-Year Fixed Deposit',
        category: 'FIXED DEPOSIT',
        description: 'Safe capital preservation with guaranteed returns. Perfect for building your emergency fund with zero market risk. Backed by deposit insurance up to ₹5 lakhs.',
        returns: '6.2%',
        risk: 'Low',
        minInvestment: '₹1,000',
        rating: '4.9/5',
        investors: '3,200+',
        isBest: true,
        details: {
            overview: 'Guaranteed returns with 100% capital protection. Best for risk-averse investors.',
            features: [
                'Guaranteed returns of 6.2% per annum',
                '100% capital protection',
                'DICGC insurance coverage up to ₹5 lakhs',
                'Flexible tenure (1-5 years)',
                'Monthly or annual interest payout',
                'No market risk whatsoever'
            ],
            risks: [
                'Returns are fixed (no upside potential)',
                'Inflation may reduce real returns',
                'Early withdrawal may attract penalty',
                'Interest rates may decrease in future'
            ],
            suitableFor: [
                'Conservative investors',
                'Emergency fund building',
                'Retirees seeking regular income',
                'Risk-averse individuals',
                'Short-term goal funding'
            ]
        }
    },
    bonds: {
        name: 'Government Bonds',
        category: 'BONDS',
        description: 'Invest in secure government-backed bonds. Offer regular interest income with capital protection guaranteed by the government. Ideal for steady income seekers.',
        returns: '5.8%',
        risk: 'Very Low',
        minInvestment: '₹500',
        rating: '4.6/5',
        investors: '1,800+',
        details: {
            overview: 'Government-backed securities providing steady income with minimal risk.',
            features: [
                'Government guarantee on capital',
                'Regular interest payments (semi-annual)',
                'Tax benefits under Section 80C',
                'Zero default risk',
                'Tradeable in secondary market',
                'Tenure: 5-40 years options'
            ],
            risks: [
                'Interest rate risk if sold before maturity',
                'Lower returns compared to equities',
                'Inflation may erode purchasing power',
                'Market liquidity constraints'
            ],
            suitableFor: [
                'Conservative investors',
                'Senior citizens',
                'Tax planning',
                'Long-term fixed income',
                'Portfolio diversification'
            ]
        }
    },
    liquid: {
        name: 'High-Yield Liquid Fund',
        category: 'LIQUID FUNDS',
        description: 'Invest today, access anytime. Earn higher returns than savings accounts while maintaining complete liquidity and flexibility. Perfect for emergency reserves.',
        returns: '5.0-5.5%',
        risk: 'Low',
        minInvestment: '₹500',
        rating: '4.7/5',
        investors: '1,500+',
        details: {
            overview: 'Perfect balance between returns and liquidity. Access your money instantly.',
            features: [
                'Higher returns than savings account (5-5.5%)',
                'Withdraw anytime without penalty',
                'Instant settlement (T+1)',
                'No lock-in period',
                'Daily compounding of interest',
                'Perfect for emergency reserves'
            ],
            risks: [
                'Slightly lower returns than fixed deposits',
                'Subject to market conditions',
                'Interest rates can fluctuate',
                'Requires minimum balance of ₹500'
            ],
            suitableFor: [
                'Emergency fund building',
                'Short-term savings goals',
                'Bridging investment',
                'Part-time idle money',
                'Risk-averse but liquidity-seeking'
            ]
        }
    }
};

// ============================================
// DOM ELEMENTS
// ============================================

const navbarToggle = document.getElementById('navbar-toggle');
const navbarMenu = document.getElementById('navbar-menu');
const productButtons = document.querySelectorAll('[data-product]');
const productModal = document.getElementById('product-modal');
const modalClose = document.getElementById('modal-close');
const modalProductDetails = document.getElementById('modal-product-details');
const modalInvest = document.getElementById('modal-invest');
const modalCompare = document.getElementById('modal-compare');
const navLinks = document.querySelectorAll('.nav-link');

// ============================================
// INITIALIZATION
// ============================================

document.addEventListener('DOMContentLoaded', function() {
    initializeNavigation();
    initializeProductCards();
    initializeModal();
    initializeAccessibility();
    addAnimations();
});

// ============================================
// NAVIGATION FUNCTIONALITY
// ============================================

function initializeNavigation() {
    // Mobile menu toggle
    if (navbarToggle) {
        navbarToggle.addEventListener('click', toggleMobileMenu);
    }

    // Close menu when link is clicked
    navLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            // Don't close for login link
            if (!this.classList.contains('nav-login')) {
                closeMobileMenu();
            }
        });
    });

    // Close menu when clicking outside
    document.addEventListener('click', function(e) {
        if (!e.target.closest('.navbar-container')) {
            closeMobileMenu();
        }
    });
}

function toggleMobileMenu() {
    const isActive = navbarMenu.classList.toggle('active');
    navbarToggle.setAttribute('aria-expanded', isActive);
}

function closeMobileMenu() {
    navbarMenu.classList.remove('active');
    navbarToggle.setAttribute('aria-expanded', 'false');
}

// ============================================
// PRODUCT CARDS & MODAL
// ============================================

function initializeProductCards() {
    productButtons.forEach(button => {
        button.addEventListener('click', function(e) {
            e.preventDefault();
            const productId = this.getAttribute('data-product');
            openProductModal(productId);
        });
    });
}

function openProductModal(productId) {
    const product = products[productId];
    
    if (!product) {
        console.error('Product not found:', productId);
        return;
    }

    // Build modal content
    const detailsHTML = `
        <div class="product-modal-content">
            <h3>${product.name}</h3>
            <p class="product-category-modal">${product.category}</p>
            
            <div class="modal-section">
                <h4>Overview</h4>
                <p>${product.details.overview}</p>
            </div>

            <div class="modal-section">
                <h4>Key Metrics</h4>
                <div class="modal-metrics">
                    <div class="modal-metric">
                        <span class="label">Expected Returns</span>
                        <span class="value">${product.returns}</span>
                    </div>
                    <div class="modal-metric">
                        <span class="label">Risk Level</span>
                        <span class="value">${product.risk}</span>
                    </div>
                    <div class="modal-metric">
                        <span class="label">Min Investment</span>
                        <span class="value">${product.minInvestment}</span>
                    </div>
                    <div class="modal-metric">
                        <span class="label">Rating</span>
                        <span class="value">⭐ ${product.rating}</span>
                    </div>
                </div>
            </div>

            <div class="modal-section">
                <h4>Key Features</h4>
                <ul class="modal-list">
                    ${product.details.features.map(feature => `<li>${feature}</li>`).join('')}
                </ul>
            </div>

            <div class="modal-section">
                <h4>Risk Considerations</h4>
                <ul class="modal-list risk-list">
                    ${product.details.risks.map(risk => `<li>${risk}</li>`).join('')}
                </ul>
            </div>

            <div class="modal-section">
                <h4>Suitable For</h4>
                <ul class="modal-list">
                    ${product.details.suitableFor.map(target => `<li>${target}</li>`).join('')}
                </ul>
            </div>
        </div>
    `;

    modalProductDetails.innerHTML = detailsHTML;
    
    // Store current product for actions
    modalInvest.dataset.productId = productId;
    modalCompare.dataset.productId = productId;
    
    // Update modal title
    document.getElementById('modal-title').textContent = product.name;
    
    // Show modal
    productModal.showModal();
    document.body.style.overflow = 'hidden';
}

function initializeModal() {
    // Close button
    if (modalClose) {
        modalClose.addEventListener('click', closeProductModal);
    }

    // Close when clicking outside modal content
    productModal.addEventListener('click', function(e) {
        if (e.target === productModal) {
            closeProductModal();
        }
    });

    // Invest button
    if (modalInvest) {
        modalInvest.addEventListener('click', function() {
            const productId = this.dataset.productId;
            handleInvestCTA(productId);
        });
    }

    // Compare button
    if (modalCompare) {
        modalCompare.addEventListener('click', function() {
            const productId = this.dataset.productId;
            handleCompareCTA(productId);
        });
    }

    // Close on Escape key
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && productModal.open) {
            closeProductModal();
        }
    });
}

function closeProductModal() {
    productModal.close();
    document.body.style.overflow = 'auto';
}

// ============================================
// CTA HANDLERS
// ============================================

function handleInvestCTA(productId) {
    const product = products[productId];
    const message = `Opening investment form for ${product.name}...`;
    
    // Log for tracking
    console.log('User initiated investment for:', product.name);
    
    // Show confirmation feedback
    showNotification(`Redirecting to ${product.name} investment form...`, 'success');
    
    // Simulate redirect after delay
    setTimeout(() => {
        closeProductModal();
        scrollToSection('#products');
    }, 1500);
}

function handleCompareCTA(productId) {
    const product = products[productId];
    console.log('User initiated comparison for:', product.name);
    
    showNotification(`Loading comparison tools for ${product.name}...`, 'info');
    
    setTimeout(() => {
        closeProductModal();
        scrollToSection('#rates');
    }, 1500);
}

// Hero CTA buttons
document.getElementById('cta-start')?.addEventListener('click', function() {
    showNotification('Redirecting to account creation...', 'success');
    setTimeout(() => scrollToSection('#how-it-works'), 800);
});

document.getElementById('cta-explore')?.addEventListener('click', function() {
    showNotification('Loading products...', 'info');
    setTimeout(() => scrollToSection('#products'), 800);
});

// ============================================
// UTILITY FUNCTIONS
// ============================================

function scrollToSection(sectionId) {
    const section = document.querySelector(sectionId);
    if (section) {
        section.scrollIntoView({ behavior: 'smooth', block: 'start' });
        // Set focus for accessibility
        section.focus();
    }
}

function showNotification(message, type = 'info') {
    // Create notification element
    const notification = document.createElement('div');
    notification.className = `notification notification-${type}`;
    notification.setAttribute('role', 'status');
    notification.setAttribute('aria-live', 'polite');
    notification.textContent = message;
    
    // Add to page
    document.body.appendChild(notification);
    
    // Trigger animation
    setTimeout(() => notification.classList.add('show'), 10);
    
    // Remove after delay
    setTimeout(() => {
        notification.classList.remove('show');
        setTimeout(() => notification.remove(), 300);
    }, 3000);
}

// ============================================
// ACCESSIBILITY ENHANCEMENTS
// ============================================

function initializeAccessibility() {
    // Add keyboard navigation for product cards
    productButtons.forEach(button => {
        button.addEventListener('keydown', function(e) {
            if (e.key === 'Enter' || e.key === ' ') {
                e.preventDefault();
                this.click();
            }
        });
    });

    // Update aria-live regions dynamically
    ensureAriaLive();
    
    // Ensure proper heading hierarchy
    validateHeadingHierarchy();
}

function ensureAriaLive() {
    // Create a live region for announcements
    const liveRegion = document.createElement('div');
    liveRegion.id = 'announcements';
    liveRegion.setAttribute('aria-live', 'polite');
    liveRegion.setAttribute('aria-atomic', 'true');
    liveRegion.className = 'sr-only';
    document.body.appendChild(liveRegion);
}

function validateHeadingHierarchy() {
    const headings = document.querySelectorAll('h1, h2, h3, h4, h5, h6');
    let lastLevel = 0;
    
    headings.forEach(heading => {
        const level = parseInt(heading.tagName[1]);
        if (level > lastLevel + 1) {
            console.warn('Heading hierarchy warning:', heading.textContent, `Expected h${lastLevel + 1}, got h${level}`);
        }
        lastLevel = level;
    });
}

// ============================================
// ANIMATIONS & VISUAL EFFECTS
// ============================================

function addAnimations() {
    // Intersection Observer for lazy animations
    const observerOptions = {
        threshold: 0.1,
        rootMargin: '0px 0px -100px 0px'
    };

    const observer = new IntersectionObserver(function(entries) {
        entries.forEach(entry => {
            if (entry.isIntersecting) {
                entry.target.classList.add('animate-in');
                observer.unobserve(entry.target);
            }
        });
    }, observerOptions);

    // Observe sections for animation
    document.querySelectorAll('section').forEach(section => {
        observer.observe(section);
    });

    // Observe product cards
    document.querySelectorAll('.product-card').forEach(card => {
        observer.observe(card);
    });
}

// ============================================
// FORM HANDLING
// ============================================

// Handle potential form submissions (if added to page)
document.addEventListener('submit', function(e) {
    if (e.target.closest('form')) {
        const form = e.target;
        
        // Validate form before submission
        if (validateForm(form)) {
            console.log('Form data:', new FormData(form));
            // In a real app, this would send to a server
            showNotification('Form submitted successfully!', 'success');
            // form.submit(); // Uncomment for actual submission
            e.preventDefault();
        }
    }
});

function validateForm(form) {
    const inputs = form.querySelectorAll('[required]');
    let isValid = true;

    inputs.forEach(input => {
        if (!input.value.trim()) {
            input.setAttribute('aria-invalid', 'true');
            isValid = false;
        } else {
            input.setAttribute('aria-invalid', 'false');
        }
    });

    return isValid;
}

// ============================================
// PERFORMANCE TRACKING
// ============================================

// Track user interactions for analytics
function trackEvent(eventName, eventData) {
    console.log(`Event: ${eventName}`, eventData);
    
    // In production, send to analytics service
    // Example: gtag('event', eventName, eventData);
}

// Track modal opens
function trackModalOpen(productId) {
    trackEvent('product_modal_open', { product_id: productId });
}

// Track CTA clicks
function trackCTAClick(ctaType, productId) {
    trackEvent('cta_click', { 
        cta_type: ctaType,
        product_id: productId 
    });
}

// ============================================
// RESPONSIVE ADJUSTMENTS
// ============================================

// Handle window resize for responsive adjustments
let resizeTimer;
window.addEventListener('resize', function() {
    clearTimeout(resizeTimer);
    resizeTimer = setTimeout(function() {
        // Close mobile menu on resize to larger screen
        if (window.innerWidth > 768) {
            closeMobileMenu();
        }
    }, 250);
});

// ============================================
// POLYFILLS & COMPATIBILITY
// ============================================

// Polyfill for HTML Dialog Element if needed
if (!('showModal' in HTMLElement.prototype)) {
    console.warn('Dialog API not supported. Consider using a polyfill.');
}

// ============================================
// STYLES FOR NOTIFICATIONS (Injected CSS)
// ============================================

const notificationStyles = `
    .notification {
        position: fixed;
        bottom: 20px;
        right: 20px;
        padding: 16px 24px;
        border-radius: 8px;
        font-size: 14px;
        font-weight: 500;
        opacity: 0;
        transform: translateY(20px);
        transition: all 0.3s ease;
        z-index: 1000;
        max-width: 300px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
    }

    .notification.show {
        opacity: 1;
        transform: translateY(0);
    }

    .notification-success {
        background-color: #d1fae5;
        color: #047857;
        border-left: 4px solid #10b981;
    }

    .notification-info {
        background-color: #dbeafe;
        color: #1e40af;
        border-left: 4px solid #3b82f6;
    }

    .notification-error {
        background-color: #fee2e2;
        color: #dc2626;
        border-left: 4px solid #ef4444;
    }

    .notification-warning {
        background-color: #fef3c7;
        color: #b45309;
        border-left: 4px solid #f59e0b;
    }

    .modal-metrics {
        display: grid;
        grid-template-columns: repeat(2, 1fr);
        gap: 16px;
        margin: 16px 0;
    }

    .modal-metric {
        display: flex;
        flex-direction: column;
        padding: 12px;
        background: #f3f4f6;
        border-radius: 8px;
    }

    .modal-metric .label {
        font-size: 12px;
        font-weight: 600;
        color: #6b7280;
        text-transform: uppercase;
        margin-bottom: 4px;
    }

    .modal-metric .value {
        font-size: 18px;
        font-weight: 700;
        color: #1e40af;
    }

    .modal-section {
        margin-bottom: 24px;
    }

    .modal-section h4 {
        font-size: 16px;
        font-weight: 600;
        margin-bottom: 12px;
        color: #1f2937;
    }

    .modal-list {
        list-style: none;
        padding: 0;
    }

    .modal-list li {
        padding: 8px 0;
        padding-left: 24px;
        position: relative;
        color: #6b7280;
        line-height: 1.6;
    }

    .modal-list li:before {
        content: '✓';
        position: absolute;
        left: 0;
        color: #10b981;
        font-weight: bold;
    }

    .risk-list li:before {
        content: '⚠';
        color: #f59e0b;
    }

    .animate-in {
        animation: fadeInUp 0.6s ease-out;
    }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .sr-only {
        position: absolute;
        width: 1px;
        height: 1px;
        padding: 0;
        margin: -1px;
        overflow: hidden;
        clip: rect(0, 0, 0, 0);
        white-space: nowrap;
        border-width: 0;
    }

    @media (max-width: 640px) {
        .notification {
            bottom: 10px;
            right: 10px;
            left: 10px;
            max-width: none;
        }

        .modal-metrics {
            grid-template-columns: 1fr;
        }
    }
`;

// Inject notification styles
const styleSheet = document.createElement('style');
styleSheet.textContent = notificationStyles;
document.head.appendChild(styleSheet);

// ============================================
// EXPORT FOR TESTING (if needed)
// ============================================

if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        products,
        openProductModal,
        handleInvestCTA,
        handleCompareCTA,
        showNotification,
        scrollToSection
    };
}
