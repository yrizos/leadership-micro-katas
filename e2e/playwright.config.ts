import { defineConfig, devices } from "@playwright/test";

const url = "http://127.0.0.1:4173";

export default defineConfig({
  testDir: "tests",
  use: { baseURL: url },
  projects: [{ name: "chromium", use: { ...devices["Desktop Chrome"] } }],
  webServer: {
    command: "python3 -m http.server 4173 --bind 127.0.0.1 --directory ../site/public",
    url,
  },
});
