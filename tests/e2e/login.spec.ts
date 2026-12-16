import { test, expect } from '@playwright/test';
import { LoginPage } from './pages/LoginPage';

let loginPage: LoginPage;

test.beforeEach(async ({ page }) => {
  loginPage = new LoginPage(page);
  await loginPage.openPage();
});

test('CT-001 - Login com credenciais válidas', async ({ page }) => {
  await loginPage.performLogin('standard_user', 'secret_sauce');
  await expect(page).toHaveURL('https://www.saucedemo.com/inventory.html');
  await expect(page.getByText('Products')).toBeVisible();
  await expect(page.locator('.inventory_list')).toBeVisible();
});
