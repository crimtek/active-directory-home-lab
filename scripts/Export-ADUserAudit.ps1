# Read-only for AD home lab.
Import-Module ActiveDirectory -ErrorAction Stop
$SearchBase = 'OU=Users,OU=Lab,DC=corp,DC=example,DC=test'
$OutputPath = Join-Path ([Environment]::GetFolderPath('Desktop')) 'ad-user-audit.csv'
Get-ADUser -Filter * -SearchBase $SearchBase -Properties Enabled, Department, PasswordLastSet |
    Select-Object Name, SamAccountName, Enabled, Department, PasswordLastSet |
    Export-Csv -Path $OutputPath -NoTypeInformation
Import-Csv -Path $OutputPath | Format-Table -AutoSize
