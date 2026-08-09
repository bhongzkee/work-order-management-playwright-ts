import { Browser } from '@playwright/test';
import { test as base, createBdd } from 'playwright-bdd';
import { createRoleFixture, RoleFixture } from '../src/fixtures/roles.fixture';
import { WorkOrderOptions } from '../src/pages/createWorkOrderPage';

/**
 * Mutable "world" object shared between BDD steps within a single scenario.
 * Populated by the "Given I am logged in as ..." steps and read/updated by
 * subsequent When/Then steps.
 */
export type World = Partial<RoleFixture> & {
  workOrderId?: string;
  submittedData?: WorkOrderOptions;
};

type BddFixtures = {
  world: World;
};

export const test = base.extend<BddFixtures>({
  world: async ({ browser }, use) => {
    const world: World = {};
    await use(world);
    if (world.page) await world.page.context().close();
  },
});

export const { Given, When, Then } = createBdd(test);

/**
 * Logs in as the given role and populates the shared world with page objects.
 * Used by the "I am logged in as ..." Given steps.
 */
export async function loginAs(world: World, browser: Browser, role: string): Promise<void> {
  const { fixture } = await createRoleFixture(browser, role);
  Object.assign(world, fixture);
}
