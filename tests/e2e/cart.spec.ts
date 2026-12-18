import { test, expect } from '@playwright/test';
import { LoginPage } from './pages/LoginPage';
import { ProductsPage } from './pages/ProductsPage';
import { CartPage } from './pages/CartPage';

let loginPage: LoginPage;
let productsPage: ProductsPage;
let cartPage: CartPage;

test.beforeEach(async ({ page }) => {
  loginPage = new LoginPage(page);
  productsPage = new ProductsPage(page);
  cartPage = new CartPage(page);

  await loginPage.openPage();
  await loginPage.performLogin('standard_user', 'secret_sauce');
});

test('CT-025 - Manter produto no carrinho após atualizar a página', async ({ page }) => {
  await productsPage.addProductToCart('Sauce Labs Backpack');
  await productsPage.goToCart();
  await expect(page).toHaveURL('https://www.saucedemo.com/cart.html');
  await expect(cartPage.getCartItem('Sauce Labs Backpack')).toBeVisible();
  await page.reload();
  await expect(cartPage.getCartItem('Sauce Labs Backpack')).toBeVisible();
});

test('CT-027 - Adicionar dois produtos diferentes ao carrinho', async () => {
  await productsPage.addProductToCart('Sauce Labs Backpack');
  await productsPage.addProductToCart('Sauce Labs Bolt T-Shirt');
  await expect(productsPage.getCartBadge()).toBeVisible();
  await expect(productsPage.getCartBadge()).toHaveText('2');
  await productsPage.goToCart();
  await expect(cartPage.getCartItem('Sauce Labs Backpack')).toBeVisible();
  await expect(cartPage.getCartItem('Sauce Labs Bolt T-Shirt')).toBeVisible();
});

test('CT-028 - Remover um produto do carrinho mantendo os demais', async () => {
  await productsPage.addProductToCart('Sauce Labs Backpack');
  await productsPage.addProductToCart('Sauce Labs Bolt T-Shirt');
  await productsPage.goToCart();
  await cartPage.removeProductFromCart('Sauce Labs Bolt T-Shirt');
  await expect(cartPage.getCartBadge()).toHaveText('1');
  await expect(cartPage.getCartItem('Sauce Labs Bolt T-Shirt')).toBeHidden();
  await expect(cartPage.getCartItem('Sauce Labs Backpack')).toBeVisible();
});
