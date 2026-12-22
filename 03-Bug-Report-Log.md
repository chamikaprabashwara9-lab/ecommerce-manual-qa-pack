# Bug Report Log — SauceDemo Manual QA Pack

- **Target:** https://www.saucedemo.com/
- **Environment:** Google Chrome, Windows 11
- **Date:** 2026-12-22
- **Reporter:** Chamika P. Jayasooriya

---

## BUG-001: Login error banner vertical padding clips text slightly
- **Severity:** Low
- **Priority:** Low
- **Module:** Authentication (Login)
- **Status:** Open (Observed on demo app)
- **Related Test Case:** TC-02
- **Steps to Reproduce:**
  1. Open `https://www.saucedemo.com/`.
  2. Enter username `standard_user` and an invalid password.
  3. Click **Login**.
- **Expected Result:** Error message is displayed inside the red alert container with comfortable top/bottom padding.
- **Actual Result:** `"Epic sadface: Username and password do not match any user in this service"` sits very close to the top/bottom edges of the error box.
- **Environment Notes:** Verified in Google Chrome on Windows 11.

---

## BUG-002: Postal code boundary check (1-char vs 100-char)
- **Severity:** Minor
- **Priority:** Low
- **Module:** Checkout (`checkout-step-one.html`)
- **Status:** Verified / Closed (No blocker observed)
- **Related Test Case:** TC-07
- **Steps to Reproduce:**
  1. Add item(s) to cart and proceed to **Checkout: Your Information**.
  2. Enter First Name `Chamika`, Last Name `Jayasooriya`, and test 1-character (`1`) and 100-character postal code inputs.
  3. Click **Continue** and complete checkout.
- **Expected Result:** Both boundary inputs are verified for validation behavior and UI layout stability.
- **Actual Result:** Completed checkout flow without blocking errors or layout breakage in Chrome.
- **Environment Notes:** Verified in Google Chrome on Windows 11.
