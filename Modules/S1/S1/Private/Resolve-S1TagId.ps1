
function Resolve-S1TagId
{
	param(
		[Parameter(Mandatory)]
		[ValidatePattern('\S')]
		[string]$TagName,

		[Parameter(Mandatory)]
		[ValidatePattern('\S')]
		[string]$TagValue,

		[object]$Client
	)

	process
	{
		$tags = @(Get-S1AgentTags -Client $Client)
		$tag = $tags | Where-Object { $_.key -eq $TagName -and $_.value -eq $TagValue }

		if ($tag)
		{
			$tag.id
		} else
		{
			Write-Host "Wrong tagname or tagvalue."
		}
	}
}
