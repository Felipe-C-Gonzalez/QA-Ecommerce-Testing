import { Locator, Page } from '@playwright/test';

export class CheckoutPage {
  private readonly firstName: Locator;
  private readonly lastName: Locator;
  private readonly postalCode: Locator;
  private readonly continueButton: Locator;
  private readonly errorMessage: Locator;
  private readonly errorIcons: Locator;

  constructor(page: Page) {
    this.firstName = page.locator('[data-test="firstName"]');
    this.lastName = page.locator('[data-test="lastName"]');
    this.postalCode = page.locator('[data-test="postalCode"]');
    this.continueButton = page.locator('[data-test="continue"]');
    this.errorMessage = page.locator('[data-test="error"]');
    this.errorIcons = page.locator('svg.error_icon');
  }

  async goToContinue(): Promise<void> {
    await this.continueButton.click();
  }

  getErrorMessage(): Locator {
    return this.errorMessage;
  }

  getErrorIcons(): Locator {
    return this.errorIcons;
  }

  async fillCheckoutInformation(
    firstName: string,
    lastName: string,
    postalCode: string,
  ): Promise<void> {
    await this.firstName.fill(firstName);
    await this.lastName.fill(lastName);
    await this.postalCode.fill(postalCode);
    await this.continueButton.click();
  }
}
