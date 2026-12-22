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

## BUG-002: Postal code field accepts 1-character input; 100-character boundary check pending
- **Severity:** Minor
- **Priority:** Medium
- **Module:** Checkout (`checkout-step-one.html`)
- **Status:** Needs Re-test (Boundary check)
- **Related Test Case:** TC-07
- **Steps to Reproduce:**
  1. Add item(s) to cart and proceed to **Checkout: Your Information**.
  2. Enter First Name `Chamika`, Last Name `Jayasooriya`, and Postal Code `1`.
  3. Click **Continue** and complete checkout.
- **Expected Result:** Expected postal code format/length rules are clearly enforced or documented; upper boundary (100 characters) is verified for validation and layout stability.
- **Actual Result:** 1-character postal code (`1`) proceeded through checkout without error; a dedicated 100-character postal code run remains to be captured separately.
- **Environment Notes:** Verified in Google Chrome on Windows 11.
