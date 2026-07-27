# GitHub Actions Workflow Templates

A collection of production-ready GitHub Actions workflow templates for CI/CD, security scanning, code quality, and automation.

## Workflows Included

| Workflow | Description | Trigger |
|----------|-------------|---------|
| `ci.yml` | CI/CD pipeline with testing, building, and deployment | Push to main/develop, PRs |
| `quality.yml` | Code quality checks including linting and type checking | Push to main/develop, PRs |
| `security.yml` | CodeQL analysis and dependency review | Weekly schedule, push, PRs |
| `release.yml` | Automated release creation with changelog | Tag push (v*) |
| `docker.yml` | Docker image build and push to GHCR | Push to main, tags |
| `stale.yml` | Automatic stale issue/PR management | Daily schedule |

## Quick Start

### Copy Individual Workflows

Simply copy the desired workflow file to your repository:

```bash
cp .github/workflows/ci.yml /path/to/your/repo/.github/workflows/
```

### Use Setup Script

Set up a new repository with selected workflows:

```bash
chmod +x scripts/setup-repo.sh
./scripts/setup-repo.sh my-project "ci,quality,security"
```

## Customization

### Environment Variables

Most workflows support customization through environment variables:

```yaml
env:
  NODE_VERSION: '20.x'
  REGISTRY: ghcr.io
```

### Secrets Required

Some workflows require the following secrets:

- `GITHUB_TOKEN` - Automatically provided
- `CODECOV_TOKEN` - For coverage reporting (optional)
- `DOCKER_USERNAME` / `DOCKER_PASSWORD` - For Docker Hub (if not using GHCR)

## Validation

Validate your workflow files:

```bash
chmod +x scripts/validate-workflows.sh
./scripts/validate-workflows.sh
```

## Best Practices

1. **Pin action versions** - Use specific versions (e.g., `@v4`) instead of `@main`
2. **Use secrets** - Never hardcode credentials
3. **Minimize permissions** - Use `permissions` to limit GITHUB_TOKEN scope
4. **Cache dependencies** - Use built-in caching for faster builds
5. **Use matrix builds** - Test against multiple versions/environments

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

MIT
