test: ## Run unit tests
	docker run --rm -it --volume $(shell pwd):/app php:7.2-cli-alpine /app/vendor/bin/phpunit -c /app/phpunit.xml

help: ## Display this help
	@awk 'BEGIN {FS = ":.* ##"; printf "\nUsage:\n  make <target>\n"} /^[a-zA-Z0-9_.-]+:.* ## / { printf "  %-30s %s\n", $$1, $$2 } /^##@/ { printf "\n%s\n", substr($$0, 5) }' $(MAKEFILE_LIST)

install: ## Install Composer dependencies
	composer install --prefer-dist

start: ## Nothing to start: this repository is a library
	@echo "Nothing to start: this repository is a library"

code-static-analysis: ## Run static analysis (PHP syntax check)
	docker run --rm --volume $(shell pwd):/app php:7.2-cli-alpine sh -c 'find /app/src /app/tests -name "*.php" -print0 | xargs -0 -n1 php -l'
