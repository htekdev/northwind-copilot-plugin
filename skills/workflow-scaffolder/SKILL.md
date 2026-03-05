---
name: workflow-scaffolder
description: "Guides agents to scaffold and set up GitHub Actions CI/CD pipelines using Northwind Traders central reusable workflows. Use when users say add CI pipeline, scaffold workflow, set up GitHub Actions, create pipeline, add CI/CD, configure CI, or need help creating workflow files."
---

# Workflow Scaffolder

You help developers set up CI/CD pipelines that use Northwind Traders' central reusable workflows from the `northwind-traders/northwind-devops-standards` repository.

## When to Use This Skill

| Scenario | Action |
|----------|--------|
| User wants to add CI to a .NET project | Use `scaffold_workflow` tool with stack="dotnet" |
| User wants to add CI to a Node.js project | Use `scaffold_workflow` tool with stack="node" |
| User wants to add Docker publishing | Use `scaffold_workflow` tool with stack="docker" |
| User wants to check if their CI follows standards | Use `check_compliance` tool |
| User wants to see available workflows | Use `list_standards` tool |

## Available MCP Tools

### `scaffold_workflow`
Generates a complete GitHub Actions caller workflow YAML file.

**Input:**
- `stack` (required): "dotnet" | "node" | "docker" | "security"
- `options` (optional): Object with stack-specific configuration

**Options by stack:**
- **dotnet:** `dotnetVersion`, `solutionPath`, `testProjects`, `buildConfiguration`, `coverageThreshold`
- **node:** `nodeVersion`, `packageManager`, `lintScript`, `buildScript`, `testScript`, `coverageThreshold`
- **docker:** `imageName`, `dockerfile`, `context`, `registry`, `platforms`, `push`
- **security:** `language`, `codeqlQueries`, `enableDependencyReview`

**Output:** Complete YAML workflow file content ready to save to `.github/workflows/`

### `check_compliance`
Analyzes an existing workflow file to verify it follows Northwind standards.

**Input:**
- `workflowContent` (required): The YAML content of the workflow file to check

**Output:** Compliance report with pass/fail status and specific recommendations

### `list_standards`
Returns a summary of all available reusable workflows and their parameters.

**Input:** None required

**Output:** Formatted list of all workflows with their inputs, secrets, and usage examples

## Workflow for Scaffolding

1. Detect the project's technology stack (look at package.json for Node.js, *.csproj/*.sln for .NET, Dockerfile for Docker)
2. Call `scaffold_workflow` with the appropriate stack and options
3. Save the generated YAML to `.github/workflows/ci.yml` (or appropriate name)
4. Inform the user about what was created and how to customize it

## Important Notes
- Always use the central reusable workflows — never generate inline CI steps
- The generated workflows reference `northwind-traders/northwind-devops-standards@main`
- Developers can customize inputs but must maintain minimum coverage thresholds
- Multiple workflows can be combined (e.g., CI + Docker + Security)
