setup:
	docker compose run --rm app make setup

dev:
	docker compose up

ci:
	@status=0; \
	docker compose -p blog-test -f docker-compose.yml up --build --abort-on-container-exit --exit-code-from app || status=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$status
