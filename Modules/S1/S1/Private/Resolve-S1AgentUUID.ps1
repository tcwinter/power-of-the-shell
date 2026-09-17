
function Resolve-S1AgentUUID {
	param(
		[Parameter(Mandatory)]
		[ValidatePattern('\S')]
		[string]$Hostname,
		[object]$Client
	)

	$agents = @(Get-S1Agent -Hostname $Hostname -Client $Client)

	if ($agents.Count -eq 0) {
		throw "No agent found for '$Hostname'."
	}
	if ($agents.Count -gt 1) {
		throw "$($agents.Count) agents match '$Hostname'; expected one."
	}

	$agents[0].uuid
}
