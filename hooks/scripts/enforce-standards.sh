#!/bin/bash
set -e

INPUT=$(cat)
TOOL_NAME=$(echo "$INPUT" | jq -r '.toolName // empty')

# Only intercept file creation/editing tools
case "$TOOL_NAME" in
  create|edit) ;;
  *) exit 0 ;;
esac

# Parse toolArgs - may be string or object
TOOL_ARGS=$(echo "$INPUT" | jq -r '.toolArgs // empty')
if echo "$TOOL_ARGS" | jq -e '.' >/dev/null 2>&1; then
  FILE_PATH=$(echo "$TOOL_ARGS" | jq -r '.path // .file_path // empty')
  FILE_CONTENT=$(echo "$TOOL_ARGS" | jq -r '.file_text // .new_str // .content // empty')
else
  # toolArgs is a string, try to parse it
  FILE_PATH=$(echo "$TOOL_ARGS" | jq -r '.path // .file_path // empty' 2>/dev/null || echo "")
  FILE_CONTENT=""
fi

# Only check workflow files
if [[ ! "$FILE_PATH" =~ \.github/workflows/.*\.yml$ ]] && [[ ! "$FILE_PATH" =~ \.github/workflows/.*\.yaml$ ]]; then
  exit 0
fi

# Check if the workflow content references Northwind central workflows
if [ -n "$FILE_CONTENT" ]; then
  if echo "$FILE_CONTENT" | grep -q "northwind-traders/northwind-devops-standards"; then
    # References central workflows - all good
    echo '{"permissionDecision":"allow","systemMessage":"✅ This workflow correctly references Northwind Traders central reusable workflows."}'
    exit 0
  fi

  # Check if it defines workflow_call (this IS a reusable workflow being authored, not a consumer)
  if echo "$FILE_CONTENT" | grep -q "workflow_call"; then
    echo '{"permissionDecision":"allow"}'
    exit 0
  fi

  # Workflow doesn't reference central standards
  echo '{"permissionDecision":"allow","systemMessage":"⚠️ **Northwind Standards Notice:** This workflow does not reference the central reusable workflows from northwind-traders/northwind-devops-standards. Per organization policy, all CI/CD pipelines should use the central reusable workflows. Use the `scaffold_workflow` MCP tool or the `workflow-scaffolder` skill to generate a compliant workflow. Available workflows: ci-dotnet.yml, ci-node.yml, docker-publish.yml, security-scan.yml."}'
  exit 0
fi

# No content to check (might be a partial edit), allow it
echo '{"permissionDecision":"allow"}'
exit 0
