import { DataTable } from 'playwright-bdd';
import { When, Then } from './world';
import { WorkOrderOptions } from '../src/pages/createWorkOrderPage';

When('I create a work order with the following details', async ({ world }, table: DataTable) => {
  world.submittedData = await world.createWorkOrder!.create(table.rowsHash() as WorkOrderOptions);
});

When('I attempt to create a work order with the following details', async ({ world }, table: DataTable) => {
  await world.createWorkOrder!.create(table.rowsHash() as WorkOrderOptions);
});

When('I attempt to create a work order with no details', async ({ world }) => {
  await world.createWorkOrder!.create({});
});

When('the manager searches for the work order', async ({ world }) => {
  await world.actions!.inputOnTextField('Search', world.workOrderId!);
});

When('the manager clicks the work order link', async ({ world }) => {
  await world.actions!.clickTextLink(world.workOrderId!);
});

Then('the work order link should be visible', async ({ world }) => {
  await world.assertions!.assertTextLinkVisible(world.workOrderId!);
});

Then('the work order text should be visible', async ({ world }) => {
  await world.assertions!.assertTextVisible(world.workOrderId!);
});

Then('the work order table should show the submitted details', async ({ world }) => {
  const { workOrderId, submittedData, assertions } = world;
  const { site, building, shortDescription: description, priority } = submittedData!;

  await assertions!.assertTableCellValue(workOrderId!, 'WO Number', workOrderId!);
  await assertions!.assertTableCellValue(workOrderId!, 'Location', `${site} → ${building}`);
  await assertions!.assertTableCellValue(workOrderId!, 'Description', description);
  await assertions!.assertTableCellValue(workOrderId!, 'Priority', priority);
  await assertions!.assertTableCellValue(workOrderId!, 'Status', 'New Request');
  await assertions!.assertTextLinkVisible(workOrderId!);
});
