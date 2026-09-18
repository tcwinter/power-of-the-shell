
function Get-PDQComputer
{
	[CmdletBinding()]
	[Alias('pdqpc')]

	param(
		[string]$Hostname,
		[object]$Client
	)

	$sql = "SELECT * FROM Computers"
	$params = @{}

	if ($Hostname)
	{
		$sql += " WHERE Name = @computer"
		$params['computer'] = $Hostname
	}

	$sql += ";"

	$Client = Resolve-PdqClient -Client $Client
	$Client.Query($sql, $params)
}
