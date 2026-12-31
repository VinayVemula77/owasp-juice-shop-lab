# 14 — Login Admin (SQL injection authentication bypass)

- **Challenge:** Login Admin
- **Category:** Injection
- **Difficulty:** 2 stars
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The login query is built by concatenating user input directly into
a SQL string instead of using parameterised queries. An attacker
can break out of the email string and comment out the password
check, logging in as any user — including the administrator —
without knowing the password.

## How it was found

1. Guessed the administrator email from the shop's naming pattern:
   `admin@juice-sh.op`.
2. On the login page, entered as the email:

   ```
   admin@juice-sh.op'--
   ```

   and any value as the password.
3. The `'` closes the email string in the SQL query and `--`
   comments out the rest of the query, including the password
   comparison. The database returns the admin user row.
4. Logged in as administrator; Juice Shop marked the challenge as
   solved.

## Evidence

- Email input: `admin@juice-sh.op'--`
- Password input: arbitrary (not checked)
- Result: Authenticated session as the administrator account.

## Impact

SQL injection in a login form is a complete authentication bypass.
The same flaw class can also expose, modify, or delete database
contents (user data, password hashes, orders) depending on the
query and database permissions.

## Remediation

- Use parameterised queries / prepared statements everywhere;
  never concatenate user input into SQL.
- Use an ORM safely (bound parameters), and validate input types.
- Run the database account with least privilege, and hash
  passwords with a strong algorithm (bcrypt/argon2) so leaked
  hashes are not directly usable.
