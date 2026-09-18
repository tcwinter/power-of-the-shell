
function Invoke-PDQQuery
{
	[CmdletBinding()]
	[Alias('ipdq')]

	param(
		[Parameter(Mandatory)]
		[ValidateNotNullOrEmpty()]
		[string]$Query,

		[hashtable]$Parameters = @{},
		[object]$Client
	)

	$Client = Resolve-PdqClient -Client $Client

	Write-Verbose $Query
	$Client.Query($Query, $Parameters)
}
