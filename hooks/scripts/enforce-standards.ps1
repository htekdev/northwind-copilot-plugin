$ErrorActionPreference = "Stop"

$rawInput = [Console]::In.ReadToEnd()
$parsed = $rawInput | ConvertFrom-Json

$toolName = $parsed.toolName

# Only intercept file creation/editing tools
if ($toolName -ne "create" -and $toolName -ne "edit") {
    exit 0
}

# Handle toolArgs being string OR object
$toolArgs = $parsed.toolArgs
if ($toolArgs -is [string]) {
    try { $toolArgs = $toolArgs | ConvertFrom-Json } catch { $toolArgs = $null }
}

if (-not $toolArgs) {
    exit 0
}

# Get file path
$filePath = if ($toolArgs.path) { $toolArgs.path } elseif ($toolArgs.file_path) { $toolArgs.file_path } else { "" }

# Only check workflow files
if ($filePath -notmatch '\.github[\\/]workflows[\\/].*\.ya?ml$') {
    exit 0
}

# Get file content
$fileContent = if ($toolArgs.file_text) { $toolArgs.file_text } elseif ($toolArgs.new_str) { $toolArgs.new_str } elseif ($toolArgs.content) { $toolArgs.content } else { "" }

if ($fileContent) {
    # Check if references central workflows
    if ($fileContent -match "northwind-traders/northwind-devops-standards") {
        $result = @{
            permissionDecision = "allow"
            systemMessage = [char]0x2705 + " This workflow correctly references Northwind Traders central reusable workflows."
        }
        Write-Output ($result | ConvertTo-Json -Compress)
        exit 0
    }

    # Check if this is a reusable workflow definition
    if ($fileContent -match "workflow_call") {
        Write-Output '{"permissionDecision":"allow"}'
        exit 0
    }

    # Workflow doesn't reference central standards
    $result = @{
        permissionDecision = "allow"
        systemMessage = [char]0x26A0 + [char]0xFE0F + " **Northwind Standards Notice:** This workflow does not reference the central reusable workflows from northwind-traders/northwind-devops-standards. Per organization policy, all CI/CD pipelines should use the central reusable workflows. Use the ``scaffold_workflow`` MCP tool or the ``workflow-scaffolder`` skill to generate a compliant workflow. Available workflows: ci-dotnet.yml, ci-node.yml, docker-publish.yml, security-scan.yml."
    }
    Write-Output ($result | ConvertTo-Json -Compress)
    exit 0
}

# No content to check, allow
Write-Output '{"permissionDecision":"allow"}'
exit 0
