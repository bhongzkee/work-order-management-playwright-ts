@regression @validation
Feature: Work Order Form Validation

  As a manager
  I want the work order form to enforce required fields
  So that incomplete work orders cannot be submitted

  Background:
    Given I am logged in as a manager

  Scenario: [TC-001] Missing short description required field
    When I attempt to create a work order with the following details
      | site     | Melbourne General Hospital |
      | priority | Critical                   |
    Then the error message "Short Description is required." should be visible
    And the toast message should contain "Work order NOT created!"

  Scenario: [TC-002] Missing site required field
    When I attempt to create a work order with the following details
      | shortDescription | Test Automation - Missing Field |
      | priority         | Critical                        |
    Then the error message "Site is required." should be visible
    And the toast message should contain "Work order NOT created!"

  Scenario: [TC-003] Missing priority required field
    When I attempt to create a work order with the following details
      | shortDescription | Test Automation - Missing Field |
      | site             | Melbourne General Hospital      |
    Then the error message "Priority is required." should be visible
    And the toast message should contain "Work order NOT created!"

  Scenario: [TC-004] Missing all required fields
    When I attempt to create a work order with no details
    Then the error message "Short Description is required." should be visible
    And the error message "Site is required." should be visible
    And the error message "Priority is required." should be visible
    And the toast message should contain "Work order NOT created!"
