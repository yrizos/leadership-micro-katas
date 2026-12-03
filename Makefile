MAKEFLAGS += --warn-undefined-variables --no-builtin-rules
.DEFAULT_GOAL := help
.DELETE_ON_ERROR:

HUGO_VERSION := 0.169.0
KATAS := katas/[0-9][0-9][0-9]-*.md
PORT ?= 1313
BASE_URL ?=
TOOLS ?=

.PHONY: help
help:
	@awk 'BEGIN { FS = ":.*## "; if (system("test -t 1") == 0) { c = "\033[36m"; r = "\033[0m" } } /^[a-z0-9-]+:.*## / { printf "%s%-15s%s %s\n", c, $$1, r, $$2 }' $(MAKEFILE_LIST)

.PHONY: tools-check
tools-check:
	@missing=; \
	for tool in $(TOOLS); do \
		command -v $$tool >/dev/null 2>&1 || missing="$$missing $$tool"; \
	done; \
	if [ -n "$$missing" ]; then echo "Missing required tools:$$missing" >&2; exit 1; fi; \
	case " $(TOOLS) " in *" hugo "*) \
		have=$$(hugo version | sed -n 's/^hugo v\([0-9.]*\).*/\1/p'); \
		[ "$$have" = "$(HUGO_VERSION)" ] || echo "Warning: Hugo $$have is installed, HUGO_VERSION is $(HUGO_VERSION)" >&2 ;; \
	esac

# Validate the kata frontmatter contract that readme and downstream
# consumers rely on: number present and matching the filename prefix,
# behavior present and non-empty, first published date present and
# non-empty, exactly one H1, and one bold closing principle.
.PHONY: check
check: ## Validate kata metadata and format
	@awk -f scripts/check-katas.awk $(KATAS)

.PHONY: fix
fix: TOOLS := pre-commit
fix: tools-check readme ## Fix trailing whitespace and line endings, and regenerate the README kata table
	@status=0; \
	pre-commit run trailing-whitespace --all-files || status=1; \
	pre-commit run end-of-file-fixer --all-files || status=1; \
	pre-commit run mixed-line-ending --all-files || status=1; \
	pre-commit run biome-fix --all-files || status=1; \
	exit $$status

.PHONY: lint
lint: ## Run all linters and report problems
	@status=0; \
	for h in check-merge-conflict check-case-conflict check-added-large-files check-yaml check-toml detect-private-key kata-front-matter-fields example-front-matter-fields checkmake shellcheck actionlint; do pre-commit run $$h --all-files || status=1; done; \
	pre-commit run --hook-stage manual gitleaks-history --all-files || status=1; \
	pre-commit run --hook-stage manual biome-check --all-files || status=1; \
	$(MAKE) -s check || status=1; \
	exit $$status

.PHONY: readme
readme: ## Regenerate the README kata table
	@set -e; tmp=$$(mktemp); trap 'rm -f "$$tmp" README.md.tmp' EXIT; \
	awk -f scripts/kata-table.awk $(KATAS) > "$$tmp"; \
	awk -v tablefile="$$tmp" -f scripts/splice-readme.awk README.md > README.md.tmp; \
	mv README.md.tmp README.md; \
	if [ -t 1 ]; then printf 'README.md  \033[32m✓\033[0m\n'; else printf 'README.md  ✓\n'; fi

.PHONY: site
site: TOOLS := hugo
site: tools-check ## Run the Hugo site locally (PORT=1313)
	hugo server --source site --port $(PORT)

# Build the site, render the print page to a PDF next to it, and drop
# the print page so it is not published. Pass BASE_URL to override
# the baseURL in site/hugo.toml.
.PHONY: pdf
pdf: TOOLS := hugo weasyprint
pdf: tools-check ## Build the site and its PDF
	hugo --source site --minify $(if $(BASE_URL),--baseURL "$(BASE_URL)")
	weasyprint --pdf-variant pdf/a-3a --custom-metadata site/public/print.html site/public/leadership-micro-katas.pdf
	rm site/public/print.html

e2e/node_modules: e2e/package-lock.json
	npm --prefix e2e ci
	touch $@

# Install the npm packages when they are missing or the lockfile changed,
# make Playwright fetch Chromium if it is absent, build the site for
# http://127.0.0.1:4173 and run the tests against it.
.PHONY: e2e
e2e: TOOLS := hugo npm python3
e2e: tools-check e2e/node_modules ## Build the site and run the Playwright end-to-end tests
	npm --prefix e2e exec -- playwright install chromium
	hugo --source site --minify --baseURL http://127.0.0.1:4173/
	npm --prefix e2e test

.PHONY: clean
clean: ## Remove the site build output
	rm -rf site/public site/resources

# Install/remove the hooks defined in .pre-commit-config.yaml via
# pre-commit (https://pre-commit.com).
.PHONY: hooks-install
hooks-install: ## Install local Git hooks
	pre-commit install

.PHONY: hooks-uninstall
hooks-uninstall: ## Remove local Git hooks
	pre-commit uninstall
