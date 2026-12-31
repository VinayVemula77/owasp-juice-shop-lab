# 10 — Repetitive Registration (client-side validation bypass)

- **Challenge:** Repetitive Registration
- **Category:** Improper Input Validation
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The registration form checks in the browser that `password` and
`passwordRepeat` match, but the server does not enforce the same
check. Anyone who skips the UI and calls the API directly can
register with mismatched (or missing) repeat passwords. Client-side
validation is a usability feature, not a security control.

## How it was found

1. Tried the UI first: changing the password after the repeat field
   was validated now correctly shows "passwords do not match" —
   the front-end check works.
2. Bypassed the UI and sent the registration request directly to
   the API with deliberately different values:

   ```
   curl -X POST http://127.0.0.1:3000/api/Users \
     -H "Content-Type: application/json" \
     -d '{"email":"dry1@test.com","password":"123456",
          "passwordRepeat":"12345",
          "securityQuestion":{"id":1},"securityAnswer":"test"}'
   ```

3. The server created the account despite `password` !=
   `passwordRepeat`, and Juice Shop marked the challenge as solved.

## Evidence

- Request: `POST /api/Users` with mismatched password fields
- Result: User account created; challenge shows as solved on the
  Score Board.

## Impact

Any rule enforced only in the browser can be bypassed with curl,
Burp Suite, or a modified request. The same pattern leads to far
worse bugs when the unchecked field is a price, a quantity, a role,
or an account ID.

## Remediation

- Re-validate every rule on the server, including cross-field
  checks like password confirmation.
- Treat all client input as untrusted; the API must be safe even
  when called without the UI.
