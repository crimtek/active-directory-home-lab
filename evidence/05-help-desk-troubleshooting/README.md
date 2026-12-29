# Phase 5 — Help Desk Troubleshooting

**Status:** Completed — All three controlled troubleshooting exercises completed, with evidence captured as reported by the lab operator.

## Overview

This phase simulates common help desk incidents within the `corp.example.test` domain. Each exercise follows a repeatable workflow: establish the symptom, diagnose the issue, apply a corrective action, and verify restored functionality. DC01 hosts Active Directory and DNS, while WS01 acts as the domain-joined client.

The following incidents are controlled lab exercises, distinct from the previously encountered INC-001 and INC-002 incidents.

## 1. INC-003 — Forgotten User Password

**Affected account:** `CORP\alex.finance`  
**Objective:** Restore account access through a secure password reset and mandatory password change without granting additional privileges.

### Diagnosis

On DC01, inspect account status and the password timestamp using elevated PowerShell:

```powershell
Get-ADUser alex.finance -Properties LockedOut, PasswordLastSet |
    Select-Object Name, Enabled, LockedOut, PasswordLastSet
```

![Password reset diagnosis](01-password-reset-diagnosis.png)

### Corrective action

After simulated identity verification, reset the password using secure input and require a password change at the next sign-in:

```powershell
Set-ADAccountPassword -Identity alex.finance -Reset -NewPassword (Read-Host "Temporary password" -AsSecureString)
Set-ADUser -Identity alex.finance -ChangePasswordAtLogon $true
```

Sign in to WS01 using Basic Session Mode and complete the required password change. No actual passwords are included in the documentation.

![Mandatory password change prompt](02-password-change-required.png)

### Resolution verification

From Alex's standard-user session on WS01:

```powershell
hostname
whoami
```

![Successful authentication following password reset](03-password-reset-verification.png)

**Recorded result:** PASS — Password change and subsequent domain sign-in completed, as reported by the lab operator.

## 2. INC-004 — Disabled User Account

**Affected account:** `CORP\jamie.support`  
**Objective:** Diagnose a disabled account, reproduce the sign-in restriction, and restore authorized access.

### Fault introduction and diagnosis

With Jamie signed out of WS01, disable the test account on DC01 and inspect its status:

```powershell
Disable-ADAccount -Identity jamie.support
Get-ADUser jamie.support | Select-Object Name, Enabled
```

![Disabled account verification](04-disabled-account-verification.png)

Attempt a fresh domain sign-in as Jamie while WS01 can communicate with DC01. The expected result is a disabled-account sign-in rejection.

![Disabled account sign-in denied](05-disabled-account-sign-in-denied.png)

### Corrective action

On DC01, re-enable the account and confirm that the account is enabled:

```powershell
Enable-ADAccount -Identity jamie.support
Get-ADUser jamie.support | Select-Object Name, Enabled
```

![Account restoration](06-account-restoration.png)

### Resolution verification

Sign in as Jamie on WS01 and verify the session identity:

```powershell
hostname
whoami
```

![Restored domain authentication](07-restored-domain-authentication.png)

**Recorded result:** PASS — Disabled-account sign-in restriction and subsequent account restoration verified, as reported by the lab operator.

## 3. INC-005 — DNS Misconfiguration

**Affected system:** WS01  
**Objective:** Distinguish a name-resolution failure from a network connectivity problem, restore the correct DNS settings, and verify domain connectivity.

### Working baseline

On WS01, use elevated PowerShell to inspect DNS client settings and query the Active Directory LDAP service record:

```powershell
Get-DnsClientServerAddress -AddressFamily IPv4
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.corp.example.test -DnsOnly
```

The correct IPv4 DNS server is DC01 at `192.168.56.10`.

![Working DNS baseline](08-dns-baseline.png)

### Fault introduction and diagnosis

Temporarily configure WS01 to use the unused lab address `192.168.56.254` as its DNS server. The commands below assume the adapter is named `Ethernet`; use `Get-NetAdapter` to identify the actual alias if necessary.

```powershell
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses "192.168.56.254"
ipconfig /flushdns
Get-DnsClientServerAddress -AddressFamily IPv4
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.corp.example.test -DnsOnly
Test-NetConnection 192.168.56.10 -Port 389
```

The diagnosis combines the incorrect DNS configuration, failed service-record lookup, and a direct LDAP connectivity test in one evidence capture. Successful connectivity to the domain controller by IP while DNS resolution fails narrows the fault to the resolver configuration.

![DNS failure and connectivity diagnosis](09-dns-failure-diagnosis.png)

### Corrective action and resolution verification

Restore DC01 as the preferred DNS server, clear the resolver cache, and repeat the DNS and secure channel tests:

```powershell
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses "192.168.56.10"
ipconfig /flushdns
Get-DnsClientServerAddress -AddressFamily IPv4
Resolve-DnsName -Type SRV _ldap._tcp.dc._msdcs.corp.example.test -DnsOnly
Test-ComputerSecureChannel -Verbose
```

Expected results: the internal LDAP SRV query resolves to DC01 and the secure channel test returns `True`.

![DNS repair and domain connectivity verification](10-dns-repair-verification.png)

**Recorded result:** PASS — Correct DNS configuration and domain connectivity restored, as reported by the lab operator. This controlled incident is separate from INC-001.

## 4. Verification Summary

| Test | Expected outcome | Recorded status |
|---|---|---|
| Password reset and mandatory change | Alex changes the password and successfully signs in | PASS |
| Disabled account | Jamie's fresh online domain sign-in is denied | PASS |
| Account restoration | Jamie successfully signs in after re-enabling the account | PASS |
| DNS baseline | Internal LDAP SRV record resolves | PASS |
| DNS fault diagnosis | Incorrect resolver causes lookup failure; direct LDAP connectivity remains available | PASS |
| DNS repair and secure channel | Correct resolver restored, SRV query succeeds, secure channel healthy | PASS |

Results are recorded from the lab operator's completion report; the screenshots are maintained as implementation evidence. These controlled incidents are closed. No user passwords are published.

## Next Phase — Final Documentation

Consolidate the implementation evidence, verification log, incident resolutions, and technical portfolio into the final project documentation.

[Return to the lab verification log](../results.md)
