# Test Plan - SauceDemo E-Commerce Manual QA Pack

## 1. Objective
Validate end-to-end functional flows on SauceDemo (login, catalog, cart, checkout), log Jira defects, and define SQL validation checks.

## 2. Scope
- Login (valid, invalid, locked user, empty fields, logout)
- Catalog (list, sorting, item details)
- Cart (add/remove items, badge count)
- Checkout (info form with BVA/EP, summary, completion)

## 3. Out of Scope
- Real payments, load/performance testing, security/penetration testing, admin panel.

## 4. Tools
- Browser: Chrome / Edge
- Bug Tracking: Jira (screenshots in screenshots/)
- DB Check: SQL queries (04-SQL-Validation-Queries.sql)
- Repo: Git & GitHub
