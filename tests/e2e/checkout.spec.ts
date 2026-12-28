import { test, expect } from '@playwright/test';
import { LoginPage } from './pages/LoginPage';
import { ProductsPage } from './pages/ProductsPage';
import { CartPage } from './pages/CartPage';
import { CheckoutPage } from './pages/CheckoutPage';

let loginPage: LoginPage;
let productsPage: ProductsPage;
let cartPage: CartPage;
let checkoutPage: CheckoutPage;

test.beforeEach(async ({ page }) => {
  loginPage = new LoginPage(page);
  productsPage = new ProductsPage(page);
  cartPage = new CartPage(page);
  checkoutPage = new CheckoutPage(page);

  await loginPage.openPage();
  await loginPage.performLogin('standard_user', 'secret_sauce');
});

test('CT-031 - Validar mensagem de erro com os campos vazios', async ({ page }) => {
  await productsPage.addProductToCart('Sauce Labs Backpack');
  await productsPage.goToCart();
  await cartPage.goToCheckout();
  await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-one.html');
  await checkoutPage.goToContinue();
  await expect(checkoutPage.getErrorMessage()).toHaveText('Error: First Name is required');
  await expect(checkoutPage.getErrorIcons()).toHaveCount(3);

  for (let i = 0; i < 3; i++) {
    await expect(checkoutPage.getErrorIcons().nth(i)).toBeVisible();
  }
});

test('CT-034 - Continuar checkout com os campos obrigatórios preenchidos', async ({ page }) => {
  await productsPage.addProductToCart('Sauce Labs Backpack');
  await productsPage.goToCart();
  await cartPage.goToCheckout();
  await checkoutPage.fillCheckoutInformation('Joao', 'Testes', '31000000');
  await expect(page.getByText('Checkout: Overview', { exact: true })).toBeVisible();
  await expect(page).toHaveURL('https://www.saucedemo.com/checkout-step-two.html');
});
