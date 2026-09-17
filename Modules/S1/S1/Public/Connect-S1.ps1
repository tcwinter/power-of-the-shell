
function Connect-S1 {
    [CmdletBinding()]
    param(
        [string]$TokenFile = "$HOME\.S1\cred.xml"
    )
    $cred = Import-Clixml -Path $TokenFile
    $script:S1Client = [ApiClient]::new('https://usea1-019.sentinelone.net', $cred.Password)
}
