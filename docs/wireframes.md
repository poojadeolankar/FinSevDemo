# Wireframes & User Flows
## FinSevDemo Homepage & Product Discovery UX

---

## HOMEPAGE WIREFRAME DESCRIPTION

### Overall Layout Structure
```
┌─────────────────────────────────────────────────────┐
│                    NAVIGATION BAR                     │
│  [Logo] [Home] [Products] [Tools] [About]     [Login]│
└─────────────────────────────────────────────────────┘
├─────────────────────────────────────────────────────┤
│                                                       │
│           SECTION 1: HERO SECTION                     │
│                                                       │
├─────────────────────────────────────────────────────┤
│                                                       │
│      SECTION 2: TRUST BADGES & SOCIAL PROOF         │
│                                                       │
├─────────────────────────────────────────────────────┤
│                                                       │
│      SECTION 3: PRODUCT CARD CAROUSEL               │
│                                                       │
├─────────────────────────────────────────────────────┤
│                                                       │
│      SECTION 4: RATES COMPARISON AREA               │
│                                                       │
├─────────────────────────────────────────────────────┤
│                                                       │
│      SECTION 5: HOW IT WORKS / STEPS                │
│                                                       │
├─────────────────────────────────────────────────────┤
│                                                       │
│      SECTION 6: TESTIMONIALS                         │
│                                                       │
├─────────────────────────────────────────────────────┤
│                                                       │
│      SECTION 7: CTA SECTION                          │
│                                                       │
├─────────────────────────────────────────────────────┤
│                    FOOTER                             │
└─────────────────────────────────────────────────────┘
```

---

## SECTION 1: HERO SECTION

### Layout Description
```
FULL WIDTH HERO BACKGROUND:
├─ Background: Subtle gradient (blue #1e40af to navy #0c2340)
├─ Overlay: Faint geometric patterns (trust/security visual)
└─ Height: 500px on desktop, 350px on mobile

HERO CONTENT GRID (2 columns on desktop, 1 on mobile):

LEFT COLUMN (50% width):
├─ Primary Headline (H1)
│  ├─ Text: "Invest with Confidence, Grow with Clarity"
│  ├─ Font size: 48px on desktop, 32px on mobile
│  ├─ Font weight: Bold (700)
│  ├─ Color: White
│  └─ Line height: 1.2
│
├─ Subheadline (18px, weight 400, line height 1.6)
│  ├─ Text: "Open your investment journey in 15 minutes. Compare products, invest, and grow your wealth—all in one secure place."
│  ├─ Color: Light gray (#f3f4f6)
│  └─ Margin top: 16px
│
├─ Trust Metrics Row (displayed in hero)
│  ├─ "10,000+ Active Investors"
│  ├─ "$500M+ Wealth Managed"
│  ├─ "4.8/5 App Rating"
│  └─ Each metric in small cards (24px font, 300 weight)
│
└─ CTA Buttons (Stacked on mobile, side-by-side on desktop)
   ├─ Primary Button: "Start Investing Now"
   │  ├─ Background: Bright green (#10b981)
   │  ├─ Text color: White
   │  ├─ Padding: 16px 32px
   │  ├─ Border radius: 8px
   │  ├─ Font weight: 600
   │  ├─ Hover effect: Darker green (#059669)
   │  └─ Size: 200px width
   │
   └─ Secondary Button: "Explore Products"
      ├─ Background: Transparent
      ├─ Border: 2px solid white
      ├─ Text color: White
      ├─ Padding: 14px 32px
      ├─ Hover effect: White background, text color changes
      └─ Size: 200px width

RIGHT COLUMN (50% width):
├─ Hero Image/Illustration
│  ├─ Asset: Custom illustration (woman happily checking investment returns)
│  ├─ Style: Modern, minimalist, diverse representation
│  ├─ Size: Responsive to column width
│  ├─ Animation: Subtle fade-in on page load (1.5s)
│  └─ Alt text: "Woman confidently reviewing her investment dashboard"
│
└─ Floating Cards (Overlaid on illustration):
   ├─ Card 1: "Your Portfolio"
   │  ├─ Displays: Sample portfolio value (₹1,45,000)
   │  ├─ Shows: Growth percentage (+12.5% this year)
   │  ├─ Position: Top-right of illustration
   │  └─ Animation: Slight bounce effect
   │
   └─ Card 2: "Projected Returns"
      ├─ Displays: Projected retirement corpus (₹1.5 Cr in 20 years)
      ├─ Shows: Conservative/moderate/aggressive projection
      ├─ Position: Bottom-left of illustration
      └─ Animation: Slide-in from left on page load
```

### Hero Section Desktop Layout
```
┌──────────────────────────────────────────────────────────┐
│                    NAVIGATION BAR                         │
└──────────────────────────────────────────────────────────┘
├──────────────────────────┬──────────────────────────────┤
│                          │                              │
│  Left Column (50%)       │   Right Column (50%)         │
│  - Headline              │   - Illustration             │
│  - Subheading            │   - Floating card 1          │
│  - Metrics (3)           │   - Floating card 2          │
│  - CTA Buttons (2)       │                              │
│                          │                              │
└──────────────────────────┴──────────────────────────────┘
```

### Hero Section Mobile Layout
```
┌──────────────────────────────────────────────────────────┐
│                    NAVIGATION BAR                         │
└──────────────────────────────────────────────────────────┘
├──────────────────────────────────────────────────────────┤
│                                                          │
│  - Headline (center-aligned)                            │
│  - Subheading (center-aligned)                          │
│  - Illustration                                         │
│  - Floating cards (below illustration)                  │
│  - CTA Buttons (stacked vertically)                    │
│                                                          │
└──────────────────────────────────────────────────────────┘
```

---

## SECTION 2: TRUST BADGES & SOCIAL PROOF

### Layout Description
```
FULL-WIDTH BACKGROUND: Light gray (#f9fafb)
HEIGHT: 200px
PADDING: 40px vertical, 20px horizontal

GRID LAYOUT: 4 columns on desktop, 2 columns on tablet, 1 on mobile

BADGE 1: Regulatory Certifications
├─ Icon: Checkmark in shield (SVG, 48px)
├─ Icon color: Green (#10b981)
├─ Heading: "Regulatory Compliance"
├─ Heading size: 16px, weight 600, color #1f2937
├─ Body text: "SEBI Registered, IRDA Approved"
├─ Body size: 14px, weight 400, color #6b7280
└─ Hover effect: Subtle shadow, slight scale (1.05)

BADGE 2: Security & Data Privacy
├─ Icon: Lock (SVG, 48px)
├─ Icon color: Blue (#3b82f6)
├─ Heading: "Bank-Grade Security"
├─ Body text: "AES-256 Encryption, ISO 27001 Certified"
└─ Hover effect: Same as Badge 1

BADGE 3: Investor Verification
├─ Icon: Group of people (SVG, 48px)
├─ Icon color: Purple (#8b5cf6)
├─ Heading: "10,000+ Active Investors"
├─ Body text: "₹500M+ Assets Under Management"
└─ Hover effect: Same as Badge 1

BADGE 4: Customer Support
├─ Icon: Headset (SVG, 48px)
├─ Icon color: Orange (#f59e0b)
├─ Heading: "24/7 Customer Support"
├─ Body text: "Chat, Email, Phone • Average Response <2 hours"
└─ Hover effect: Same as Badge 1

BELOW BADGES: Customer Reviews Mini Section
├─ Headline: "Trusted by Investors Like You"
├─ Headline size: 20px, weight 600
├─ Review cards (scrollable on mobile):
│  ├─ Card 1: "⭐⭐⭐⭐⭐ - Priya S."
│  │  └─ Quote: "Amazing app for beginners like me. Simple to use!"
│  ├─ Card 2: "⭐⭐⭐⭐⭐ - Rajesh P."
│  │  └─ Quote: "Best tax planning tools for business owners."
│  └─ Card 3: "⭐⭐⭐⭐⭐ - Meera M."
│     └─ Quote: "Excellent support. The team is very patient."
│
└─ Link: "See all 2,400+ reviews" (blue text, underline on hover)
```

---

## SECTION 2.5: RATES HIGHLIGHT STRIP

### Layout Description
```
FULL-WIDTH SECTION: White background with subtle gradient (white to #f0f9ff)
PADDING: 40px vertical, 20px horizontal
BORDER TOP: 2px solid #e5e7eb
BORDER BOTTOM: 2px solid #e5e7eb
PURPOSE: Showcase current best rates at a glance (modern fintech pattern - e.g., N26, Wise)

LAYOUT:
├─ Grid: 5 columns on desktop, 3 on tablet, 1 mobile
├─ Gap: 16px between cards
├─ Max width: 1200px (centered)
└─ Sticky on scroll (optional): Yes, on desktop only

EACH RATE HIGHLIGHT CARD (240px width):

Header (40px):
├─ Product name + icon (left side)
│  ├─ Icon: Product-specific (FD icon, MF icon, Bond icon, etc.)
│  ├─ Icon size: 28px, color: varies by product
│  └─ Name: 14px, weight 600, color #1f2937
│
└─ "Updated now" timestamp (right side)
   ├─ Text: "Updated 2 mins ago"
   ├─ Font: 10px, color #6b7280
   └─ Icon: Small refresh icon (8px)

Main Rate Display (80px):
├─ Large prominent rate number
│  ├─ Font: 36px, weight 700, color #10b981
│  ├─ Text: "6.2%"
│  └─ Alignment: Center
│
├─ "p.a." label below rate
│  ├─ Font: 12px, weight 500, color #6b7280
│  └─ Alignment: Center
│
└─ Rate trend indicator (optional)
   ├─ Icon: Up arrow (green) or Down arrow (orange)
   ├─ Size: 16px
   ├─ Text: "+0.3% vs last month"
   └─ Font: 10px, color varies (green/orange)

Comparison Info (40px):
├─ Visual comparison bar
│  ├─ Our rate: #10b981 (green bar)
│  ├─ Market avg: #d1d5db (gray bar)
│  ├─ Height: 6px
│  └─ Width: Full card width, padding 8px
│
└─ Comparison text below bar
   ├─ "Market avg: 5.8%" (gray, 10px)
   ├─ Icon: Green checkmark if we're best
   └─ Badge: "BEST" (green, 8px font) if applicable

Mini Footer (30px):
├─ Min investment (left)
│  ├─ Text: "Min ₹500"
│  ├─ Font: 11px, weight 500, color #4b5563
│  └─ Icon: Wallet icon (12px)
│
├─ Divider: "|" (gray, opacity 0.3)
│
└─ Quick action link (right)
   ├─ Text: "Invest now →"
   ├─ Font: 11px, weight 600, color #3b82f6
   ├─ Underline on hover
   └─ Links to investment form

Card Hover Effects:
├─ Background: Subtle shift to #f8fafc
├─ Rate number: Highlight with background (#e0f2fe)
├─ Shadow: Add soft shadow (md level)
├─ Scale: Slight (1.02)
├─ Transition: 200ms ease
└─ Cursor: pointer

Card Variant - "Best Rate" Badge:
├─ Position: Top-right corner
├─ Style: Green circular badge (32px diameter)
├─ Text: "★ BEST"
├─ Background: #10b981
├─ Color: White
├─ Font: 10px, weight 700
└─ Rotate slightly for visual interest

Mobile Layout:
├─ Horizontal scrollable carousel
├─ 1 card visible at a time (100% - 40px padding)
├─ Swipe indicators (dots) at bottom
├─ Tap to view details
└─ Smooth snap scrolling enabled
```

### Rate Highlight Strip Visual
```
┌────────────────────────────────────────────────────────────────┐
│                       Updated 2 mins ago                        │
│  ┌──────────┬──────────┬──────────┬──────────┬──────────┐      │
│  │   FD     │  Govt    │ Liquid   │ Savings  │  Corp    │      │
│  │  1yr     │  Bond    │  Fund    │ Account  │  Bond    │      │
│  │          │          │          │          │ ★ BEST   │      │
│  │   6.2%   │   5.8%   │   5.2%   │   5.5%   │   7.2%   │      │
│  │   p.a.   │   p.a.   │   p.a.   │   p.a.   │   p.a.   │      │
│  │ ↑ +0.3%  │ Market   │ -0.1% ↓  │ Market   │ +0.4% ↑  │      │
│  │          │   avg    │   avg    │   avg    │          │      │
│  │ Min ₹500 │ Min ₹500 │ Min ₹500 │ Min ₹100 │ Min ₹1K  │      │
│  │Invest → │Invest →  │Invest →  │Invest →  │Invest →  │      │
│  └──────────┴──────────┴──────────┴──────────┴──────────┘      │
└────────────────────────────────────────────────────────────────┘
```

---

## SECTION 3: PRODUCT CARD CAROUSEL

### Layout Description
```
FULL-WIDTH SECTION with margin: 60px vertical
BACKGROUND: White

SECTION HEADER:
├─ Headline: "Popular Investment Products"
├─ Headline size: 32px, weight 700, color #1f2937
├─ Subheading: "Browse our curated selection of investment products"
├─ Subheading size: 16px, weight 400, color #6b7280
└─ Margin below: 40px

CAROUSEL LAYOUT:
├─ Display: 4 cards on desktop, 2 on tablet, 1 on mobile
├─ Card width: 280px (fixed)
├─ Gap between cards: 20px
├─ Horizontal scroll on mobile (swipe enabled)
├─ Navigation dots at bottom (mobile only)
└─ Prev/Next arrows on desktop (hidden on mobile)

EACH PRODUCT CARD (280px × 380px):

Header Section (60px height):
├─ Product icon (40px × 40px)
├─ Product category tag
│  ├─ Background: Light blue (#dbeafe)
│  ├─ Text: "MUTUAL FUND" or "FIXED DEPOSIT" or "BONDS"
│  ├─ Font: 11px, weight 600, color #0369a1
│  └─ Border radius: 12px
└─ Product name (18px, weight 600, color #1f2937)

Body Section (200px height):
├─ Description (14px, weight 400, color #6b7280)
│  └─ Text: "Invest in diversified portfolio. Low risk, steady returns."
├─
├─ Key Metrics (3 metrics displayed):
│  ├─ Metric 1: "5.5% - 6.5% Returns"
│  │  ├─ Label: "Expected Returns"
│  │  ├─ Label size: 12px, weight 500, color #6b7280
│  │  ├─ Value size: 16px, weight 700, color #10b981
│  │  └─ Icon: Upward arrow
│  │
│  ├─ Metric 2: "Low Risk"
│  │  ├─ Display as risk meter (visual bar)
│  │  ├─ Bar color: Green (for low risk)
│  │  ├─ Risk levels: Low/Medium/High
│  │  └─ Label size: 12px
│  │
│  └─ Metric 3: "Min Investment: ₹500"
│     ├─ Label: "Minimum"
│     └─ Value: ₹500 (14px, weight 600, color #1f2937)
│

Footer Section (120px height):
├─ "Popular Score" badge
│  ├─ Shows: "⭐⭐⭐⭐⭐ (4.8/5 from 2,400+ investors)"
│  ├─ Font: 12px, weight 500
│  └─ Margin bottom: 12px
│
├─ Primary CTA Button: "View Details"
│  ├─ Background: Light green (#d1fae5)
│  ├─ Text color: Green (#047857)
│  ├─ Width: 100%
│  ├─ Height: 40px
│  ├─ Border radius: 6px
│  ├─ Font: 14px, weight 600
│  ├─ Cursor: pointer
│  └─ Hover: Darker green background
│
└─ Secondary action: "Compare"
   ├─ Text only link (14px, weight 500, color #3b82f6)
   ├─ Underline on hover
   └─ Aligns to right side

Card Hover Effects:
├─ Shadow: Increase to md
├─ Transform: Slight scale (1.02)
├─ Transition: 300ms ease
└─ Information badge shows: "Click to explore"

Card Variant - Featured Card (every 3rd card):
├─ Border: 2px solid #10b981
├─ Badge: "TRENDING" (green label, top-right)
├─ Background: Slight tint (#f0fdf4)
└─ CTA button: More prominent (darker color)
```

---

## SECTION 4: RATES & FEES TRANSPARENCY SECTION

### Layout Description
```
FULL-WIDTH SECTION: Light blue background (#eff6ff)
PADDING: 60px vertical, 40px horizontal
BORDER RADIUS: 16px

SECTION HEADER:
├─ Headline: "Compare Rates, Returns & Fees"
├─ Font: 32px, weight 700, color #0c2340
├─ Subheading: "Transparent pricing. No hidden charges. See exactly what you'll earn."
├─ Font: 16px, weight 400, color #1e40af
└─ Icon: Lock symbol (reassurance of transparency)

THREE-TAB INTERFACE:

TAB 1: "Rates & Returns" (Default selected)
├─ Background: White
├─ Indicator: Green underline (3px)
├─ Font: 16px, weight 600
├─ Icon: Chart upward (12px, green)
└─ Margin-right: 24px

TAB 2: "Fee Breakdown"
├─ Background: Transparent
├─ Hover: Light gray background (#f3f4f6)
├─ Font: 16px, weight 600 (gray #6b7280 until selected)
├─ Icon: Receipt document (12px, blue)
└─ Margin-right: 24px

TAB 3: "Fee Calculator" (Interactive tool)
├─ Background: Transparent
├─ Hover: Light gray background (#f3f4f6)
├─ Font: 16px, weight 600 (gray until selected)
└─ Icon: Calculator (12px, orange)

RATES & RETURNS TABLE (Tab 1 - Default View):

Desktop Layout (Full table):
┌─────────────────────┬──────────────────┬──────────────┬────────────────┬──────────────┐
│ Product Name        │ FinSevDemo Rates │ Market Avg   │ Difference     │ Our Advantage│
├─────────────────────┼──────────────────┼──────────┬────┴────────────────┼──────────────┤
│ Savings Account      │ 4.0%             │ 3.5%     │ +0.5%         │ ✓ BEST       │
│ Fixed Deposit (1yr)  │ 6.2%             │ 5.8%     │ +0.4%         │ ✓ BEST       │
│ Fixed Deposit (2yr)  │ 6.5%             │ 6.0%     │ +0.5%         │ ✓ BEST       │
│ Liquid Funds        │ 5.2%             │ 4.8%     │ +0.4%         │ Higher       │
│ Govt Bonds          │ 5.8%             │ 5.2%     │ +0.6%         │ Higher       │
│ Corporate Bonds     │ 7.2%             │ 6.8%     │ +0.4%         │ ✓ BEST       │
└─────────────────────┴──────────────────┴──────────┴────────────────┴──────────────┘

Table Features:
├─ Header row: Background #f3f4f6, text 12px weight 600, #4b5563
├─ Body rows: Alternating white/#f9fafb backgrounds
├─ Best rate rows: Green background (#dcfce7) with checkmark
├─ Value cells: 16px weight 700, color #10b981
├─ Difference column: Green if we're better, neutral gray if lower
├─ Hover: Subtle shadow, slight highlight, shows fee details tooltip
└─ Mobile: Scrollable card view with main metrics prominently displayed

FEE BREAKDOWN TAB (Tab 2 - Secondary view):

SECTION A: Quick Fee Summary Cards (3-column grid):

Card 1: "Entry Fees"
├─ Icon: Arrow right entering envelope (16px, blue)
├─ Fee amount: "₹0" (24px, weight 700, green)
├─ Label: "Zero entry fees" (14px, weight 600)
├─ Description: "No upfront charges to open account" (12px, gray)
└─ Badge: "FREE" (light blue background, green text)

Card 2: "Annual Charges"
├─ Icon: Calendar with percentage (16px, orange)
├─ Fee amount: "0.5% p.a." (24px, weight 700, orange)
├─ Label: "Management fee" (14px, weight 600)
├─ Description: "On assets under management" (12px, gray)
└─ Hover tooltip: "Breakdown: Admin 0.3% + Service 0.2%"

Card 3: "Exit/Withdrawal Fees"
├─ Icon: Arrow left exiting (16px, green)
├─ Fee amount: "₹0" (24px, weight 700, green)
├─ Label: "Free anytime" (14px, weight 600)
├─ Description: "Withdraw without penalty after 1 year" (12px, gray)
└─ Badge: "FREE" (light green background, green text)

SECTION B: Detailed Fee Breakdown Table

Header: "Fee Components - Understand What You Pay"
Format: 4-column table

┌────────────────────────────┬──────────────┬─────────────┬──────────────┐
│ Fee Type                   │ Amount       │ Frequency   │ Deducted     │
├────────────────────────────┼──────────────┼─────────────┼──────────────┤
│ Annual Management Fee      │ 0.5% p.a.    │ Yearly      │ From Returns │
│ Fund Expense Ratio        │ 0.2%         │ Automatic   │ From Returns │
│ Regulatory/SEBI Fee       │ 0.01%        │ Quarterly   │ From Returns │
│ Early Redemption Fee      │ ₹0 (1yr+)    │ If applicable│ Withdrawal   │
│ Late Payment Penalty      │ 0.5% p.m.    │ If overdue   │ Account      │
│ Account Closure Fee       │ ₹0           │ N/A         │ N/A          │
└────────────────────────────┴──────────────┴─────────────┴──────────────┘

Fee Table Features:
├─ Row hover: Light background (#f9fafb), shows disclosure arrow
├─ Click to expand: Each row reveals detailed explanation
├─ Expansion shows: Why this fee, how it impacts returns, formula
├─ Footer row (highlighted, bold): "Total Annual Cost on ₹100,000 = ₹701"
├─ Color coding: Green for low fees, orange for high fees
└─ Mobile: Accordion-style expandable items (single column)

SECTION C: Interactive Fee Calculator (Tab 3):

Input Section (2-column grid on desktop, stacked on mobile):

Input 1: "Investment Amount"
├─ Field type: Currency input (₹)
├─ Default value: ₹1,00,000
├─ Range: ₹500 - ₹1,00,00,000
├─ Label: "How much do you want to invest?" (12px, weight 500)
└─ Helper text: "You can increase/decrease anytime"

Input 2: "Investment Period"
├─ Field type: Dropdown/slider
├─ Options: 1yr, 3yr, 5yr, 10yr, 20yr, Custom
├─ Default: 5yr
├─ Label: "For how long?" (12px, weight 500)
└─ Helper: Shows "Long-term advantage" if 5+ years

Input 3: "Product Type"
├─ Field type: Dropdown
├─ Options: All product categories
├─ Default: Fixed Deposit
├─ Label: "Which product?" (12px, weight 500)
└─ Auto-fills expected rate below

Input 4: "Target Return %"
├─ Field type: Slider (4% to 14%)
├─ Shows: Expected annual return for selected product
├─ Default: Market rate for selected product
├─ Label: "Target return rate" (12px, weight 500)
└─ Updates: Gross/Net calculations in real-time

Calculation Results Panel (auto-updates, right side on desktop):

Result 1: "Gross Returns"
├─ Amount: "₹26,500" (32px, weight 700, green)
├─ Label: "Before fees" (12px, gray)
└─ Annual breakdown: "5% per year"

Divider line: "─ Fees & Charges: -₹701 ─"

Result 2: "Net Returns"
├─ Amount: "₹25,799" (28px, weight 700, dark green)
├─ Label: "What you actually earn" (12px, gray)
└─ Highlight: Emphasized with background color

Result 3: "Effective Annual Return"
├─ Amount: "4.94% p.a." (20px, weight 600, blue)
├─ Comparison: "vs Market avg 4.75%" (12px, gray)
├─ Icon: Green up arrow if better than market
└─ Savings message: "You save ₹150 vs market returns"

Visual: Side-by-side bar chart
├─ Left bar: "Your Net Returns" (green, 4.94% width)
├─ Right bar: "Market Average" (gray, 4.75% width)
├─ Overlay: Fee portion shown in light red overlay
├─ Difference: Green checkmark showing advantage
└─ Height: 40px, responsive width

Action Buttons Below Chart:
├─ Button 1: "Clear Calculator" (Secondary, gray text)
├─ Button 2: "Save This Scenario" (Secondary, blue text, saves for later)
├─ Button 3: "Invest with These Terms" (Primary, green, bold)
└─ All buttons: 40px height, responsive width

Mobile Layout Adjustments:
├─ Inputs: All stack vertically
├─ Results: Stack below inputs
├─ Chart: Full width, adjusted height
├─ Buttons: Full width (100% - padding)
└─ Font sizes: Reduced slightly for mobile readability
```

---

## SECTION 5: HOW IT WORKS

COMPARISON TABLE (responsive):

Desktop Layout (Full table):
┌─────────────────────┬─────────────┬──────────────────┬────────────────┐
│ Product Name        │ Fixed Income │ FinSevDemo Rates │ Market Average │
├─────────────────────┼─────────────┼──────────────────┼────────────────┤
│ Savings Account      │ 3.0% - 4.0% │ 4.0%             │ 3.5%           │
│ Fixed Deposit (1yr)  │ 5.5% - 6.0% │ 6.2% ✓ BEST      │ 5.8%           │
│ Fixed Deposit (2yr)  │ 5.7% - 6.2% │ 6.5% ✓ BEST      │ 6.0%           │
│ Bond Funds          │ 5.0% - 5.5% │ 5.8%             │ 5.2%           │
│ Liquid Funds        │ 4.0% - 5.0% │ 5.2%             │ 4.8%           │
│ Corporate Bonds     │ 6.0% - 7.0% │ 7.2% ✓ BEST      │ 6.8%           │
└─────────────────────┴─────────────┴──────────────────┴────────────────┘

Table Features:
├─ Header row background: #f3f4f6
├─ Header text: 12px, weight 600, color #4b5563
├─ Body rows: Alternating white / #f9fafb background
├─ Body text: 14px, weight 500, color #1f2937
├─ "Best rate" rows: Light green background (#dcfce7)
├─ Value cells: 16px, weight 700, color #10b981
├─ Checkmark icon: Green (#10b981), size 20px
└─ Hover row: Slight shadow, cursor pointer

Mobile Layout (Carousel cards):
├─ Each product as horizontal scrollable card
├─ Card: 300px × 200px
├─ Shows: Product name, FinSevDemo rate (large), comparison
├─ Swipeable on mobile
└─ Tap to see full details

CTA BELOW TABLE:
├─ Button: "Invest in Best Rates"
├─ Background: Green (#10b981)
├─ Width: 200px
├─ Margin top: 30px
├─ Alignment: Center
└─ Text: "Start with just ₹500"
   └─ Small text below button (12px, gray)
```

---

## SECTION 5: HOW IT WORKS

### Layout Description
```
FULL-WIDTH SECTION: White background
PADDING: 60px vertical
MARGIN: 40px horizontal

SECTION HEADER:
├─ Headline: "Start Investing in 4 Simple Steps"
├─ Font: 32px, weight 700, color #1f2937
└─ Subheading: "From account opening to your first investment — less than 15 minutes"

STEP-BY-STEP LAYOUT:

Grid: 4 columns on desktop, 2 on tablet, 1 on mobile
Gap: 30px between columns
Margin top: 50px

STEP CARD 1: "Sign Up"
├─ Step number circle (60px diameter)
│  ├─ Background: Green (#10b981)
│  ├─ Text: "1"
│  ├─ Font: 28px, weight 700, color white
│  └─ Alignment: Center
│
├─ Illustration (120px × 120px)
│  ├─ Icon: Person with phone icon
│  ├─ Style: Simple, colorful
│  └─ Margin: Center, top margin 20px
│
├─ Heading: "Sign Up with Email"
│  ├─ Font: 16px, weight 600, color #1f2937
│  └─ Text align: Center
│
├─ Description: "Create your account in 2 minutes using email or phone number."
│  ├─ Font: 14px, weight 400, color #6b7280
│  ├─ Text align: Center
│  └─ Line height: 1.6
│
└─ Connection line (to next step)
   ├─ Display: Only on desktop
   ├─ Arrow pointing right
   ├─ Color: Light gray (#d1d5db)
   └─ Position: Horizontal, connecting cards

STEP CARD 2: "Complete KYC"
├─ (Similar structure to Step 1)
├─ Step number: "2"
├─ Illustration: Video camera icon
├─ Heading: "Verify Your Identity"
├─ Description: "Verify using video KYC (Aadhaar + selfie) in 3 minutes."
└─ Connection line: (as above)

STEP CARD 3: "Explore Products"
├─ (Similar structure)
├─ Step number: "3"
├─ Illustration: Magnifying glass with products
├─ Heading: "Choose Products"
├─ Description: "Browse our curated selection. Compare rates and features."
└─ Connection line: (as above)

STEP CARD 4: "Invest & Grow"
├─ (Similar structure)
├─ Step number: "4" (with checkmark overlay, color green)
├─ Illustration: Growth chart icon
├─ Heading: "Start Investing"
├─ Description: "Invest with auto-debit. Track your portfolio in real-time."
└─ Connection line: None (last step)

BELOW STEPS:

Estimated Time Badge:
├─ Icon: Clock (20px)
├─ Text: "⏱️ Takes approximately 15 minutes total"
├─ Background: Light blue (#dbeafe)
├─ Padding: 12px 20px
├─ Border radius: 8px
├─ Font: 14px, weight 500
├─ Color: Blue (#0369a1)
└─ Margin top: 30px

CTA Button:
├─ Text: "Open Your Account Now"
├─ Size: 200px width, 45px height
├─ Background: Green (#10b981)
├─ Alignment: Center
└─ Margin top: 20px
```

---

## SECTION 6: CUSTOMER TESTIMONIAL STRIP

### Layout Description
```
FULL-WIDTH SECTION: Modern testimonial strip (horizontal carousel)
BACKGROUND: Gradient (white #ffffff to light blue #f0f9ff)
PADDING: 50px vertical, 20px horizontal
BORDER BOTTOM: 2px solid #e5e7eb
PURPOSE: Build social proof through real investor voices (modern fintech pattern - Wise, N26 style)

SECTION HEADER:
├─ Headline: "Trusted by 10,000+ Investors"
├─ Font: 28px, weight 700, color #1f2937
├─ Subheading: "Real investors, real returns, real stories"
├─ Font: 14px, weight 400, color #6b7280
└─ Margin bottom: 40px

TESTIMONIAL CAROUSEL LAYOUT:

Primary Display: Horizontal auto-scrolling carousel
├─ Visible cards: 3 on desktop, 1.5 on tablet, 1 on mobile
├─ Card dimensions: 340px × 220px (compact, inline format)
├─ Gap between cards: 20px
├─ Mobile scrollbar: Visible, light gray, small height
├─ Auto-play: Yes, loops continuously with pause on hover
├─ Transition: 400ms smooth scroll between cards

INDIVIDUAL TESTIMONIAL CARD STRUCTURE (340px × 220px):

Section 1: User Profile Header (50px height)

Left Side - Avatar & User Info:
├─ Avatar circle (40px diameter)
│  ├─ Image: Real investor photo (high quality)
│  ├─ Border: 2px solid #10b981
│  ├─ Fallback: Initials in green background
│  └─ Accessibility: alt text with user name
│
├─ User information (left-aligned, vertical center)
│  ├─ Name: "Priya Sharma" (13px, weight 600, #1f2937)
│  ├─ Location/Role: "Software Engineer, Bangalore" (11px, weight 400, #6b7280)
│  └─ Verified badge: Green checkmark icon (8px, indicates verified investor)
│
└─ Spacing: 12px gap between avatar and name

Right Side - Quick Stats (2 small badges):
├─ Badge 1: "Invested ₹45,000"
│  ├─ Background: Light green (#dcfce7)
│  ├─ Text: 10px, weight 600, color #047857
│  ├─ Icon: Wallet icon (8px)
│  └─ Border radius: 6px
│
└─ Badge 2: "Member 8 months"
   ├─ Background: Light blue (#dbeafe)
   ├─ Text: 10px, weight 400, color #0369a1
   ├─ Icon: Calendar icon (8px)
   └─ Border radius: 6px

Section 2: Testimonial Content (110px height)

Star Rating:
├─ Display: ⭐⭐⭐⭐⭐ (5 filled stars)
├─ Font: 12px
├─ Color: #f59e0b (amber/gold)
├─ Margin bottom: 8px
└─ Interactive: Hover shows tooltip "5 out of 5 stars"

Main Quote Text:
├─ Font: 15px, weight 400, line-height 1.5
├─ Color: #374151 (dark gray)
├─ Character limit: 100-120 characters (fits 2-3 lines naturally)
├─ Text examples:
│  ├─ "Started with ₹500. The app is so intuitive. Best financial decision ever!"
│  ├─ "As a business owner, their tax planning saved me ₹50K in a year!"
│  └─ "Exceptional support and fair pricing. Highly recommend to everyone!"
│
└─ Overflow: Truncate with ellipsis if exceeds limit

Section 3: Key Metrics & Action (50px height)

Left Side - Investment Performance:
├─ Growth indicator: "Portfolio ↑ 12.5%"
│  ├─ Font: 11px, weight 600, color #10b981
│  ├─ Icon: Up green arrow (8px) or down gray arrow
│  └─ Alt text: "Holdings stable" if no change
│
└─ Time period: "in 6 months"
   ├─ Font: 10px, weight 400, color #6b7280
   ├─ Icon: Calendar icon (8px, gray)
   └─ Shows: "in 6 months" or "since joining"

Right Side - Action Link:
├─ Primary link: "View profile →"
│  ├─ Font: 11px, weight 600, color #3b82f6
│  ├─ Icon: External link arrow (8px)
│  ├─ Underline on hover
│  └─ Opens: User profile modal or testimonials detail page
│
└─ Alt link on hover: "Similar investors ↓"
   ├─ Shows related testimonials
   └─ Font: 10px, gray

CARD STYLING:

Default State:
├─ Background: White (#ffffff)
├─ Border: 1px solid #e5e7eb
├─ Border radius: 12px
├─ Padding: 16px
├─ Shadow: Subtle sm (0 1px 2px rgba(0,0,0,0.05))
└─ Transition: all 200ms ease

Hover State:
├─ Shadow: Increase to md level (0 4px 6px -1px rgba(0,0,0,0.1))
├─ Border color: #10b981 (subtle green highlight)
├─ Transform: translateY(-2px) - slight lift
├─ Cursor: pointer
└─ Transition: 200ms ease

Focus State (Keyboard Navigation):
├─ Outline: 2px solid #3b82f6
├─ Outline offset: 2px (outside the border)
└─ Tab order: Included in document flow

Featured Card Variant (Rotates or First Card):
├─ Border: 2px solid #10b981 (stronger)
├─ Background: Light green tint (#f0fdf4)
├─ Scale: Slightly larger (102% width)
├─ Badge: "★ Staff Pick" (top-right, gold background)
├─ Icon: Gold star instead of green checkmark
└─ Priority: Displays first in carousel loop

CAROUSEL NAVIGATION & CONTROLS (40px height, centered below cards):

Pagination Indicators:
├─ Style: Dot navigation (modern fintech standard)
├─ Inactive dot: 8px diameter, #d1d5db, opacity 0.5
├─ Active dot: 8px diameter, #10b981, opacity 1.0
├─ Dot spacing: 8px gap
├─ Clickable: Jump to specific testimonial
├─ Responsive: Hidden on very small screens (show swipe indicator instead)
└─ Margin top: 20px

Auto-play Controls:
├─ Indicator icon: Play/pause button (12px)
├─ Shows: "Auto-playing testimonials..."
├─ Pause on hover: Auto-play pauses when user hovers on cards
├─ Manual control: Click pause icon to stop auto-play
├─ Resume: Click play icon to resume
└─ Duration: Each card visible for 5-8 seconds

Mobile Swipe Indicator (Mobile only):
├─ Text: "← Swipe for more →"
├─ Font: 10px, color #9ca3af
├─ Position: Below cards if carousel not visible
└─ Visibility: Hidden once user interacts with carousel

Show More Link:
├─ Text: "See all 2,400+ reviews →"
├─ Font: 13px, weight 600, color #3b82f6
├─ Placement: Right side of pagination dots
├─ Hover: Underline appears
├─ Destination: Full testimonials page, Trustpilot integration, or Google Reviews
└─ Opens: In new tab or modal overlay

ADDITIONAL TRUST SECTION (Below Carousel - 35px height):

Meta Information Row (Center-aligned):

Element 1: Overall Rating Badge
├─ Stars: ⭐⭐⭐⭐⭐ (5 filled stars, gold)
├─ Rating text: "4.8 out of 5"
├─ Font: 13px, weight 600, color #1f2937
├─ Icon: Gold star (14px)
└─ Clickable: Links to full reviews

Element 2: Review Count
├─ Text: "Based on 2,400+ verified reviews"
├─ Font: 12px, weight 400, color #6b7280
├─ Icon: Green checkmark (10px, verified)
└─ Hover: Tooltip shows "Reviews verified as from real investors"

Element 3: Multi-Platform Reviews
├─ Text: "Trustpilot • Google • AppStore • PlayStore"
├─ Font: 11px, weight 400, color #9ca3af
├─ Logo icons: Small (16px) platform logos
├─ Each platform: Clickable link to external reviews
├─ Spacing: 8px between platforms
└─ Hover: Slight color change on each logo

Element 4: Trust & Safety Badge
├─ Text: "Verified & Authentic Reviews"
├─ Background: Light green (#f0fdf4)
├─ Text: 11px, weight 600, color #047857
├─ Icon: Shield with checkmark (12px)
├─ Tooltip: "All reviews verified as from real investors with active accounts"
└─ Border: Subtle 1px #10b981

RESPONSIVE LAYOUTS:

Desktop (1200px+):
├─ 3 cards visible side-by-side
├─ Full meta information row visible
├─ Pagination dots always visible
├─ Auto-play enabled
└─ Card dimensions: 340px × 220px

Tablet (768px - 1199px):
├─ 1.5 cards visible (showing next card peeking)
├─ Meta row: Slightly condensed
├─ Dots: Visible, smaller (6px)
├─ Cards: Same dimensions, closer gap (16px)
└─ Auto-play: Enabled with pause on touch

Mobile (< 768px):
├─ 1 card visible full-width (100% - 32px padding)
├─ Auto-play: Disabled by default (user swipe-driven)
├─ Navigation: Swipe indicator text visible
├─ Pagination dots: Smaller (6px), visible below
├─ Meta section: Stacked vertically
├─ Card height: Adjusted for readability
├─ Touch targets: 48px+ minimum (WCAG compliant)
├─ Avatar size: Reduced to 32px diameter
└─ Overall padding: 20px (comfortable thumb reach)

ACCESSIBILITY FEATURES:

ARIA & Semantic HTML:
├─ Each testimonial: Marked as <article>
├─ Cards: role=\"region\" with aria-label
├─ Carousel: role=\"region\" with aria-label=\"Customer testimonials\"
├─ Buttons: Proper ARIA labels for pause/play
└─ Links: Descriptive anchor text

Keyboard Navigation:
├─ Tab through all cards: Logical order
├─ Arrow keys: Left/right to navigate carousel
├─ Enter/Space: Activate links and buttons
├─ Escape: Close any modals
└─ Focus indicator: Clear 2px outline

Screen Reader Support:
├─ User names: Announced clearly
├─ Investment amounts: Announced for context
├─ Star ratings: \"5 out of 5 stars\" announcement
├─ Growth metrics: \"Portfolio up 12.5% in 6 months\"
└─ Links: \"View profile of Priya Sharma, opens in new window\"

Motion & Animation:
├─ Respects: prefers-reduced-motion media query
├─ Reduced motion: Disables auto-play, removes animations
├─ Transitions: 200ms max when animations enabled
└─ No flash/flicker: All transitions smooth

Contrast & Readability:
├─ Text contrast: Meets WCAG AA 4.5:1 minimum
├─ Links: Underlined or colored distinctly
├─ Focus states: High contrast outline
├─ Colors: Not sole indicator of information
└─ Font size: Minimum 11px for body text
```

---

## SECTION 7: CTA SECTION (Final Call-to-Action)

### Layout Description
```
FULL-WIDTH SECTION
BACKGROUND: Gradient blue (#1e40af to #0c2340)
PADDING: 80px vertical, 40px horizontal
TEXT ALIGN: Center

STRUCTURE:

Main Headline:
├─ Text: "Ready to Start Your Investment Journey?"
├─ Font: 36px, weight 700, color white
├─ Margin bottom: 16px
└─ Line height: 1.3

Subheading:
├─ Text: "Join thousands of investors already building their wealth with FinSevDemo"
├─ Font: 18px, weight 400, color #f3f4f6
├─ Margin bottom: 40px
└─ Line height: 1.5

BUTTON CLUSTER (center-aligned):

Primary Button:
├─ Text: "Open Account in 15 Minutes"
├─ Background: Green (#10b981)
├─ Size: 200px width, 50px height
├─ Font: 16px, weight 600
├─ Color: White
├─ Border radius: 8px
├─ Hover: Darker green (#059669), slight scale (1.05)
├─ Shadow: Medium (md)
└─ Margin bottom: 16px

Secondary Text:
├─ Text: "No credit card required"
├─ Font: 14px, weight 400, color #e0e7ff
├─ Icon: Shield checkmark (12px, green)
└─ Margin bottom: 40px

Divider:
├─ Color: Transparent white (#ffffff33)
├─ Height: 1px
├─ Width: 60px
├─ Margin: 40px auto
└─ Opacity: 0.3

Secondary CTA:
├─ Text: "Explore Products Instead"
├─ Style: Text link
├─ Color: White
├─ Underline on hover
└─ Font: 14px, weight 500

TRUST MESSAGE (below CTA):
├─ Icon: Lock icon (16px, green)
├─ Text: "Your money & data are 100% secure"
├─ Font: 12px, weight 400, color #f3f4f6
└─ Margin top: 20px
```

---

## USER FLOW: EXPLORING & SELECTING PRODUCTS

### Flow 1: New User Product Discovery

```
START: Homepage Loaded
│
├─ User sees hero section + product carousel
│
├─ Path A: Click "Start Investing Now" (CTA)
│  └─> Sign Up Screen
│      ├─ Email/Phone input
│      ├─ Password setup
│      └─ Continue button
│
├─ Path B: Click "View Details" on Product Card
│  └─> Product Detail Page
│      ├─ Product overview
│      ├─ Full rate information
│      ├─ Risk breakdown
│      ├─ Min investment details
│      ├─ Fees breakdown
│      ├─ "Similar Products" section
│      └─ CTA: "Compare with Other Products" OR "Invest Now"
│
├─ Path C: Click "Compare" on Product Card
│  └─> Comparison Page
│      ├─ Pre-selected product
│      ├─ Select additional products to compare (up to 5)
│      ├─ Side-by-side rate comparison
│      ├─ Risk comparison
│      ├─ Fees comparison
│      ├─ Investment timeline comparison
│      └─ CTA: "Select this product to invest"
│
├─ Path D: Click "Compare Interest Rates" section
│  └─> Rates Comparison Table
│      ├─ Product category tabs (Fixed/Equity)
│      ├─ Full comparison table
│      ├─ Rate update timestamp
│      └─ CTA: "Invest in Best Rates"
│
└─ Path E: Scroll through testimonials
   └─> View investor reviews
       ├─ See real investor experiences
       ├─ Click "View Profile" to see more
       └─ Increased trust, return to CTA

Conversion Points:
├─ Hero CTA: 15-20% click-through
├─ Product cards: 10-15% click-through
├─ Comparison feature: 5-10% conversion to investment
└─ Final CTA: 20-25% conversion from visitors
```

### Flow 2: Logged-In User Product Selection

```
START: Logged-in Dashboard
│
├─ User clicks "Explore More Products" (secondary nav)
│  └─> Product Discovery Page (authenticated)
│      ├─ Shows filtered products based on risk profile
│      ├─ Search/filter bar
│      ├─ Product card grid (6-12 products)
│      └─ Each product card shows:
│         ├─ Rate comparison (vs. user's current portfolio)
│         ├─ "Already own" badge (if user has it)
│         ├─ "Recommended" badge (if matches risk profile)
│         ├─ Quick stats (min investment, returns, risk)
│         └─ "View Details" & "Compare" buttons
│
├─ Sub-flow A: Click "View Details"
│  └─> Product Detail Page (authenticated)
│      ├─ Full product information
│      ├─ Related products (carousel)
│      ├─ Investor insights (if user has similar products)
│      ├─ FAQ section
│      ├─ Live advisor chat (optional)
│      ├─ "Compare with My Portfolio" option
│      └─ CTA: "Add to Portfolio" (direct investment)
│
├─ Sub-flow B: Click "Compare"
│  └─> Comparison Page (authenticated)
│      ├─ Multi-product comparison
│      ├─ Add up to 5 products
│      ├─ Compare with user's current portfolio
│      ├─ Show performance difference
│      ├─ Risk adjustment visualization
│      └─ CTA: "Add Selected Product" or "Invest Now"
│
├─ Sub-flow C: Use Filter/Search
│  └─> Filtered Product Results
│      ├─ Filter by: Category, Risk, Return, Min Investment
│      ├─ Sort by: Popular, Return, Risk, Rating
│      ├─ Search by: Product name, Category
│      └─ Results update in real-time
│
├─ Invest Flow (from any product page):
│  └─> Investment Confirmation
│      ├─ Investment amount input
│      ├─ Auto-debit frequency (one-time/monthly)
│      ├─ Payment method selection
│      ├─ Review screen (product, amount, frequency)
│      ├─ Tax implication alert (if applicable)
│      ├─ Confirm button
│      └─> Success screen → Portfolio updated
│
└─ End State: Product added to portfolio
   └─> Dashboard shows new holding
       ├─ Allocation updated
       ├─ Performance tracking active
       └─ Recommendation engine learns preference
```

### Flow 3: Comparison Deep Dive

```
START: Product Comparison Page
│
├─ User selects products to compare (auto-select first 2)
│
├─ Comparison View Selection:
│  ├─ "Rates Comparison" tab (default)
│  │  └─> Side-by-side rates, APY, historical comparison
│  │
│  ├─ "Fees Comparison" tab
│  │  └─> Entry fees, exit fees, annual maintenance
│  │
│  ├─ "Risk Comparison" tab
│  │  └─> Risk ratings, volatility, worst-case scenarios
│  │
│  └─ "Feature Comparison" tab
│     └─> Liquidity, flexibility, minimum investment
│
├─ Highlighted "Best" Product:
│  ├─ In each category, best performer highlighted
│  ├─ Green checkmark & badge
│  ├─ Explanation tooltip (hover/tap)
│  └─ "Choose this" quick button
│
├─ Detailed Breakdown:
│  ├─ Click any metric for detailed explanation
│  ├─ Modal shows: Definition + Why it matters + Formula
│  └─ Example calculation for 1 lakh investment
│
├─ Recommendation Engine:
│  ├─ Shows: "Best for your goals" based on profile
│  ├─ Shows: "Best overall" based on all metrics
│  ├─ Shows: "Best for high returns" if applicable
│  └─ Shows: "Best for safety" if applicable
│
├─ Print/Share Options:
│  ├─ "Print Comparison" - generates PDF report
│  ├─ "Share with Advisor" - email report
│  ├─ "Save Comparison" - save for later review
│  └─ "Email to Self" - send comparison link
│
└─ Decision Point:
   ├─ Select product to invest
   ├─ Add more products to comparison
   ├─ Reset comparison
   └─ Return to product listing
```

---

## INTERACTION PATTERNS

### Hover States
```
Product Cards:
├─ Shadow: Box-shadow increase (md)
├─ Scale: transform: scale(1.02)
├─ Transition: 300ms ease
└─ Cursor: pointer

Buttons:
├─ Primary: Background color darken
├─ Secondary: Background color appear
├─ Scale: Slight increase (1.05)
├─ Transition: 200ms ease
└─ Cursor: pointer

Links:
├─ Text color: Brighten (less muted)
├─ Text decoration: Underline appear
└─ Transition: 200ms ease

Table Rows (comparison):
├─ Background color: Light highlight
├─ Shadow: Subtle inset shadow
└─ Cursor: pointer (indicates row is clickable)
```

### Loading States
```
Product Cards Loading:
├─ Skeleton card shows (shimmer animation)
├─ 3-4 skeleton cards display
├─ Animation duration: 2 seconds (loop)
└─ Replace with actual content when ready

Button Loading:
├─ Button text: Show spinner icon
├─ Text opacity: Reduce to 0.6
├─ Disabled: true (no further clicks)
└─ Duration: Variable based on operation

Modal/Page Loading:
├─ Loading overlay: Semi-transparent gray
├─ Spinner: Center with loading message
├─ Message: "Loading products..." or "Processing..."
└─ Duration: Variable
```

### Empty States
```
No Products Found:
├─ Icon: Empty box illustration
├─ Heading: "No products found"
├─ Message: "Try adjusting your filters or search criteria"
├─ Link: "Clear filters" or "View all products"
└─ Alternative: "Browse popular products instead"

No Comparison Selected:
├─ Icon: Compare icon with question mark
├─ Message: "Select products to compare"
├─ Link: "Browse products" or "Use sample comparison"
└─ Action: Redirect to product discovery

Error States:
├─ Icon: Alert triangle (red)
├─ Heading: "Something went wrong"
├─ Message: Clear error explanation
├─ Action: "Retry" or "Go back" button
└─ Support: "Contact support" link
```

---

**End of Wireframes & User Flows**
