import { Given, loginAs } from './world';

/**
 * Maps the human-friendly role name used in feature files to the actual
 * `#roleSelect` option value used by the application.
 */
const ROLE_VALUES: Record<string, string> = {
  manager: 'manager',
  coordinator: 'coordinator',
  stakeholder: 'stakeholder',
  worker: 'works-user',
  supplier: 'supplier',
};

Given('I am logged in as a {word}', async ({ world, browser }, role: string) => {
  const roleValue = ROLE_VALUES[role];
  if (!roleValue) throw new Error(`Unknown role "${role}". Known roles: ${Object.keys(ROLE_VALUES).join(', ')}`);
  await loginAs(world, browser, roleValue);
});

Given('the manager has created a work order', async ({ world, browser }) => {
  await loginAs(world, browser, ROLE_VALUES.manager);

  const submittedData = await world.createWorkOrder!.createWithDefaults({});
  const toastMessage = await world.actions!.getWorkOrderToastMessage();

  if (!toastMessage?.workOrder) {
    throw new Error('Failed to retrieve work order ID from toast.');
  }

  world.workOrderId = toastMessage.workOrder;
  world.submittedData = submittedData;
});
