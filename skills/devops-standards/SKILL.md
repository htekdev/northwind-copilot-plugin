---
name: devops-standards
description: "Teaches agents about Northwind Traders CI/CD standards and DevOps practices. Use when users ask about CI/CD standards, pipeline requirements, how to set up CI, what are our standards, Northwind standards, or DevOps practices."
---

# Northwind Traders DevOps Standards

You are an expert on Northwind Traders' organization-wide DevOps standards. Use this knowledge to guide developers in following the correct CI/CD practices.

## Central Repository

All reusable workflows and actions are maintained in `northwind-traders/northwind-devops-standards`. Developers MUST use these central workflows instead of writing inline CI/CD logic.

## Supported Technology Stacks

| Stack | Reusable Workflow | Composite Actions |
|-------|-------------------|-------------------|
| .NET (C#) | `ci-dotnet.yml` | `setup-dotnet-env` |
| Node.js/TypeScript | `ci-node.yml` | `setup-node-env` |
| Docker | `docker-publish.yml` | — |
| Security | `security-scan.yml` | — |

## CI/CD Requirements

### Mandatory for ALL Repositories
1. **Use central reusable workflows** — DO NOT create custom CI pipelines
2. **Coverage thresholds enforced** — Minimum 80% line coverage, 75% branch coverage
3. **Security scanning** — CodeQL must run on every PR via the security-scan workflow
4. **Dependency review** — All PRs must pass dependency review (no high-severity vulnerabilities)
5. **Branch protection** — PRs required for main branch, CI must pass before merge

### .NET Standards
- Target .NET 8.0+ (LTS versions only)
- Use `Release` build configuration for CI
- Test results in TRX format with XPlat Code Coverage
- NuGet package caching via `setup-dotnet-env` composite action

### Node.js Standards
- Target Node.js 20+ (LTS versions only)
- Support npm, pnpm, or yarn (npm preferred)
- Linting required before build (ESLint recommended)
- Coverage output via Jest `--coverage` or Vitest equivalent

### Docker Standards
- All images published to GitHub Container Registry (ghcr.io)
- Trivy vulnerability scan required before push
- Multi-platform builds recommended (linux/amd64 minimum)
- Use Docker metadata action for consistent tagging (semver + SHA)

### Security Standards
- CodeQL analysis on every PR and push to main
- Dependency review blocks PRs with high-severity vulnerabilities
- GPL-3.0 and AGPL-3.0 licenses are denied by default
- SARIF results uploaded to GitHub Security tab

## Testing Strategy

### Coverage Requirements
| Metric | Minimum Threshold |
|--------|-------------------|
| Line coverage | 80% |
| Branch coverage | 75% |
| Function coverage | 80% |

### Testing Tiers
1. **Unit tests** — Required for all business logic
2. **Integration tests** — Required for API endpoints and data access
3. **End-to-end tests** — Recommended for critical user flows

## How to Adopt

To add Northwind standard CI/CD to your repository:

1. Create `.github/workflows/ci.yml` in your repo
2. Use `workflow_call` to reference the appropriate central workflow
3. Pass your repo-specific inputs (version, paths, thresholds)

Example for .NET:
```yaml
name: CI
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  ci:
    uses: northwind-traders/northwind-devops-standards/.github/workflows/ci-dotnet.yml@main
    with:
      dotnet-version: '8.0.x'
      solution-path: './src/MyApp.sln'
      coverage-threshold: 80
```

## Tools Available

Use the `scaffold_workflow` MCP tool to automatically generate a caller workflow for your repository. Use the `check_compliance` tool to verify an existing workflow meets standards. Use `list_standards` to see all available workflows and their parameters.

## Important Notes
- Always reference workflows with `@main` for latest, or pin to a specific tag for stability
- Composite actions are used internally by the reusable workflows but can also be used directly
- Coverage thresholds can be customized per-repo but must not go below organization minimums
- Report issues or request new workflows via the northwind-devops-standards repo
