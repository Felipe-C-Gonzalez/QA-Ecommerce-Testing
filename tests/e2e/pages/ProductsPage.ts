import { Locator, Page } from '@playwright/test';

export class ProductsPage {
  private readonly productCards: Locator;
  private readonly cartBadge: Locator;
  private readonly cartLink: Locator;

  constructor(page: Page) {
    this.productCards = page.locator('.inventory_item');
    this.cartBadge = page.locator('.shopping_cart_badge');
    this.cartLink = page.locator('.shopping_cart_link');
  }

  getCartBadge(): Locator {
    return this.cartBadge;
  }

  getProductButton(productName: string): Locator {
    const productCard = this.productCards.filter({
      hasText: productName,
    });

    return productCard.locator('button');
  }

  async addProductToCart(productName: string): Promise<void> {
    const productCard = this.productCards.filter({
      hasText: productName,
    });

    await productCard
      .getByRole('button', {
        name: 'Add to cart',
        exact: true,
      })
      .click();
  }

  async removeProductFromCart(productName: string): Promise<void> {
    const productCard = this.productCards.filter({
      hasText: productName,
    });

    await productCard
      .getByRole('button', {
        name: 'Remove',
        exact: true,
      })
      .click();
  }

  async goToCart(): Promise<void> {
    await this.cartLink.click();
  }
}
