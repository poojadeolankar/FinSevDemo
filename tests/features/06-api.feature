Feature: API Integration Testing
  Background:
    Given the FinSevDemo API server is running on http://localhost:3000
    And I have API testing tools (Postman or Playwright API testing)

  Scenario: Health check endpoint works
    When I make a GET request to /health
    Then the response status should be 200
    And the response should contain: status = "ok"
    And the response should contain a timestamp
    And the response should be returned in less than 100ms

  Scenario: Get all products endpoint
    When I make a GET request to /products
    Then the response status should be 200
    And the response should contain: success = true
    And the response should contain: count = [number of products]
    And the response should contain: data = [array of products]
    And each product should have: id, name, category, description, rating

  Scenario: Get all products response format
    When I request /products
    Then each product in the response should have:
      | Field | Type | Required |
      | id | String | Yes |
      | name | String | Yes |
      | category | String | Yes |
      | description | String | Yes |
      | minAmount | Number | Yes |
      | maxAmount | Number | Yes |
      | tenure | Object | Yes |
      | features | Array | Yes |
      | riskLevel | String | Yes |
      | rating | Number | Yes |
      | reviews | Number | Yes |
    And all numeric fields should be valid numbers
    And all strings should be non-empty

  Scenario: Get products with category filter
    When I make a request to /products?category=deposits
    Then only products with category = "deposits" should be returned
    When I request /products?category=mutual-funds
    Then only mutual fund products should be returned
    When I request /products?category=savings
    Then only savings products should be returned
    When I request /products?category=bonds
    Then only bond products should be returned

  Scenario: Get specific product by ID
    When I make a GET request to /products/prod-001
    Then the response status should be 200
    And the response should contain the product with ID "prod-001"
    And the response should have all product details
    When I request /products/prod-999 (non-existent)
    Then the response status should be 404
    And the response should contain an error message

  Scenario: Get all rates endpoint
    When I make a GET request to /rates
    Then the response status should be 200
    And the response should contain: success = true
    And the response should contain: count = [number of rates]
    And the response should contain: data = [array of rates]
    And each rate should have: id, productType, rate, tenure, description

  Scenario: Get rates with type filter
    When I make a request to /rates?type=fixed-deposit
    Then only fixed deposit rates should be returned
    When I request /rates?type=savings
    Then only savings account rates should be returned
    When I request /rates?type=mutual-fund
    Then only mutual fund rates should be returned

  Scenario: Compare products endpoint
    When I make a POST request to /compare
    With body: { "productIds": ["prod-001", "prod-002"] }
    Then the response status should be 200
    And the response should contain comparison data for both products
    And the response should show key differences

  Scenario: Compare with invalid product IDs
    When I make a POST request to /compare
    With body: { "productIds": ["invalid-id"] }
    Then the response status should be 400
    And the response should contain error message: "Invalid product ID"

  Scenario: Compare with empty product list
    When I make a POST request to /compare
    With body: { "productIds": [] }
    Then the response status should be 400
    And the response should contain error: "At least 2 products required"

  Scenario: API response times are acceptable
    When I make multiple requests to API endpoints
    Then /health should respond in < 100ms
    And /products should respond in < 500ms
    And /rates should respond in < 500ms
    And /compare should respond in < 1000ms (p95)

  Scenario: API handles concurrent requests
    When I make 100 concurrent requests to /products
    Then all requests should receive 200 status
    And no requests should timeout
    And response times should remain consistent

  Scenario: API returns consistent data
    When I request /products multiple times without changes
    Then response should be identical each time
    And product count should remain the same
    And product details should not vary

  Scenario: API error handling - 404 Not Found
    When I request a non-existent endpoint: /invalid-endpoint
    Then the response status should be 404
    And the response should contain descriptive error message

  Scenario: API error handling - 400 Bad Request
    When I make a POST request with invalid JSON
    Then the response status should be 400
    And the response should explain what's wrong

  Scenario: API handles missing query parameters gracefully
    When I request /products without category parameter
    Then all products should be returned (not filtered)
    And response status should be 200

  Scenario: API CORS headers are present
    When I make a request from a different origin
    Then response should contain CORS headers
    And Access-Control-Allow-Origin should be set
    And cross-origin requests should be allowed

  Scenario: API response includes timestamp
    When I make any API request
    Then the response should include a timestamp field
    And the timestamp should be in ISO 8601 format
    And the timestamp should be accurate (within 1 second of server time)

  Scenario: API data is properly formatted JSON
    When I make any API request
    Then the response should be valid JSON
    And JSON should parse without errors
    And response should contain expected properties

  Scenario: API handles large product lists efficiently
    When I request /products with 1000+ products
    Then the response should complete within 2 seconds
    And the response should include pagination (if implemented)
    Or response should include all products with efficient loading

  Scenario: API product images are accessible
    When I get product data from /products
    Then product image URLs should be valid
    When I request those images
    Then images should respond with 200 status
    And images should be in valid format (jpg, png, webp)

  Scenario: API properly validates input data
    When I send special characters in query parameters
    Then API should handle safely without errors
    And SQL injection attempts should be blocked
    And XSS payload in parameters should be escaped
