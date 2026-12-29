# Phase 3 — Group Policy & Automation

**Status:** Completed — implementation and validation confirmed by the lab operator on December 29, 2026.

## Overview

This phase extends the `corp.example.test` domain with centralized workstation security and PowerShell-based account auditing. The objective is to enforce a five-minute inactivity lock on WS01 through Group Policy and automate the export of Active Directory user information.

## 1. Group Policy Creation and Scope

Created the `Workstation Security Policy` GPO on DC01 and linked it to the `Lab/Workstations` organizational unit, which contains WS01. Scoping the GPO to this OU avoids applying the workstation-specific setting to the domain controller or unrelated directory objects.

![Workstation GPO creation and OU link](01-gpo-creation.png)

## 2. Workstation Inactivity Policy

Configured the following computer policy in Group Policy Management Editor:

```text
Computer Configuration > Policies > Windows Settings
> Security Settings > Local Policies > Security Options
> Interactive logon: Machine inactivity limit
```

| Setting | Configuration |
|---|---|
| Machine inactivity limit | 300 seconds (5 minutes) |
| Target | WS01, through the Workstations OU |
| Security objective | Lock unattended workstations |

![Inactivity policy configuration](02-inactivity-policy-configuration.png)

## 3. Group Policy Update

Refreshed Group Policy on WS01 using elevated PowerShell:

```powershell
gpupdate /force
```

![Group Policy update](03-group-policy-update.png)

## 4. Policy Verification

Verified the applied computer GPO and the effective inactivity timeout on WS01:

```powershell
gpresult /r /scope computer
Get-ItemPropertyValue -Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' -Name 'InactivityTimeoutSecs'
```

The intended effective timeout is `300` seconds.

![Applied GPO and registry verification](04-gpo-verification.png)

### Behavioral Test

The workstation inactivity-lock test is recorded as passed based on the lab operator's confirmation of Phase 3 completion. A separate lock-screen image is not included because a static screenshot cannot establish the elapsed idle time or the cause of the lock.

### Resultant Group Policy Report

Generated an HTML report on WS01 with:

```powershell
gpresult /h "$env:USERPROFILE\Desktop\group-policy-report.html" /f
```

[View Group Policy report](group-policy-report.html)

## 5. PowerShell User Audit

Used the Active Directory PowerShell module on DC01 to query the Lab Users OU and export account information to CSV. The audit is read-only and does not change user accounts or permissions.

```powershell
Import-Module ActiveDirectory

$SearchBase = 'OU=Users,OU=Lab,DC=corp,DC=example,DC=test'
$AuditPath = "$env:USERPROFILE\Desktop\ad-user-audit.csv"

Get-ADUser -Filter * -SearchBase $SearchBase `
    -Properties Enabled, Department, PasswordLastSet |
    Select-Object Name, SamAccountName, Enabled, Department, PasswordLastSet |
    Export-Csv -Path $AuditPath -NoTypeInformation

Import-Csv -Path $AuditPath | Format-Table -AutoSize
```

![PowerShell user audit](05-powershell-user-audit.png)

[View Active Directory user audit CSV](ad-user-audit.csv)

## 6. Verification Summary

| Test | Result |
|---|---|
| Workstation GPO creation and OU link | PASS |
| 300-second inactivity policy | PASS |
| Group Policy refresh and application | PASS |
| Effective policy verification | PASS |
| Automatic workstation locking | PASS — operator-confirmed behavioral test |
| Group Policy report generation | PASS |
| PowerShell user audit and CSV export | PASS |

Results reflect the lab operator's completion confirmation. See the associated screenshots and reports for implementation evidence.

## Next Phase — Least Privilege & Resource Access

Configure share and NTFS permissions for a finance resource, then validate authorized read-only access for Alex Finance and denied access for Jamie Support.

[Return to the lab verification log](../results.md)
