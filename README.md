# End-to-End Manual QA Pack — SauceDemo E-Commerce Web App

Practical manual Quality Assurance portfolio pack created from live browser execution on [SauceDemo](https://www.saucedemo.com/) (Swag Labs).

- **Author:** Chamika P. Jayasooriya
- **Execution Date:** 2026-12-22
- **Environment:** Google Chrome, Windows 11
- **Repository:** `ecommerce-manual-qa-pack`

## Pack Contents

| File | Purpose | Summary |
| :--- | :--- | :--- |
| `01-Test-Plan.md` | Test Strategy & Scope | Covers auth, catalog, cart, checkout flows, out-of-scope items, and demo-defect risks |
| `02-Test-Cases.csv` | Execution Matrix | `TC-01`–`TC-07` using Equivalence Partitioning (EP) and Boundary Value Analysis (BVA) |
| `03-Bug-Report-Log.md` | Defect Tracking | Logs `BUG-001` (login error banner padding) and `BUG-002` (postal code boundary check) |
| `04-SQL-Validation-Queries.sql` | Data Integrity Checks | 6 representative SQL queries for users, cart counts, 8% tax/total math, and order fields |

## Latest Execution Snapshot

- **Passed:** `TC-01` (login), `TC-02` (invalid password), `TC-03` (locked-out user), `TC-04` (single item add), `TC-05` (add all 6 items, remove 1 -> badge `5`), `TC-06` (empty first name validation), `TC-07` (1-char and 100-char postal code boundary checks verified)
- **Open / Logged Defects:** `BUG-001` (Low — login error banner padding)
- **Verified / Closed Notes:** `BUG-002` (postal code boundary check completed)

## Notes

- SauceDemo does not expose a live database, so the SQL checks in `04-SQL-Validation-Queries.sql` are authored against a representative e-commerce schema for portfolio validation.
- Intentional demo accounts (`problem_user`, `error_user`, `visual_user`, `performance_glitch_user`) are scoped separately from standard regression runs.
