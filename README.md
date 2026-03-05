# Northwind Traders Copilot Plugin

A [Copilot CLI](https://docs.github.com/en/copilot) plugin that enforces and enables Northwind Traders DevOps standards across the organization. It teaches agents about CI/CD best practices, provides tools to scaffold compliant pipelines, and governs workflow file changes in real time.

## What This Plugin Does

| Capability | Description |
|------------|-------------|
| **Skills** | Injects Northwind DevOps knowledge into Copilot conversations — CI/CD standards, scaffolding guidance, and security compliance rules. |
| **MCP Tools** | Provides `scaffold_workflow`, `check_compliance`, and `list_standards` tools that agents can call to generate and validate GitHub Actions workflows. |
| **Hooks** | Monitors workflow file edits and warns developers when a workflow does not reference the central reusable workflows. Displays a welcome message on session start. |

## Installation

```bash
copilot plugin install northwind-traders/northwind-copilot-plugin
```

## Available Skills

| Skill | Trigger Phrases | Description |
|-------|----------------|-------------|
| `devops-standards` | "CI/CD standards", "pipeline requirements", "Northwind standards" | Complete reference for Northwind Traders CI/CD and DevOps practices |
| `workflow-scaffolder` | "add CI pipeline", "scaffold workflow", "set up GitHub Actions" | Guides agents to scaffold compliant GitHub Actions workflows |
| `security-compliance` | "security scan", "CodeQL setup", "dependency review", "compliance" | Security scanning and compliance requirements |

## Available MCP Tools

| Tool | Inputs | Description |
|------|--------|-------------|
| `scaffold_workflow` | `stack` (dotnet / node / docker / security), `options` | Generates a complete GitHub Actions caller workflow YAML |
| `check_compliance` | `workflowContent` (YAML string) | Analyzes a workflow against Northwind standards and returns a compliance report |
| `list_standards` | *(none)* | Returns all available reusable workflows with their parameters and examples |

## Hooks Behavior

- **`preToolUse`** — Intercepts `create` and `edit` tool calls targeting `.github/workflows/*.yml` files. If the workflow content does not reference the central reusable workflows from `northwind-traders/northwind-devops-standards`, the agent receives a warning with remediation guidance.
- **`sessionStart`** — Displays a welcome banner listing the plugin's capabilities when a Copilot session starts.

## Architecture

```
northwind-copilot-plugin
│
├── plugin.json              ← Plugin manifest (entry point)
├── .mcp.json                ← MCP server configuration
│
├── skills/                  ← Knowledge injected into agent context
│   ├── devops-standards/    ← CI/CD standards reference
│   ├── workflow-scaffolder/ ← Scaffolding guidance
│   └── security-compliance/ ← Security & compliance rules
│
├── hooks/                   ← Governance layer
│   ├── hooks.json           ← Hook definitions
│   └── scripts/             ← Hook implementations (bash + PowerShell)
│
├── packages/
│   └── mcp-server/          ← TypeScript MCP server source
│       └── src/index.ts
│
└── bin/
    └── mcp-server.cjs       ← Bundled MCP server (built artifact)
```

## Development

```bash
# Build the MCP server
cd packages/mcp-server
npm install
npm run build

# Run in development mode
npm run dev
```

## License

[MIT](LICENSE) — Copyright 2025 Northwind Traders
