# Active Directory Administration & Security Lab
**Isaiah Ficken | Independent IT & Cybersecurity Project**

A reproducible Windows domain lab for practicing help desk workflows, identity and access management, DNS, and Group Policy. The configuration below is a proposed lab design, not a record of a completed deployment. Populate the evidence directory with actual screenshots and results as you complete it.

## Environment

| System | Role | IPv4 /24 | DNS |
|---|---|---|---|
| DC01 | Windows Server 2022 or 2025, AD DS + DNS | 192.168.56.10 | 192.168.56.10 |
| WS01 | Windows 11 Pro / Enterprise client | 192.168.56.20 | 192.168.56.10 |

Domain: `corp.example.test` (NetBIOS: `CORP`). Use an isolated virtual network with no default gateway; do not bridge to a workplace network. Use licensed or evaluation media. Install updates before isolation, and use only synthetic accounts. Suggested VM resources: 2 vCPU, 4 GB RAM, 60 GB disk per VM (increase as needed). Run commands in elevated Windows PowerShell on the indicated VM. Do not run these commands against a real organization.

## 1. Build the domain

On the server, rename it to `DC01`, reboot, then configure the static IPv4 and DNS values above using the adapter's IPv4 settings. Ensure the subnet does not overlap with another local network. Run:

```powershell
Install-WindowsFeature AD-Domain-Services -IncludeManagementTools
Install-ADDSForest -DomainName 'corp.example.test' -DomainNetbiosName 'CORP' -InstallDns
```

Choose a strong, unique DSRM password when prompted. Allow the server to reboot; sign in as `CORP\Administrator`. Verify AD and DNS:

```powershell
Get-ADDomain
Get-ADDomainController
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.corp.example.test
dcdiag /test:dns
```

Review warnings in context: an isolated domain may not resolve external names. The internal SRV lookup must resolve to the domain controller.

## 2. Create organizational units, accounts, and groups

Copy `scripts/Initialize-Lab.ps1` to DC01. Inspect it first, then run in elevated Windows PowerShell using `.Initialize-Lab.ps1` (from the script's directory). The script creates a Lab OU with Users, Groups, and Workstations child OUs, two synthetic users, and a Finance-Readers global security group. It prompts for each user's password; it contains no stored credentials. It refuses to run in another domain. It is intended for a fresh lab, not a production environment.

```powershell
Get-ADOrganizationalUnit -Filter * | Select-Object Name, DistinguishedName
Get-ADGroupMember Finance-Readers
Get-ADUser -Filter * -SearchBase 'OU=Users,OU=Lab,DC=corp,DC=example,DC=test'
```

## 3. Join a workstation and verify authentication

On WS01, configure its IP and DNS as shown above. Rename it to WS01 and reboot if needed. Verify the domain controller is discoverable, then join:

```powershell
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.corp.example.test
Add-Computer -DomainName 'corp.example.test' -Credential (Get-Credential 'CORP\Administrator') -Restart
```

On DC01, move the joined workstation into the lab OU:

```powershell
Get-ADComputer WS01 | Move-ADObject -TargetPath 'OU=Workstations,OU=Lab,DC=corp,DC=example,DC=test'
```

Sign in on WS01 as `CORP\alex.finance`. Run `whoami`, `whoami /groups` and `Test-ComputerSecureChannel` (the latter from an elevated session). Verify the user is not a local administrator.

## 4. Apply Group Policy

On DC01, open Group Policy Management (`gpmc.msc`). Create a GPO named `Lab-Workstation-Lock` and link it to the Workstations OU. Edit Computer Configuration > Policies > Windows Settings > Security Settings > Local Policies > Security Options > Interactive logon: Machine inactivity limit. Set 300 seconds. Do not modify Default Domain Policy for this exercise.

On WS01, run `gpupdate /force` and then `gpresult /r /scope computer` as an administrator. Check that the GPO appears in the applied list; verify that the workstation locks after the configured idle time.

## 5. Demonstrate least privilege

On DC01, create `C:\LabData\Finance` with a harmless sample file. Using folder Properties > Security, keep SYSTEM and Administrators full control; remove broad inherited user access from this test folder only and grant `CORP\Finance-Readers` Read & execute. Share the folder as `FinanceLab` with Administrators full control and Finance-Readers read access; remove any broad share entries. Do not alter permissions outside the lab folder.

From WS01, sign in separately as `CORP\alex.finance` and `CORP\jamie.support`. Open `\\DC01\FinanceLab`. Expected: Alex can read but not write; Jamie cannot access the share. Log off and back on when changing group membership to refresh the access token.

## 6. Practice help desk troubleshooting

| Ticket | Procedure | Expected outcome |
|---|---|---|
| Forgotten password | Verify identity using a simulated support procedure; reset Alex's password with the command below; require change at next logon. | User can set a new password and authenticate. |
| Disabled account | Disable and re-enable Jamie's account from ADUC or PowerShell; test with fresh online sign-in attempts. | Disabled account cannot establish a fresh domain sign-in; access restored after enabling. |
| DNS misconfiguration | Temporarily set WS01 DNS to an unused address on the isolated subnet; query the AD SRV record. Restore DC01 DNS and flush the cache. | Internal DNS query fails before repair and succeeds after. |

```powershell
# DC01: reset only the synthetic lab user
Set-ADAccountPassword -Identity alex.finance -Reset -NewPassword (Read-Host 'Temporary lab password' -AsSecureString)
Set-ADUser -Identity alex.finance -ChangePasswordAtLogon $true
Disable-ADAccount -Identity jamie.support
# Test fresh sign-in before enabling again
Enable-ADAccount -Identity jamie.support
# WS01: after restoring DNS adapter settings
ipconfig /flushdns
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.corp.example.test
```

## 7. Evidence and results

Use `evidence/results.md` to document actual outcomes, including failures and corrections. Suggested screenshots: AD Users and Computers OU structure, group membership, WS01 domain sign-in, applied GPO, read/denied share tests, and troubleshooting before/after. Redact credentials, real usernames, identifiers and unrelated host details. Do not upload VM disks or passwords. The PDF overview is a design brief until these results are verified.

## References
- [Microsoft Learn: Install AD DS](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/deploy/install-active-directory-domain-services--level-100-/)
- [Microsoft Learn: Install-ADDSForest](https://learn.microsoft.com/powershell/module/addsdeployment/install-addsforest)
- [Microsoft Learn: Active Directory PowerShell module](https://learn.microsoft.com/en-us/powershell/module/activedirectory/)
- [Microsoft Learn: Group Policy overview](https://learn.microsoft.com/en-us/windows-server/identity/ad-ds/manage/group-policy/group-policy-overview)
