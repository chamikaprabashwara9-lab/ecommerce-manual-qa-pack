# Test Plan — SauceDemo E-Commerce Web App

- **Target Application:** https://www.saucedemo.com/
- **Tester:** Chamika P. Jayasooriya
- **Date:** 2026-12-22
- **Environment:** Google Chrome, Windows 11
- **Repository:** `ecommerce-manual-qa-pack`

---

## 1. Objective
Verify core end-to-end manual QA workflows on SauceDemo (Swag Labs) — from authentication and catalog browsing to cart management, checkout totals, and order completion — while documenting defects and schema-level SQL validation checks.

## 2. Scope (In Scope)
- **Authentication:** Login flows for `standard_user`, `locked_out_user`, `problem_user`, `performance_glitch_user`, `error_user`, and `visual_user`
- **Catalog & Navigation:** Product listing (`/inventory.html`), item details, sorting (`Name (A to Z)`, etc.), and side menu navigation
- **Cart Management:** Adding/removing items, `Add to cart` / `Remove` button state changes, and cart badge count updates
- **Checkout Flow:** Customer information (`/checkout-step-one.html`), order overview (`/checkout-step-two.html`), and order confirmation (`/checkout-complete.html`)
- **Price Calculation:** Item subtotal, tax calculation, and final order total verification

## 3. Out of Scope
- Live payment gateway processing and real card charges
- Email or SMS order confirmation delivery
- Performance, load, stress, or security/penetration testing
- Backend server/database administration (no live DB access on the demo app)
- Backend export verification for the order completion PDF action (`Generate PDF order`)

## 4. Risks & Mitigations
- **Intentional Demo Defects:** Accounts such as `error_user`, `problem_user`, and `visual_user` can trigger expected UI or action mismatches; tag them clearly instead of treating them as environment outages.
- **No Direct Database Access:** SQL checks are authored against a representative e-commerce schema for portfolio validation.
- **Session & State Resets:** Reloading or switching accounts can reset active cart or checkout state.

## 5. Tools & Deliverables
- **Browser & Inspection:** Google Chrome (manual flows, UI checks, DevTools)
- **Defect Tracking Workflow:** Jira-style bug logging with screenshots (`screenshots/`)
- **Version Control:** Git & GitHub
- **Pack Files:**
  - `01-Test-Plan.md`
  - `02-Test-Cases.csv`
  - `03-Bug-Report-Log.md`
  - `04-SQL-Validation-Queries.sql`
