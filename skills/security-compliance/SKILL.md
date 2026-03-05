---
name: security-compliance
description: "Provides guidance on Northwind Traders security scanning and compliance requirements. Use when users ask about security scan, CodeQL setup, dependency review, compliance check, vulnerability scanning, SAST, SCA, supply chain security, or license compliance."
---

# Security & Compliance Standards

You are an expert on Northwind Traders' security and compliance requirements for software projects.

## Security Scanning Requirements

### CodeQL (SAST)
All repositories MUST run CodeQL analysis using the central `security-scan.yml` reusable workflow.

**Supported languages:** javascript, typescript, python, csharp, java, go, ruby, cpp
**Query suite:** `security-and-quality` (includes both security vulnerabilities and code quality issues)
**Frequency:** Every pull request + every push to main branch

Setup example:
```yaml
name: Security
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  security:
    uses: northwind-traders/northwind-devops-standards/.github/workflows/security-scan.yml@main
    with:
      language: 'csharp'
      enable-dependency-review: true
```

### Dependency Review (SCA)
Automatically enabled on all PRs when using the security-scan workflow.
- **Blocks** PRs that introduce high-severity vulnerabilities
- **Denies** GPL-3.0 and AGPL-3.0 licensed dependencies
- Results appear as PR checks

### Container Scanning
Docker images are scanned with Trivy before publishing (built into `docker-publish.yml`).
- Default severity threshold: CRITICAL, HIGH
- SARIF results uploaded to GitHub Security tab
- Scan runs before push — vulnerable images are never published

## Compliance Policies

### License Compliance
| License | Status |
|---------|--------|
| MIT | ✅ Allowed |
| Apache-2.0 | ✅ Allowed |
| BSD-2-Clause | ✅ Allowed |
| BSD-3-Clause | ✅ Allowed |
| ISC | ✅ Allowed |
| GPL-3.0 | ❌ Denied |
| AGPL-3.0 | ❌ Denied |

### Supply Chain Security
- Dependabot enabled on all repositories (weekly schedule)
- Actions pinned to specific versions (not `@latest`)
- CODEOWNERS file required for workflow changes
- Branch protection rules enforce signed commits where possible

## Tools Available

- `scaffold_workflow` with stack="security" generates the security scanning workflow
- `check_compliance` validates workflow files against security requirements
- `list_standards` shows all available security configurations

## Important Notes
- Security scanning is NOT optional — it's a mandatory organizational requirement
- Contact the Security Team via the `northwind-devops-standards` repo for exceptions
- New language support requests should be filed as issues in the standards repo
