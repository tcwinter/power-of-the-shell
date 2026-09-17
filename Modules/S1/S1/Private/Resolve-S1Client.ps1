
function Resolve-S1Client {
    param([object]$Client)
    if ($Client) { return $Client }
    if (-not $script:S1Client) { Connect-S1 }
    $script:S1Client
}
