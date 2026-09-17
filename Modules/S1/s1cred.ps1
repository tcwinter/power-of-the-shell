New-Item -ItemType Directory "$HOME\.S1" -Force
Get-Credential -UserName 'S1' -Message 'Paste API token as password' | Export-Clixml "$HOME\.S1\cred.xml"
