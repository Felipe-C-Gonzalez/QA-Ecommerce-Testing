import { Locator, Page } from '@playwright/test';

export class CartPage {
  private readonly cartItems: Locator;
  private readonly cartBadge: Locator;

  constructor(page: Page) {
    this.cartItems = page.locator('.cart_item');
    this.cartBadge = page.locator('.shopping_cart_badge');
  }

  getCartItem(productName: string): Locator {
    return this.cartItems.filter({
      hasText: productName,
    });
  }

  getCartBadge(): Locator {
    return this.cartBadge;
  }

  async removeProductFromCart(productName: string): Promise<void> {
    const cartItem = this.getCartItem(productName);
    await cartItem
      .getByRole('button', {
        name: 'Remove',
        exact: true,
      })
      .click();
  }
}
