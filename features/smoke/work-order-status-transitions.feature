@smoke
Feature: Work Order Status Workflow

  As a manager
  I want to move a work order through its status workflow
  So that its progress is accurately tracked

  Background:
    Given the manager has created a work order
    When the manager searches for the work order

  Scenario: [TC-001] Manager cancels a work order
    When the manager cancels the work order with reason "Test cancel by manager"
    Then the toast message should match "Work order WO-\d{4}-\d+ cancelled"
    And the work order status column should show "Cancelled"

  Scenario: [TC-002] Manager delays a work order
    When the manager delays the work order
    Then the toast message should match "Work order WO-\d{4}-\d+ moved to Delayed"
    And the work order status column should show "Delayed"

  Scenario: [TC-012] Cascading dropdown options follow the workflow
    When the manager moves the work order to status "Under Consideration"
    Then the status dropdown should only offer options "Pending Quote"
    When the manager moves the work order to status "Pending Quote"
    Then the status dropdown should only offer options "Scheduled"
    When the manager moves the work order to status "Scheduled"
    Then the status dropdown should only offer options "Work In Progress"
    When the manager moves the work order to status "Work In Progress"
    Then the status dropdown should only offer options "Completed, Delayed"
    When the manager moves the work order to status "Delayed"
    Then the status dropdown should only offer options "Work In Progress"
    When the manager moves the work order to status "Work In Progress"
    Then the status dropdown should only offer options "Completed, Delayed"
    When the manager moves the work order to status "Completed"

  Scenario: [TC-003][TC-004][TC-005][TC-006][TC-007] Full work order status workflow
    When the manager moves the work order to status "Under Consideration"
    Then the toast message should match "Work order WO-\d{4}-\d+ moved to Under Consideration"
    And the work order status column should show "Under Consideration"
    When the manager moves the work order to status "Pending Quote"
    Then the toast message should match "Work order WO-\d{4}-\d+ moved to Pending Quote"
    And the work order status column should show "Pending Quote"
    When the manager moves the work order to status "Scheduled"
    Then the toast message should match "Work order WO-\d{4}-\d+ moved to Scheduled"
    And the work order status column should show "Scheduled"
    When the manager moves the work order to status "Work In Progress"
    Then the toast message should match "Work order WO-\d{4}-\d+ moved to Work In Progress"
    And the work order status column should show "Work In Progress"
    When the manager completes the work order with reason "Test completion by manager"
    Then the toast message should match "Work order WO-\d{4}-\d+ moved to Completed"
    And the work order status column should show "Completed"
