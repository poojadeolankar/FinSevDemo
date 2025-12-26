Feature: Responsive Design & Cross-Browser Compatibility
  Background:
    Given I have access to multiple browsers and devices

  Scenario: Homepage is responsive on mobile (375px)
    When I view the homepage on a mobile device (375px width)
    Then the layout should not require horizontal scrolling
    And all content should be readable without zooming
    And images should be properly sized
    And buttons should be min 44px height for touch targets
    And navigation should adapt to mobile (hamburger menu)

  Scenario: Homepage is responsive on tablet (768px)
    When I view the homepage on a tablet (768px width)
    Then the layout should adapt to tablet size
    And sidebar should adapt if present
    And content should be properly spaced
    And readability should be maintained

  Scenario: Homepage is responsive on desktop (1920px+)
    When I view the homepage on desktop
    Then full layout should be utilized
    And multi-column layouts should work
    And hero section should use full width appropriately
    And content should not stretch excessively (max-width applied)

  Scenario: Product tiles resize responsively
    When I view product tiles on different screen sizes
    Then on mobile: 1 column
    And on tablet: 2 columns
    And on desktop: 3-4 columns
    And tiles should maintain aspect ratio
    And text should remain readable at all sizes

  Scenario: Navigation menu is keyboard accessible
    When I navigate using Tab key only
    Then all menu items should be reachable
    And focus should be visibly highlighted
    And I can activate menu items with Enter key
    And menu should close properly after selection

  Scenario: Chrome browser compatibility
    When I use Google Chrome (latest version)
    Then all features should work correctly
    And page should load in less than 3 seconds
    And all interactive elements should function
    And styling should render without issues

  Scenario: Firefox browser compatibility
    When I use Mozilla Firefox (latest version)
    Then all features should work correctly
    And no console errors should appear
    And CSS should render properly
    And JavaScript functionality should work

  Scenario: Safari browser compatibility
    When I use Apple Safari (latest version)
    Then all features should work correctly
    And forms should submit properly
    And animations should work smoothly
    And fonts should render correctly

  Scenario: Edge browser compatibility
    When I use Microsoft Edge (latest version)
    Then all features should work correctly
    And page performance should be acceptable
    And CSS Grid/Flexbox should render correctly

  Scenario: Mobile Safari (iOS) compatibility
    When I use Safari on iOS device
    Then all features should work correctly
    And touch interactions should be responsive
    And forms should display mobile keyboard appropriately
    And viewport should be properly configured

  Scenario: Chrome Mobile compatibility
    When I use Chrome on Android device
    Then all features should work correctly
    And responsive design should adapt to screen size
    And touch gestures should work (scroll, tap)
    And mobile optimizations should apply

  Scenario: Text resizing works correctly
    When I zoom in to 200%
    Then layout should reflow without breaking
    And content should remain readable
    And no horizontal scrolling should be required
    And buttons should remain clickable

  Scenario: Text resizing works in browser settings
    When I change system font size to larger
    Then page should adapt to new font size
    And layout should not break
    And all content should remain accessible

  Scenario: CSS is not required for basic functionality
    When I disable CSS in browser
    Then page should display readable content
    And links should work (basic HTML)
    And form submission should work
    And content structure should be clear

  Scenario: Images are handled gracefully
    When images fail to load (alt text)
    Then alt text should display
    And page layout should not break
    And content should remain readable

  Scenario: JavaScript is not required for core content
    When I disable JavaScript
    Then core content should still display
    And navigation should work (server-side or basic)
    And forms should submit (with page reload if needed)
