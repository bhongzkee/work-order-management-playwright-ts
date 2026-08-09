@regression @role-access
Feature: Work Order Form Role Access

  As different roles in the system
  I want role-based access to the work order creation form
  So that only authorized roles can create work orders

  @worker
  Scenario: [TC-001] Worker cannot access the work order form
    Given I am logged in as a worker
    Then the "Create New" tab should not be visible

  @supplier
  Scenario: [TC-002] Supplier cannot access the work order form
    Given I am logged in as a supplier
    Then the "Create New" tab should not be visible

  @coordinator
  Scenario: [TC-003] Coordinator can create a work order
    Given I am logged in as a coordinator
    When I create a work order with the following details
      | shortDescription | Test Automation - Required Fields Only |
      | site             | Melbourne General Hospital             |
      | priority         | Critical                                |
    Then the toast message should match "Work order WO-\d{4}-\d+ created!"

  @stakeholder
  Scenario: [TC-004] Stakeholder can create a work order
    Given I am logged in as a stakeholder
    When I create a work order with the following details
      | shortDescription | Test Automation - Required Fields Only |
      | site             | Melbourne General Hospital             |
      | priority         | Critical                                |
    Then the toast message should match "Work order WO-\d{4}-\d+ created!"
