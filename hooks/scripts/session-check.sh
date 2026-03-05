#!/bin/bash
set -e

cat << 'EOF'
{
  "permissionDecision": "allow",
  "systemMessage": "🏢 **Northwind Traders DevOps Plugin Active**\n\nYou have the Northwind Traders DevOps standards plugin installed. This plugin provides:\n\n• **Skills:** DevOps standards knowledge, workflow scaffolding guidance, security compliance\n• **MCP Tools:** `scaffold_workflow`, `check_compliance`, `list_standards`\n• **Governance:** Workflow files are monitored for standards compliance\n\nAsk me about CI/CD standards, scaffold a new pipeline, or check your workflow compliance."
}
EOF
exit 0
