# Rules of Engagement

## Authorised target

- OWASP Juice Shop container (`juice-shop`) running locally in Docker
- Manual access: http://127.0.0.1:3000
- Agent access (Decepticon sandbox on `juice-lab-net`):
  http://juice-shop:3000
- Owner: Vinay Vemula (local lab on own Kali machine)

## Allowed

- Reconnaissance, vulnerability scanning, and exploitation attempts
  against the Juice Shop container only
- Solving Juice Shop scoreboard challenges
- Documenting findings with evidence in this repository

## Out of scope

- The Kali host itself and any other container or service
- Any other device on the local network
- Any internet host or third-party service
- Denial-of-service style testing
- Exposing the lab outside localhost / the lab network

## Stop conditions

- Stop if traffic would leave the lab network or reach a host that is
  not the Juice Shop container
- Stop and reset the container (`docker compose down` then
  `docker compose up -d`) if the lab state becomes unusable

## Data handling

- No real credentials, personal data, or third-party data in this lab
- API keys and `.env` files are never committed to this repository
