import { Locator, Page } from '@playwright/test';

export class CheckoutOverviewPage {
  private readonly itemTotal: Locator;
  private readonly tax: Locator;
  private readonly total: Locator;
  private readonly orderItems: Locator;
  private readonly finishButton: Locator;

  constructor(page: Page) {
    this.itemTotal = page.locator('[data-test="subtotal-label"]');
    this.tax = page.locator('[data-test="tax-label"]');
    this.total = page.locator('[data-test="total-label"]');
    this.orderItems = page.locator('.cart_item');
    this.finishButton = page.locator('[data-test="finish"]');
  }

  getItemTotal(): Locator {
    return this.itemTotal;
  }

  getTax(): Locator {
    return this.tax;
  }

  getTotal(): Locator {
    return this.total;
  }

  getOrderItem(productName: string): Locator {
    return this.orderItems.filter({ hasText: productName });
  }

  getProductPrice(productName: string): Locator {
    const orderItems = this.getOrderItem(productName);
    return orderItems.locator('.inventory_item_price');
  }

  async goToFinish(): Promise<void> {
    await this.finishButton.click();
  }
}
