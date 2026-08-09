@regression @creation
Feature: Work Order Creation

  As a manager
  I want to create work orders
  So that they can be tracked and actioned by the team

  Scenario: [TC-001] Submission with only required fields
    Given I am logged in as a manager
    When I create a work order with the following details
      | shortDescription | Test Automation - Required Fields Only |
      | site             | Melbourne General Hospital             |
      | priority         | Critical                                |
    Then the toast message should contain "Work order WO-"
    And the toast message should match "Work order WO-\d{4}-\d+ created!"

  Scenario: [TC-002] Work order appears on table with correct details after creation
    Given the manager has created a work order
    Then the work order table should show the submitted details

  Scenario: [TC-003] Should be able to search the work order ID created
    Given the manager has created a work order
    When the manager searches for the work order
    Then the work order link should be visible

  Scenario: [TC-004] Should open the work order modal upon clicking the work order ID created
    Given the manager has created a work order
    Then the work order text should be visible
    When the manager clicks the work order link
    Then the work order text should be visible
