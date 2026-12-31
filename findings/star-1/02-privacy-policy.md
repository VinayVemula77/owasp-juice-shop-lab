# 02 — Privacy Policy (application exploration)

- **Challenge:** Privacy Policy
- **Category:** Miscellaneous
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## What this challenge teaches

This is a tutorial-level challenge, not a vulnerability. It teaches
basic application exploration: before testing anything, map the
application — footer links, legal pages, and routes that are not in
the main navigation. Recon always comes before exploitation.

## How it was solved

1. Explored the application and checked the Score Board, where the
   challenge is listed under Miscellaneous: "Read our privacy
   policy."
2. Opened the privacy policy page:
   `http://127.0.0.1:3000/#/privacy-security/privacy-policy`
3. Juice Shop marked the challenge as solved.

## Evidence

- URL: `http://127.0.0.1:3000/#/privacy-security/privacy-policy`
- Result: Privacy Policy page loads; challenge shows as solved on
  the Score Board.

## Notes

Legal and policy pages are worth reading during recon of any real
application: they often reveal company details, third-party services
in use, data-handling practices, and sometimes internal contact
information that helps scope further testing.
