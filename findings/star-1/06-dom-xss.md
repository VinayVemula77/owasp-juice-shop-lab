# 06 — DOM XSS (search field)

- **Challenge:** DOM XSS
- **Category:** Cross-Site Scripting (XSS)
- **Difficulty:** 1 star
- **Status:** Solved (31 Dec 2026)
- **Target:** Local Juice Shop container only (`http://127.0.0.1:3000`)

## Vulnerability

The product search field reflects user input into the page DOM
without proper sanitisation. An attacker can inject HTML/JavaScript
through the search term and have it execute in the victim's browser.
This is DOM-based XSS: the payload is processed by client-side
JavaScript rather than being stored on the server.

## How it was found

1. Tested the search box with normal text and observed the search
   term reflected back on the results page ("search results for
   ...").
2. Injected an HTML payload into the search field:

   ```
   <iframe src="javascript:alert(`xss`)">
   ```

3. The injected iframe executed and an `xss` alert box appeared,
   proving script execution in the page context. Juice Shop marked
   the challenge as solved.

## Evidence

- Input: `<iframe src="javascript:alert(\`xss\`)">` in the search field
- Result: JavaScript alert executed in the browser; challenge
  shows as solved on the Score Board.

## Impact

XSS lets an attacker run arbitrary JavaScript in a victim's
browser in the context of the vulnerable site: stealing session
tokens, performing actions as the victim, defacing the page, or
redirecting to phishing pages.

## Remediation

- Encode/sanitise all user input before inserting it into the DOM;
  use framework-safe bindings (Angular escapes interpolation by
  default — avoid bypassing it with raw HTML sinks).
- Apply a strict Content Security Policy (CSP) as defence in depth.
- Validate input on the server as well; never trust client-side
  checks alone.
