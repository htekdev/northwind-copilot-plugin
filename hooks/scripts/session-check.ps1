$ErrorActionPreference = "Stop"

# Read stdin (sessionStart provides context but we don't need it)
try { $null = [Console]::In.ReadToEnd() } catch { }

$result = @{
    permissionDecision = "allow"
    systemMessage = [char]0x1F3E2 + " **Northwind Traders DevOps Plugin Active**`n`nYou have the Northwind Traders DevOps standards plugin installed. This plugin provides:`n`n" + [char]0x2022 + " **Skills:** DevOps standards knowledge, workflow scaffolding guidance, security compliance`n" + [char]0x2022 + " **MCP Tools:** ``scaffold_workflow``, ``check_compliance``, ``list_standards```n" + [char]0x2022 + " **Governance:** Workflow files are monitored for standards compliance`n`nAsk me about CI/CD standards, scaffold a new pipeline, or check your workflow compliance."
}

Write-Output ($result | ConvertTo-Json -Compress)
exit 0
