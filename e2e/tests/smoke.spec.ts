import { expect, type Page, test } from "@playwright/test";

function watchErrors(page: Page): string[] {
  const errors: string[] = [];
  page.on("console", (message) => {
    if (message.type() === "error") errors.push(message.text());
  });
  page.on("pageerror", (error) => errors.push(error.message));
  return errors;
}

for (const path of ["/", "/about/", "/rationale/"]) {
  test(`${path} loads without errors`, async ({ page }) => {
    const errors = watchErrors(page);
    const response = await page.goto(path);
    expect(response?.status()).toBe(200);
    expect(errors).toEqual([]);
  });
}

test("every kata linked from the homepage loads without errors", async ({ page }) => {
  const errors = watchErrors(page);
  await page.goto("/");
  const links = await page
    .locator("td.kata-title a")
    .evaluateAll((anchors) => anchors.map((anchor) => anchor.getAttribute("href") ?? ""));
  expect(links.length).toBeGreaterThan(0);
  for (const href of links) {
    const response = await page.goto(href);
    expect(response?.status(), href).toBe(200);
  }
  expect(errors).toEqual([]);
});
