
function Get-S1Agent {
	[CmdletBinding()]
	[Alias('s1a')]

	param(
		[ValidatePattern('\S')]
		[string]$Hostname,
		[object]$Client
	)

	$api = Resolve-S1Client -Client $Client
	$path = '/web/api/v2.1/agents'
	
	if ($Hostname) {
		$path += "?computerName=$Hostname"
	}

	Write-Verbose "Get $path"
	$response = $api.Invoke('GET', $path, $null)

	$response.data
}
