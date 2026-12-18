# Starts a simple HTTP server for the files in this folder.
PORT ?= 8000
HUB_URL ?= https://uta.cloudbank.2i2c.cloud
PYTHON := $(shell command -v python3 || command -v python)

start:
	@echo "Starting a simple HTTP server for the files in this folder..."
	@if [ -n "$$JUPYTERHUB_SERVICE_PREFIX" ]; then \
		echo "👉 Open your page here: $(HUB_URL)$${JUPYTERHUB_SERVICE_PREFIX}proxy/$(PORT)/"; \
	else \
		echo "👉 Open your page here: http://localhost:$(PORT)/"; \
	fi
	@echo "   (Leave this terminal open. Press Ctrl+C to stop the server.)"
	@$(PYTHON) -m http.server $(PORT)
