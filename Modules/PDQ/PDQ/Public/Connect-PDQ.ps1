
function Connect-PDQ {
	[CmdletBinding()]
	param([switch]$PassThru)

	$client = [PDQClient]::new()
	$client.Snapshot()
	$Script:PDQClient = $client

	Write-Verbose "Snapshot from $($client.SnapshotTime)"
	if ($PassThru) { $client }
}
