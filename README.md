# Docker Templates

[![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)](https://www.docker.com/)
[![License](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

Production-ready Dockerfile templates for various languages and frameworks. Optimized for security, size, and build performance.

## Available Templates

| Template | Base Image | Size | Features |
|----------|------------|------|----------|
| Java (Maven) | Eclipse Temurin | ~200MB | Multi-stage, JRE runtime |
| Java (Gradle) | Eclipse Temurin | ~200MB | Multi-stage, JRE runtime |
| Python | python:slim | ~150MB | Poetry/pip support |
| Node.js | node:alpine | ~100MB | Multi-stage build |
| Go | scratch | ~10MB | Static binary |
| Multi-stage | Various | Minimal | Generic template |

## Best Practices Implemented

- Multi-stage builds for minimal image size
- Non-root user execution
- Read-only filesystem support
- Health checks
- Security hardening
- Layer caching optimization
- .dockerignore patterns

## Usage

Copy the appropriate Dockerfile to your project:

```bash
cp docker-templates/java/Dockerfile.maven ./Dockerfile
```

## Testing Templates

```bash
# Build all templates
make build-all

# Test specific template
make test-java

# Lint Dockerfiles
make lint
```

## Author

Ashwath Abraham Stephen
Senior DevOps Engineer | [LinkedIn](https://linkedin.com/in/ashwathstephen) | [GitHub](https://github.com/ashwathstephen)

## License

MIT License - see [LICENSE](LICENSE) for details.

