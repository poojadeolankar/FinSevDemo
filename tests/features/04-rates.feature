Feature: Interest Rates & Information
  Background:
    Given I am on the Rates page
    And the rates listing has loaded successfully

  Scenario: Interest rates are displayed clearly
    When I load the Rates page
    Then I should see a comprehensive list of current interest rates
    And each rate should show: product type, tenure, interest rate percentage
    And rates should display the effective date
    And rates should show applicable to whom (if different for different customers)
    And page should load in less than 3 seconds

  Scenario: Filter rates by type
    When I filter rates by "Fixed Deposits"
    Then only FD interest rates should display
    And rates for different tenures (7 days, 1 month, 1 year, etc.) should show
    And each rate should be clearly labeled with its tenure

  Scenario: Filter rates by tenure
    When I filter rates by "6 Months"
    Then only products with 6-month tenure should display
    And rates should be shown for different product types
    And display should show competitive comparison of options

  Scenario: Rates show senior citizen benefits
    When I view the rates for senior citizens (if available)
    Then a "Senior Citizen" filter option should be available
    When I apply this filter
    Then rates should show senior citizen interest rate benefits
    And should be clearly marked as "Senior Citizen Rates"
    And the difference from regular rates should be highlighted

  Scenario: EMI calculator is accurate
    When I use the EMI calculator
    And I enter: Loan Amount = ₹10,00,000, Rate = 8%, Tenure = 5 years
    Then the calculated EMI should be ₹20,280 (approximately)
    And the calculation should be mathematically correct
    And calculation should show: EMI, total amount, total interest

  Scenario: EMI calculator is responsive
    When I use the EMI calculator on mobile
    Then input fields should be easily accessible
    And number pad should appear for numeric inputs
    And calculated result should display clearly
    And the layout should not break on small screens

  Scenario: Compare rates between products
    When I open a rate comparison tool
    And I select 2-3 products to compare
    Then a comparison table should display all product rates
    And rates should be organized by tenure
    And highest/best rates should be highlighted
    And I should be able to sort by rate, tenure, or product name

  Scenario: Rates are updated in real-time
    When I'm viewing the rates page
    And rates change on the backend
    Then the page should refresh automatically
    Or I should see a notification of rate changes
    And manual refresh button should allow immediate update
    And timestamp should show when rates were last updated

  Scenario: Rates include effective date information
    When I view any interest rate
    Then the effective date should be clearly displayed
    And I should see if rate is "Effective till" a certain date
    And expiring rates should have a visual indicator (e.g., "Expiring Soon")
    And future rates should be marked as "Effective from [Date]"

  Scenario: Historical rates can be viewed
    When I access the rates page
    And I click "View Historical Rates" or similar option
    Then I should be able to view rates from previous periods
    And I should see a date range selector
    When I select a date range
    Then rates for that period should display
    And I should be able to compare current vs historical rates

  Scenario: Rates page is accessible
    When I analyze the rates page for accessibility
    Then all rate data should be in a structured table format
    And table headers should be properly marked (th elements)
    And filter options should be keyboard accessible
    And input fields should have associated labels
    And calculations should be announced to screen readers

  Scenario: Rates are printable
    When I click "Print Rates" or use browser print
    Then a print-friendly version should display
    And all rate information should be included
    And print layout should be clean and readable
    And headers and footers should not interfere with content

  Scenario: Rates show important disclaimers
    When I view the rates page
    Then disclaimers and terms should be visible
    And tax treatment information should be available
    And compounding method should be explained
    And links to detailed product terms should be present

  Scenario: No rates available state
    When all rates are temporarily unavailable
    Then an informative message should display
    And I should see when rates will be updated
    And I should have option to set up rate alert notifications
    And suggestion to contact support should be visible
