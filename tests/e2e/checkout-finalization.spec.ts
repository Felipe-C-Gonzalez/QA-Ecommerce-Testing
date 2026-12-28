import { test, expect } from '@playwright/test';
import { LoginPage } from './pages/LoginPage';
import { ProductsPage } from './pages/ProductsPage';
import { CartPage } from './pages/CartPage';
import { CheckoutPage } from './pages/CheckoutPage';
import { CheckoutOverviewPage } from './pages/CheckoutOverviewPage';

let loginPage: LoginPage;
let productsPage: ProductsPage;
let cartPage: CartPage;
let checkoutPage: CheckoutPage;
let checkoutOverviewPage: CheckoutOverviewPage;

function convertToCents(price: string): number {
  const value = price.match(/\d+\.\d{2}/);

  if (!value) throw new Error(`Valor monetário inválido: ${price}`);
  return Math.round(Number(value[0]) * 100);
}

test.beforeEach(async ({ page }) => {
  loginPage = new LoginPage(page);
  productsPage = new ProductsPage(page);
  cartPage = new CartPage(page);
  checkoutPage = new CheckoutPage(page);
  checkoutOverviewPage = new CheckoutOverviewPage(page);

  await loginPage.openPage();
  await loginPage.performLogin('standard_user', 'secret_sauce');
});

test('CT-040 - Finalizar a compra', async ({ page }) => {
  await productsPage.addProductToCart('Sauce Labs Backpack');
  await productsPage.goToCart();
  await cartPage.goToCheckout();
  await checkoutPage.fillCheckoutInformation('Joao', 'Testes', '31000000');
  await checkoutOverviewPage.goToFinish();
  await expect(page.getByText('Checkout: Complete!', { exact: true })).toBeVisible();
  await expect(page).toHaveURL('https://www.saucedemo.com/checkout-complete.html');
});

test('CT-049 - Validar o cálculo do total da compra', async () => {
  await productsPage.addProductToCart('Sauce Labs Backpack');
  await productsPage.addProductToCart('Sauce Labs Bolt T-Shirt');
  await productsPage.goToCart();
  await cartPage.goToCheckout();
  await checkoutPage.fillCheckoutInformation('Joao', 'Testes', '31000000');
  await expect(checkoutOverviewPage.getItemTotal()).toBeVisible();
  await expect(checkoutOverviewPage.getTax()).toBeVisible();
  await expect(checkoutOverviewPage.getTotal()).toBeVisible();

  const backpackPrice = await checkoutOverviewPage
    .getProductPrice('Sauce Labs Backpack')
    .textContent();

  const tShirtPrice = await checkoutOverviewPage
    .getProductPrice('Sauce Labs Bolt T-Shirt')
    .textContent();

  const backpackPriceCents = convertToCents(backpackPrice!);
  const tShirtPriceCents = convertToCents(tShirtPrice!);
  const expectedItemTotal = backpackPriceCents + tShirtPriceCents;

  const itemTotalText = await checkoutOverviewPage.getItemTotal().textContent();
  const actualItemTotal = convertToCents(itemTotalText!);

  expect(actualItemTotal).toBe(expectedItemTotal);

  const taxText = await checkoutOverviewPage.getTax().textContent();
  const taxCents = convertToCents(taxText!);
  const expectedTotal = actualItemTotal + taxCents;

  const totalText = await checkoutOverviewPage.getTotal().textContent();
  const actualTotal = convertToCents(totalText!);
  expect(actualTotal).toBe(expectedTotal);
});
