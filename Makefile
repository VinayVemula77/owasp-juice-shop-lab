.PHONY: start stop status logs open

start:
	docker compose up -d
	@echo "Waiting for Juice Shop on http://127.0.0.1:3000 ..."
	@for i in $$(seq 1 30); do \
		if curl -sf -o /dev/null http://127.0.0.1:3000; then \
			echo "Lab is ready: http://127.0.0.1:3000/#/score-board"; \
			exit 0; \
		fi; \
		sleep 2; \
	done; \
	echo "Lab did not become ready in time. Run: make logs"; \
	exit 1

stop:
	docker compose down

status:
	docker compose ps
	@curl -s -o /dev/null -w "HTTP status: %{http_code}\n" http://127.0.0.1:3000 || true

logs:
	docker compose logs --tail 50

open:
	xdg-open http://127.0.0.1:3000/#/score-board
