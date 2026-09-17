
function Get-S1AgentTags
{
    param(
        [object]$Client
    )

    process
    {
        $api = Resolve-S1Client -Client $Client
        $path = "/web/api/v2.1/agents/tags?limit=100"
        Write-Verbose "GET $path"
        $response = $api.Invoke('GET', $path, $null)

        $response.data
    }
}


