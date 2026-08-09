# Automated Testing Framework – Work Order Management

## Overview

The framework is built using **Playwright** + **[playwright-bdd](https://vitalets.github.io/playwright-bdd/)**, so test scenarios are written as **Gherkin `.feature` files** and executed by the Playwright test runner. It follows a **fixture-based architecture** to improve **reusability**, **maintainability**, and **scalability**, while keeping Playwright's native parallelism, tracing, and reporting.

---

## Architecture & Design

### BDD Layer (Cucumber / Gherkin via playwright-bdd)
- `features/` contains Gherkin scenarios grouped by suite (`smoke/`, `regression/`)
- `steps/` contains the TypeScript step definitions (`Given`/`When`/`Then`) that call into the same page objects/components used everywhere else
- `steps/world.ts` defines a shared, per-scenario `world` fixture (page objects, `workOrderId`, `submittedData`) that steps read/write as the scenario progresses — the BDD equivalent of Cucumber's `World`
- `npx bddgen` compiles the `.feature` files + step definitions into runnable Playwright spec files (in `.features-gen/`, gitignored) before `playwright test` runs them
- Scenarios are tagged (`@smoke`, `@regression`, `@validation`, `@creation`, `@role-access`, role tags) for selective execution

### Fixture-Based Architecture
- Role-based setup (`manager`, `worker`, `coordinator`, etc.) via `createRoleFixture`
- Avoids repeated login/role setup in each test
- Improves **reusability** and **test isolation**
- Reused directly by BDD steps so both layers share one source of truth for logging in as a role

### Page Object Model (POM) + Components
- `pages/` handle **page-specific actions**
- `components/` encapsulate **reusable UI behavior and assertions**
- Helps **separate concerns** and makes framework scalable

### Core Utilities
- `core/` contains **shared actions and assertions**
- Reduces duplication and keeps tests clean

### Constants & Locators
- Centralized dropdown options, locators, and static values
- Makes it easier to **update UI changes** without touching tests

### Test Naming & Traceability
- Every test has a **unique Test Case ID** `[TC-XXX]`
- Supports **traceability**, **execution reporting**, and **defect linking**

### Dynamic Test Data
- Randomized test data ensures uniqueness
- Avoids conflicts during parallel execution

### Using `test.step` and Logging
- **Step-wise execution** improves **readability**, **debugging**, and **reporting**.
- Each **logical action** within a test can be wrapped in `test.step`:
- Console logging within class methods provides visibility into test flow:
```ts
  async clickOnButton(buttonName: string): Promise<void> {
    await test.step(`Click On Button: "${buttonName}"`, async () => {
      const locatorElement = this.page.locator(CommonLocators.buttonLocator(buttonName));
      expect(locatorElement.first(), `The button "${buttonName}" is NOT visible`).toBeVisible();
      await locatorElement.first().click();
      console.log(`The button "${buttonName}" clicked`);
    });
  }
```
- This combination ensures each test is self-descriptive and easy to debug, especially for failing tests or flaky scenarios.

---

## Code Quality & Best Practices

### Key Features
- Fixture-based isolation prevents test interference. Each test gets its own setup and context.
- Page Object Model and component pattern improve maintainability
- Randomized test data ensures uniqueness
- Step-wise assertions improve readability and debugging (test.step)
- Console logging inside class methods improves traceability
- Test Case IDs improve traceability
- Parallel Execution Ready
- JSDoc usage in all class methods

---

## Folder Structure

```
work-order-tests/
│
├─ src/
│   ├─ pages/           # Page Objects
│   ├─ components/      # Reusable UI components
│   ├─ core/            # Shared actions & assertions
│   ├─ fixtures/        # Role / Work Order setup
│   ├─ constants/       # Dropdowns, statuses, etc.
│   ├─ utils/           # Helper functions
│   └─ locators/        # Common selectors
│
├─ features/            # Gherkin .feature files (BDD scenarios)
│   ├─ smoke/
│   └─ regression/
├─ steps/               # Cucumber-style step definitions (Given/When/Then)
├─ .github/workflows/   # CI pipeline (GitHub Actions)
├─ playwright.config.ts
├─ tsconfig.json
├─ package.json
└─ README.md
```

---

## Test Coverage

- **Role-Based Testing:** Validates access permissions for Manager, Worker, Supplier, Coordinator, Stakeholder
- **Status Workflow Testing:** Covers full cycle `New Request → Under Consideration → Pending Quote → Scheduled → Work In Progress → Completed`. Additional statuses: `Cancelled`, `Delayed`
- **Table Validation:** Checks Work Order ID, Status, Priority, Description, Location
- **Cascading Dropdown Validation:** Verifies dropdown options based on current status
- **Negative Field Validation:** Ensures required fields validation, proper error message display, and blocked submissions

---

## Test Structure & Naming Convention

- Test Case ID format: `[TC-XXX] Scenario Description` in the Gherkin `Scenario:` title
- Enables traceability, execution reporting, and requirement mapping
- Example: `Scenario: [TC-001] Manager cancels a work order`

---

## Example Test

**Feature file** ([features/smoke/work-order-status-transitions.feature](features/smoke/work-order-status-transitions.feature)):
```gherkin
@smoke
Feature: Work Order Status Workflow

  Background:
    Given the manager has created a work order
    When the manager searches for the work order

  Scenario: [TC-001] Manager cancels a work order
    When the manager cancels the work order with reason "Test cancel by manager"
    Then the toast message should match "Work order WO-\d{4}-\d+ cancelled"
    And the work order status column should show "Cancelled"
```

**Step definition** ([steps/work-order-actions.steps.ts](steps/work-order-actions.steps.ts)):
```ts
When('the manager cancels the work order with reason {string}', async ({ world }, reason: string) => {
  await world.workOrderPage!.cancelWorkOrder(reason);
});

Then('the work order status column should show {string}', async ({ world }, status: string) => {
  await world.assertions!.assertTableCellValue(world.workOrderId!, 'Status', status);
});
```

---

## Setup Instructions

1. **Clone Repository**

```bash
git clone <repo-url>
cd work-order-tests
```

2. **Install Dependencies**

```bash
npm install
```

3. **Install Playwright**

```bash
npx playwright install
```

4. **Run Tests**
- Note: NO need to run the app server manually
- This first generates Playwright spec files from the `.feature` files (`bddgen`), then runs them

```bash
npm test
```

5. **Run a Subset by Tag**

```bash
npm run test:smoke        # scenarios tagged @smoke
npm run test:regression   # scenarios tagged @regression
```

6. **Run a Specific Feature File**

```bash
npx bddgen && npx playwright test work-order-status-transitions.feature
```

---

## Reporting

Three reporters run on every `npm test`:

| Reporter | Output | Command to view |
|---|---|---|
| Playwright HTML | `playwright-report/` | `npm run test:report` |
| Cucumber HTML/JSON | `cucumber-report/` | open `cucumber-report/index.html` |
| Allure results | `allure-results/` | `npm run allure:generate && npm run allure:open` |

Allure report generation requires Java (used by `allure-commandline`). In CI, the Allure report is built and uploaded automatically without needing Java locally.

---

## Continuous Integration

[.github/workflows/playwright.yml](.github/workflows/playwright.yml) runs on every push/PR to `main`/`master`:
- Installs dependencies and Chromium
- Runs `npm test` (`bddgen` + `playwright test`), with `retries: 2` and headless mode on CI
- Uploads the Playwright report, Cucumber report, Allure results, and a generated Allure HTML report as build artifacts

---

## Test Execution Summary

- 11 Passed  
- 5 Failed  
- Duration: 15.3s

### Failed Tests

#### `features/regression/create-order-form-validation.feature`
#### **Bug 1: Toast message "Work order created!" is displayed even has form error upon submittion**
- [TC-001] - Missing short description required field
- [TC-002] - Missing site required field
- [TC-003] - Missing priority required field
- [TC-004] - Missing all required fields

#### `features/smoke/work-order-status-transitions.feature`
#### **Bug 2: Cascading dropdown options incorrect during work order status transitions from "Under Consideration" to "Pending Quote"**
- [TC-012] - Cascading dropdown options follow the workflow





