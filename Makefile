.PHONY: up down setup logs clean restart

# Start alle containers
up:
	docker compose up -d

# Stop alle containers
down:
	docker compose down

# Volledige setup (start + installeer WordPress + WooCommerce + producten)
setup: up
	@echo "⏳ Wachten tot WordPress klaar is..."
	@sleep 15
	docker compose run --rm wpcli sh /var/www/html/setup/setup.sh
	@echo ""
	@echo "✅ Klaar! Open http://localhost:8080"

# Bekijk logs
logs:
	docker compose logs -f

# Alles opruimen (verwijdert data!)
clean:
	docker compose down -v
	@echo "🗑️ Alle data verwijderd"

# Opnieuw beginnen
restart: clean setup
