Feature: Product Comparison
  Background:
    Given I am on the Products page
    And multiple products are available
    And I have selected at least 2 products for comparison

  Scenario: Compare 2 products side by side
    When I select 2 products and click "Compare"
    Then a comparison view should open
    And both products should be displayed side by side in columns
    And comparison should show common attributes: name, rate, tenure, features
    And I should be able to easily compare key differences
    And the comparison should be responsive on all screen sizes

  Scenario: Compare 3-5 products
    When I select 3-5 products and open comparison
    Then all selected products should be visible in the comparison view
    And I should be able to scroll horizontally to view all products
    And key attributes should align vertically for easy comparison
    And comparison should remain performant with smooth scrolling

  Scenario: Comparison highlights key differences
    When I view a comparison of products with different rates
    Then high-performing attributes should be visually highlighted
    Or key differences should be easy to spot (e.g., bold text, colors)
    And this highlighting should help decision-making

  Scenario: Add more products to existing comparison
    When I'm viewing a product comparison
    And I click "Add More Products"
    Then I should be able to select additional products
    And they should be added to the comparison view
    And I should be able to remove individual products from comparison

  Scenario: Remove product from comparison
    When I click the "X" or "Remove" button on a product in comparison
    Then that product column should be removed
    And remaining products should shift to fill the space
    And the comparison should update immediately

  Scenario: Comparison view is printable
    When I open a comparison and click "Print"
    Then a print-friendly version should display
    And all product details should be included
    And the print layout should be clean and readable
    And CSS should be optimized for printing

  Scenario: Export comparison as PDF or CSV
    When I open a comparison and click "Export"
    Then I should see export format options: PDF, CSV, etc.
    When I select PDF
    Then a PDF file should download with all comparison details
    And the PDF should be properly formatted and readable

  Scenario: Share comparison link
    When I click "Share Comparison"
    Then a shareable link should be generated
    And I should be able to copy the link
    Or I should see social sharing options (email, SMS, social media)
    And users accessing the shared link should see the same comparison

  Scenario: Comparison shows detailed product attributes
    When I view a detailed comparison
    Then I should see: product name, rate, tenure, min/max amounts
    And I should see: risk level, expected returns, fees
    And I should see: key features list for each product
    And I should see: customer rating and review count

  Scenario: Comparison is accessible via keyboard
    When I navigate a comparison using only keyboard
    Then all product columns should be reachable via Tab
    And I should be able to activate remove/compare buttons
    And focus should move logically left-to-right
    And comparison data should be readable by screen readers

  Scenario: Comparison respects color contrast requirements
    When I analyze a comparison view for accessibility
    Then all text should have ≥ 4.5:1 contrast ratio
    And highlighted sections should remain readable
    And color alone should not convey information
    And users with color blindness should understand differences

  Scenario: Comparison has clear navigation back to products
    When I'm viewing a comparison
    Then a "Back to Products" or "Continue Shopping" button should be visible
    When I click this button
    Then I should return to the products page
    And my previous filters/selections should be preserved if possible

  Scenario: Comparison updates in real-time
    When I'm viewing a comparison
    And interest rates are updated on the server
    Then the comparison values should refresh automatically
    Or I should see a notification that new data is available
    And there should be a refresh button to manually update
