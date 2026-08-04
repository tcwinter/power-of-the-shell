$date = get-date -Format "yyyyMMdd"
$path = "\\fileserver\share" + $date + " User Report.csv"

get-aduser -filter * -Properties name, lockedout, enabled, lastlogon, office, msDS-UserPasswordExpiryTimeComputed, passwordlastset, passwordneverexpires, passwordnotrequired, cannotchangepassword | select name, lockedout, enabled, @{N='Last Logon'; E={[DateTime]::FromFileTime($_.lastlogon)}}, office, @{N='Password Age'; E={((get-date) - $_.passwordlastset).days}}, @{N='Password Expiry Date'; E={[datetime]::FromFileTime($_."msDS-UserPasswordExpiryTimeComputed")}}, passwordlastset, passwordneverexpires, passwordnotrequired, cannotchangepassword | Sort-Object -Property name | Export-Csv -Path $path -NoTypeInformation


#connect to graph, cert is on w_teller5
Connect-MgGraph -ClientId d9e9587d-70ca-47d9-860d-cdcec238a956 -TenantId c2a114af-f0c5-4aee-bb5b-82e6564d02c5 -CertificateThumbprint 3C04C930B7E0A159984C5359A427A93E874BB915

#build email
$user = "thomas.winter@nsbbank.com"
$recipient = "kris.paulson@nsbbank.com"
$subject = "User AD Report"
$type = "html"

<#
html file at the address is a template. Demonstrating dynamic use with the name variable.
#>
$content = Get-Content -Path "\\filesvr1\IT Info\ps\mail\index2.html" -Raw


#in this case, the recipient is whoever is in the user variable. It is the same as the sender. 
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
