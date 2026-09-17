
function Start-S1Scan
{
    [CmdletBinding()]
    [Alias('starts1scan')]


    param(
        [Parameter(Mandatory)]
        [ValidatePattern('\S')]
        [string]$Hostname,
        [object]$Client
    )

    process
    {
        $api = Resolve-S1Client -Client $Client
        $path = "/web/api/v2.1/agents/actions/initiate-scan"
        $body = @{
            filter = @{
                computerName = $Hostname
            }
        }

        Write-Verbose "POST $path"
        $response = $api.Invoke('POST', $path, $body)

        if ($response.data.affected -eq 1)
        {
            return [PSCustomObject]@{
                Success       = $true
                Message       = "Successfully initiated scan on $Hostname."
            }
        } else
        {
            return [PSCustomObject]@{
                Success = $false
                Message = "API call succeeded, but no oneline agent matched the name '$Hostname'"
            }
        }
    }
}
