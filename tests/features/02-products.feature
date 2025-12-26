Feature: Product Discovery & Filtering
  Background:
    Given I am on the Products page
    And the products list has loaded successfully
    And there are at least 5 products available

  Scenario: Product listing displays all products
    When I load the products page
    Then I should see all available financial products displayed
    And each product should show: name, category, rating, key features
    And products should be displayed in a responsive grid layout
    And the page should load in less than 3 seconds

  Scenario: Products are displayed as interactive tiles
    When I view the product grid
    Then each product should be displayed as a tile/card
    And tiles should display product image or icon
    And tiles should show product name, description, and rating
    And tiles should show min/max investment amounts
    And tiles should be clickable to view full details
    And tiles should have a hover effect indicating interactivity

  Scenario: Filter by product category - Deposits
    When I click the "Deposits" category filter
    Then the product list should update to show only deposit products
    And the filter should remain visually highlighted/selected
    And the product count should update accordingly
    And results should load within 500ms

  Scenario: Filter by product category - Mutual Funds
    When I select "Mutual Funds" from the category filter
    Then only mutual fund products should be displayed
    And product names should match the category (e.g., "Growth Fund Plus")
    And other categories should not appear in results

  Scenario: Filter by product category - Bonds
    When I select "Bonds" category filter
    Then only bond products should be displayed
    And product information should show relevant bond details
    And filter should be reversible (clicking again clears filter)

  Scenario: Multiple filters can be applied simultaneously
    When I apply "Deposits" AND "Low Risk" filters
    Then only products matching both criteria should display
    And filter chips/tags should show all active filters
    And I should be able to clear individual filters independently

  Scenario: Clear filters returns to full product list
    When I have filters applied
    And I click "Clear All Filters" or similar button
    Then all products should be displayed again
    And filter selections should reset visually

  Scenario: No products found state is handled gracefully
    When I apply filters that return no results
    Then an informative message should display: "No products found"
    And I should see suggestions: "Try different filters" or "View all products"
    And the clear filters button should be prominently available

  Scenario: Product search by name
    When I enter a product name in the search field
    And I search for "Fixed Deposit Pro"
    Then only the matching product should be displayed
    And the search should be case-insensitive
    And results should appear within 300ms (with autocomplete if available)

  Scenario: Product search with partial match
    When I search for "Growth"
    Then products containing "Growth" in name/description should appear
    And "Growth Fund Plus" should be included in results
    And results should be sorted by relevance

  Scenario: Product detail page loads correctly
    When I click on a product tile
    Then the product detail page should open
    And the URL should change to include the product ID
    And all product details should display: description, rates, features, risk level
    And I should see comparison and watchlist options

  Scenario: Product tile images are responsive
    When I view product tiles on different screen sizes
    Then images should resize proportionally
    And images should not distort or break the layout
    And images should load with lazy loading for performance

  Scenario: Product ratings and reviews display correctly
    When I view a product tile
    Then I should see a star rating (1-5 stars)
    And I should see the number of reviews (e.g., "2,543 reviews")
    And ratings should be clickable to view detailed reviews
    And rating should be out of 5 stars maximum

  Scenario: Add product to watchlist from tile
    When I click a "Add to Watchlist" or heart icon on a product tile
    Then a confirmation message should appear
    And the product should be saved to the user's watchlist
    And the icon state should change to indicate it's saved

  Scenario: Product list is keyboard navigable
    When I navigate using only keyboard (Tab key)
    Then I should be able to reach every product
    And focus should be visibly highlighted
    And I should be able to open a product using Enter key
    And Tab order should be logical and intuitive

  Scenario: Product filters are accessible
    When I access filters using keyboard navigation
    Then all filter options should be reachable via Tab
    And I should be able to select filters using Enter/Space
    And selected filter state should be announcedasily readable to screen readers

  Scenario: Product list sorting options
    When I look for sorting/ordering options
    Then I should see options like: "Newest", "Highest Rated", "Best Returns"
    When I select a sort option
    Then products should reorder according to the selection
    And the active sort should be visually highlighted
