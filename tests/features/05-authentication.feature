Feature: User Authentication
  Background:
    Given I have a web browser
    And the FinSevDemo application is accessible

  Scenario: Login page displays correctly
    When I navigate to the login page
    Then I should see a login form with email and password fields
    And I should see a "Remember Me" checkbox (optional)
    And I should see a "Forgot Password?" link
    And I should see a "Sign Up" or "Create Account" link
    And the form should display an engaging hero image/design
    And the page should be fully responsive

  Scenario: Email field validation
    When I enter an invalid email format
    And I try to submit the form
    Then an error message should appear: "Please enter a valid email"
    When I correct the email format
    Then the error should disappear

  Scenario: Password field validation
    When I leave the password field empty
    And I try to submit the form
    Then an error message should appear: "Password is required"
    When I enter a password
    Then the error should clear

  Scenario: Successful login
    Given I have a valid account with email: "user@example.com" and password: "SecurePass123!"
    When I enter my email and password correctly
    And I click "Login"
    Then I should be logged in successfully
    And I should be redirected to my dashboard/home page
    And my email should display in the user menu

  Scenario: Invalid email shows error
    When I enter an unregistered email address
    And I click "Login"
    Then an error message should appear: "User not found" or "Invalid credentials"
    And I should remain on the login page
    And I should NOT be logged in

  Scenario: Invalid password shows error
    When I enter the correct email but wrong password
    And I click "Login"
    Then an error message should appear: "Invalid credentials"
    And password field should be cleared (for security)
    And I should remain on the login page

  Scenario: Account lockout after failed attempts
    When I enter wrong password 5 times
    Then my account should be temporarily locked
    And I should see message: "Too many login attempts. Please try again in 15 minutes."
    And I should see "Forgot Password?" option

  Scenario: Password reset flow
    When I click "Forgot Password?"
    Then I should be taken to password reset page
    And I should enter my registered email
    When I click "Send Reset Link"
    Then I should see: "Check your email for reset instructions"
    And I should receive an email with reset link
    When I click the reset link
    Then I should see "Create New Password" form
    When I enter a new password and confirm
    Then password should be reset successfully

  Scenario: User registration
    When I click "Sign Up" or "Create Account"
    Then I should be taken to registration page
    And I should see fields: Email, Password, Confirm Password, Full Name
    When I fill in valid information
    And I click "Create Account"
    Then account should be created successfully
    And I should be logged in automatically
    And I should be redirected to dashboard/onboarding

  Scenario: Registration email validation
    When I register with an email already in use
    And I click "Create Account"
    Then an error should appear: "Email already registered"
    And I should see option to "Login" or "Use Different Email"

  Scenario: Password strength requirements
    When I register and enter a weak password (e.g., "123456")
    And I try to proceed
    Then I should see requirements: "Min 8 characters, 1 uppercase, 1 number, 1 special character"
    When I enter a stronger password
    Then requirements should be satisfied (with visual checkmarks)

  Scenario: Session persistence after page refresh
    Given I am logged in
    When I refresh the page (F5 or Cmd+R)
    Then I should remain logged in
    And my user session should be maintained
    And I should not be redirected to login

  Scenario: Session timeout
    Given I am logged in
    When I am inactive for 30 minutes
    Then I should see a warning: "Session expiring in 5 minutes"
    When I don't take action for 5 more minutes
    Then I should be logged out automatically
    And I should be redirected to login page
    And a message should explain: "Your session has expired for security"

  Scenario: Logout functionality
    Given I am logged in
    When I click the user menu and select "Logout"
    Then I should be logged out immediately
    And I should be redirected to the login page
    And my session data should be cleared
    And browser back button should not return to authenticated pages

  Scenario: Logout from multiple tabs
    Given I am logged in on multiple browser tabs
    When I logout from one tab
    Then all other tabs should also be logged out
    Or when I try to navigate in another tab, I should be redirected to login

  Scenario: Remember Me functionality
    When I check "Remember Me" at login
    And I login successfully
    And I logout
    Then my email should be pre-filled on the next login
    But my password should NOT be saved or auto-filled

  Scenario: Security - Password not visible in URL
    When I log in
    Then my password should NOT appear in the URL
    And the page should use HTTPS (secure connection)
    And no credentials should be logged in console

  Scenario: Account recovery email works
    Given I forgot my password
    When I reset my password and set a new one
    And I receive recovery email
    Then email should have a valid token link
    When I click the link
    Then it should take me to a password reset form
    And the link should expire after 24 hours

  Scenario: Login is keyboard accessible
    When I navigate the login form using only Tab key
    Then all form fields should be reachable
    And I should be able to submit using Enter key
    And focus should be visually highlighted
    And error messages should be associated with fields

  Scenario: Login has proper accessibility labels
    When I access the login form with a screen reader
    Then all form fields should have labels
    And error messages should be announced
    And form purpose should be clear
    And links should have descriptive text
