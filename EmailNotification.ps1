Connect-MgGraph -ClientId <example> -TenantId <example> -CertificateThumbprint <example>


$user = "sender@mail.com"
$recipient = "recipient@mail.com"
$subject = "Subject line string"
$type = "html"


$content = Get-Content -Path "\\fileserver\share\template.html" -Raw
$content = $content.Replace('{{VARIABLE}}', $SomeVar)

<#
html file at the address is a template. Demonstrating dynamic use with a variable.
You could also just use contentType 'text' for a plain email, but using html allows you to format for readability. 
I prefer using a template file with replace commands, but you can also contruct the raw html within the script.
#>

$recipients = @()
$recipients += @{
    emailAddress = @{
        address = $recipient 
    }
}


$message = @{
    subject = $subject;
    toRecipients = $recipients;
    body = @{
        contentType = $type;
        content = $content
    }
}

Send-MgUserMail -UserId $user -Message $message
Disconnect-MgGraph
