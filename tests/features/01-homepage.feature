Feature: Homepage & Value Proposition
  Background:
    Given I am on the FinSevDemo homepage
    And the page has loaded successfully
    And I have JavaScript enabled

  Scenario: Homepage displays clear value proposition for young professional
    When I land on the homepage for the first time
    Then I should see a compelling headline describing FinSevDemo's core offering
    And I should see a supporting subheading explaining key benefits
    And I should see at least one clear call-to-action button above the fold
    And the headline should be visible without scrolling on desktop
    And the page should load in less than 3 seconds
    And I should see security certifications visible

  Scenario: Hero section is responsive on mobile
    When I view the homepage on a mobile device (375px width)
    Then the hero section should stack vertically
    And the headline should remain readable
    And the CTA button should be easily tappable (min 44px height)
    And the hero image should resize without breaking layout

  Scenario: Value proposition is accessible via keyboard
    When I press Tab to navigate through the homepage
    And I reach the headline section
    Then the headline should be keyboard accessible
    And focus should be visible on all interactive elements
    And I should be able to activate CTAs using Enter or Space keys

  Scenario: Trust signals and testimonials are visible
    When I scroll down the homepage
    Then I should see testimonials section with at least 3 customer quotes
    And each testimonial should display: customer name, photo, rating, quote
    And I should see overall rating (e.g., "4.5/5 stars from 5000+ reviews")
    And testimonials should have "Verified Customer" badges
    And trust metrics should show customer count or security certifications

  Scenario: Navigation menu links to correct pages
    When I hover over or click navigation menu items
    Then "Products" link should navigate to #products
    And "Rates" link should navigate to #rates
    And "How It Works" link should navigate to #how-it-works
    And "About" link should navigate to #about
    And "Login" link should open login modal/page
    And all links should have descriptive text (not "Click Here")

  Scenario: Testimonials rotate or are navigable
    When I view the testimonials section
    Then I should see testimonial rotation after 5 seconds
    Or I should see navigation arrows/buttons to manually browse testimonials
    And when a new testimonial appears, it should have a smooth transition
    And the currently displayed testimonial should have a focus indicator

  Scenario: Trust badges are clickable and informative
    When I click on a security badge or compliance logo
    Then a detailed information panel should appear
    Or I should be navigated to relevant compliance documentation
    And the information should clearly explain what the badge/certification means

  Scenario: Footer contains important links and information
    When I scroll to the bottom of the page
    Then I should see company contact information
    And I should see links to privacy policy, terms of service
    And I should see social media links
    And footer should include support contact information
    And footer should be visible on all pages

  Scenario: Skip to main content link is functional
    When I press Tab on a fresh page load
    Then I should see a "Skip to main content" link appear
    When I press Enter on this link
    Then focus should move directly to the main content area
    And the link should be clearly visible before activating

  Scenario: Homepage meets accessibility standards
    When I analyze the homepage for accessibility
    Then all images should have descriptive alt text
    And heading structure should be logical (H1 > H2 > H3)
    And color contrast should be ≥ 4.5:1 for text
    And there should be no duplicate element IDs
    And all form inputs should have associated labels
    And ARIA attributes should be used appropriately
