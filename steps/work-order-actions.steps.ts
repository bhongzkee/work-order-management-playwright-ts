import { When, Then } from './world';

When('the manager cancels the work order with reason {string}', async ({ world }, reason: string) => {
  await world.workOrderPage!.cancelWorkOrder(reason);
});

When('the manager delays the work order', async ({ world }) => {
  await world.workOrderPage!.delayWorkOrder(world.workOrderId!);
});

When('the manager moves the work order to status {string}', async ({ world }, status: string) => {
  await world.workOrderPage!.moveStatus(world.workOrderId!, status);
});

When('the manager completes the work order with reason {string}', async ({ world }, reason: string) => {
  await world.modal!.inputOnDialog(reason);
  await world.workOrderPage!.moveStatus(world.workOrderId!, 'Completed');
});

Then('the status dropdown should only offer options {string}', async ({ world }, options: string) => {
  const expectedOptions = options.split(',').map(o => o.trim());
  await world.assertions!.assertDropdownOnlyOptions(world.workOrderId!, expectedOptions);
});

Then('the work order status column should show {string}', async ({ world }, status: string) => {
  await world.assertions!.assertTableCellValue(world.workOrderId!, 'Status', status);
});
