import { Then } from './world';

Then('the toast message should match {string}', async ({ world }, pattern: string) => {
  await world.assertions!.assertToastMessage(new RegExp(pattern));
});

Then('the toast message should contain {string}', async ({ world }, text: string) => {
  await world.assertions!.assertToastMessage(text);
});

Then('the error message {string} should be visible', async ({ world }, message: string) => {
  await world.assertions!.assertErrorMessageVisible(message);
});

Then('the {string} tab should not be visible', async ({ world }, tabName: string) => {
  await world.assertions!.assertTabNotVisible(tabName);
});
