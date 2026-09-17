
function Set-S1Tag
{
	[CmdletBinding()]
	[Alias('sets1tag')]

	param(
		[Parameter(Mandatory)]
		[ValidatePattern('\S')]
		[string]$TagName,

		[Parameter(Mandatory)]
		[ValidatePattern('\S')]
		[string]$TagValue,

		[Parameter(Mandatory)]
		[ValidatePattern('\S')]
		[string]$Hostname,
		[object]$Client
	)

	process
	{
		$UUID = @(Resolve-S1AgentUUID -Hostname $Hostname -Client $Client)
		$TagID = Resolve-S1TagId -TagName $TagName -TagValue $TagValue -Client $Client
		$api = Resolve-S1Client -Client $Client
		$path = "/web/api/v2.1/agents/actions/manage-tags"
		$body = @{
			data = @(
				@{
					operation = "add"
					tagId = $TagID
				}
			)
			filter = @{
				uuids = @($UUID)
			}
		} 
		Write-Verbose "POST $path"
		$response = $api.Invoke('POST', $path, $body)

		$affected = $response.data.affected
		if ($affected -ne $UUID.Count)
		{
			Write-Host "Tag was not applied correctly. Try through the portal." 
		}
	}
}
