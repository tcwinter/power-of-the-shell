
function Resolve-PdqClient {
	param([object]$Client)

	if ($Client) { return $Client } 

	if (-not $Script:PdqClient) {
		Connect-PDQ
	}

	return $Script:PdqClient
}
