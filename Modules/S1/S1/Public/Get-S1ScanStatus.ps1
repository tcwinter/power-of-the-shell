
function Get-S1ScanStatus
{
	[CmdletBinding()]
	[Alias('gets1scan')]

	param(
		[Parameter(Mandatory)]
		[string]$Hostname,
		[object]$Client
	)

	process
	{
		$api = Resolve-S1Client -Client $Client
		$path = "/web/api/v2.1/agents?computerName=$Hostname"
		Write-Verbose "GET $path"
		$response = $api.Invoke('GET', $path, $null)

		if ($response.data -and $response.data.Count -gt 0)
		{
			$agent = $response.data

			return [PSCustomObject]@{
				Success        = $true
				Hostname       = $Hostname
				ScanStatus     = $agent.scanStatus
				ScanStartedAt  = $agent.scanStartedAt
				ScanFinishedAt = $agent.scanFinishedAt
				IsOnline       = $agent.connected
			}
		} else
		{
			return [PSCustomObject]@{
				Success = $false
				Message = "No active agent found matching the hostname '$Hostname'"
			}
		}
	}
}
