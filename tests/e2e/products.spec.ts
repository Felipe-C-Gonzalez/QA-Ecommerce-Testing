import { test, expect } from '@playwright/test';
import { LoginPage } from './pages/LoginPage';
import { ProductsPage } from './pages/ProductsPage';

let loginPage: LoginPage;
let productsPage: ProductsPage;

test.beforeEach(async ({ page }) => {
  loginPage = new LoginPage(page);
  productsPage = new ProductsPage(page);

  await loginPage.openPage();
  await loginPage.performLogin('standard_user', 'secret_sauce');
});

test('CT-016 - Adicionar produto ao carrinho pela listagem', async () => {
  await productsPage.addProductToCart('Sauce Labs Backpack');

  await expect(productsPage.getProductButton('Sauce Labs Backpack')).toHaveText('Remove');

  await expect(productsPage.getCartBadge()).toBeVisible();
  await expect(productsPage.getCartBadge()).toHaveText('1');
});

test('CT-018 - Remover produto do carrinho pela listagem', async () => {
  await productsPage.addProductToCart('Sauce Labs Bike Light');
  await expect(productsPage.getProductButton('Sauce Labs Bike Light')).toHaveText('Remove');
  await productsPage.removeProductFromCart('Sauce Labs Bike Light');
  await expect(productsPage.getProductButton('Sauce Labs Bike Light')).toHaveText('Add to cart');
  await expect(productsPage.getCartBadge()).toBeHidden();
});
