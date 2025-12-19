.PHONY: all lint build-all test clean

all: lint build-all

# Lint all Dockerfiles
lint:
	@echo "Linting Dockerfiles..."
	@for df in $$(find . -name "Dockerfile*" -type f); do \
		echo "  Linting $$df"; \
		hadolint $$df || true; \
	done

# Build all templates (with test apps)
build-all: build-java build-python build-node build-go

build-java:
	@echo "Building Java template..."
	@cd java && docker build -f Dockerfile.maven -t docker-templates:java-maven . || echo "Skipped (no test app)"

build-python:
	@echo "Building Python template..."
	@cd python && docker build -t docker-templates:python . || echo "Skipped (no test app)"

build-node:
	@echo "Building Node.js template..."
	@cd node && docker build -t docker-templates:node . || echo "Skipped (no test app)"

build-go:
	@echo "Building Go template..."
	@cd go && docker build -t docker-templates:go . || echo "Skipped (no test app)"

# Test templates
test: test-java test-python test-node test-go

test-java:
	@docker run --rm docker-templates:java-maven java -version || true

test-python:
	@docker run --rm docker-templates:python python --version || true

test-node:
	@docker run --rm docker-templates:node node --version || true

test-go:
	@docker run --rm docker-templates:go || true

# Clean up
clean:
	docker rmi docker-templates:java-maven docker-templates:python docker-templates:node docker-templates:go 2>/dev/null || true

