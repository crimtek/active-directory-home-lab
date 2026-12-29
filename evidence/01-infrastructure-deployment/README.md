# Phase 1 — Infrastructure Deployment

**Status:** Completed — infrastructure operational; INC-001 closed.

## Overview

Deployed an isolated virtual Windows enterprise environment using Microsoft Hyper-V, Windows Server 2022, Windows 11, Active Directory Domain Services, and DNS.

## 1. Static IPv4 Configuration

Configured static IPv4 addresses on the isolated `AD-Lab-Switch` network. Both VMs use the `192.168.56.0/24` subnet without a default gateway.

### DC01 — Domain Controller

![DC01 Network Configuration](01-static-ipv4-configuration.png)

### WS01 — Workstation

![WS01 Network Configuration](01-static-ipv4-configuration2.png)

## 2. Active Directory Forest

Established the `corp.example.test` forest and promoted DC01 to a domain controller.

![Forest verification](02-ad-forest-verification.png)

## 3. DNS Resolution

Verified that `dc01.corp.example.test` resolves to `192.168.56.10`. Initial queries experienced intermittent timeouts. Connectivity, authentication, and basic DNS diagnostics passed; the required host, SOA and LDAP service records were present.

![Initial DNS resolution and observed timeouts](03-dns-resolution.png)

[View DNS diagnostic results](dns-diagnostics.txt)

**INC-001:** Closed on December 29, 2026, as confirmed by the lab operator. The exact root cause and corrective action were not recorded. This historical screenshot is retained to document the original symptom.

## 4. Domain Membership and Secure Channel

Joined WS01 to the domain and verified its hostname, authenticated identity, domain membership, domain controller discovery, and secure channel integrity using PowerShell.

```powershell
hostname
whoami
(Get-CimInstance Win32_ComputerSystem).Domain
nltest /dsgetdc:corp.example.test
Test-ComputerSecureChannel -Verbose
```

![Domain membership and secure channel verification](04-domain-membership-verification.png)

`Test-ComputerSecureChannel` returned `True`.

## 5. Active Directory Computer Registration

Confirmed WS01 was registered in Active Directory Users and Computers.

![Computer registration](05-ad-computer-registration.png)

## Verification Summary

| Test | Status |
|---|---|
| Static IPv4 configuration | PASS |
| Active Directory forest creation | PASS |
| DNS hostname resolution | PASS |
| Internal DNS service records | PASS |
| Basic DNS diagnostics | PASS |
| Domain controller discovery | PASS |
| Workstation registration | PASS |
| Secure channel integrity | PASS |

[Next phase: Identity & Access Management](../02-identity-access-management/README.md) · [Return to the lab verification log](../results.md)
