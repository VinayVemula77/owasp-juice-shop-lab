# 17 — View Basket (IDOR)

- **Challenge:** View Basket
- **Category:** Broken Access Control
- **Difficulty:** 2 stars
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

Each shopping basket is referenced by a numeric ID (`bid`) stored
in the browser's session storage. The server returns whichever
basket ID is requested without checking that it belongs to the
logged-in user. Changing the ID exposes another user's basket —
a classic IDOR (Insecure Direct Object Reference).

## How it was found

1. Logged in as a normal user, added a product, and opened the
   basket page (`/#/basket`).
2. In the DevTools console, read the current basket ID:

   ```
   sessionStorage.getItem('bid')
   ```

3. Changed it to another user's basket ID:

   ```
   sessionStorage.setItem('bid','1')
   ```

   (Some IDs return an empty basket and a UI error; trying other
   IDs such as 2, 3, ... reaches a basket with products.)
4. Refreshed the page. Another user's basket contents were shown
   and Juice Shop reported: "You successfully solved a challenge:
   View Basket".

## Evidence

- Changed value: `bid` in session storage, from own basket ID to
  another user's
- Result: Other user's basket displayed; challenge solved
  notification received.

## Impact

IDOR lets any authenticated user read (and often modify) other
users' data by guessing sequential IDs: baskets, orders, invoices,
profiles, documents. It is one of the most common real-world
broken access control flaws.

## Remediation

- On the server, verify the requested object belongs to the
  authenticated user before returning it (ownership check on every
  request).
- Do not trust IDs supplied by the client; derive the user's
  basket from the session/token where possible.
- Unguessable IDs (UUIDs) are defence in depth, not a substitute
  for authorization checks.
