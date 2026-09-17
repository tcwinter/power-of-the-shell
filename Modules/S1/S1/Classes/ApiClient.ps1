
class ApiClient {
    [string]$BaseUri
    hidden [securestring]$Token

    ApiClient([string]$baseUri, [securestring]$token) {
        $this.BaseUri = $baseUri.TrimEnd('/')
        $this.Token   = $token
    }

    [object] Invoke([string]$method, [string]$path, [object]$body) {
        $plain = ConvertFrom-SecureString -SecureString $this.Token -AsPlainText
        $params = @{
            Method         = $method
            Uri            = "$($this.BaseUri)/$($path.TrimStart('/'))"
            Headers        = @{ Authorization = "ApiToken $plain" }
            ErrorAction    = 'Stop'
        }
        if ($null -ne $body) {
            $params.Body        = ConvertTo-Json -InputObject $body -Depth 10
            $params.ContentType = 'application/json'
        }
        return Invoke-RestMethod @params
    }
}
