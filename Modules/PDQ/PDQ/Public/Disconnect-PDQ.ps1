
function Disconnect-PDQ
{
	[Alias('dcpdq')]
	[CmdletBinding()]
	param(
		[switch]$RemoveSnapshot
	)

	if ($Script:PdqClient)
	{
		$Script:PdqClient.Close()

		if ($RemoveSnapshot)
		{
			foreach ($suffix in '', '-wal', '-shm')
			{
				$path = $Script:PdqClient.LocalPath + $suffix
				if (Test-Path $path)
				{ Remove-Item -Path $path -Force 
				}
			}
		}

		$Script:PdqClient = $null
	}
}
