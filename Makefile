export

back-up:
	@docker compose up  backend --remove-orphans

back-down:
	@docker compose down backend