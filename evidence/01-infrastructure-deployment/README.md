
# Phase 1 — Infrastructure Deployment

**Status:** Deployed — DNS performance investigation ongoing.

## Overview

Deployment of a virtual enterprise environment using Microsoft Hyper-V, Windows Server 2022, Windows 11, Active Directory Domain Services, and DNS.

## 1. Static IPv4 Configuration

Configured static IPv4 addresses for DC01 and WS01 on an isolated Hyper-V virtual network.

### DC01 — Domain Controller

![DC01 Network Configuration](01-static-ipv4-configuration.png)

### WS01 — Workstation

![WS01 Network Configuration](01-static-ipv4-configuration2.png)

## 2. Active Directory Forest

Established the corp.example.test forest and promoted DC01 to a domain controller.

![Forest Verification](02-ad-forest-verification.png)

## 3. DNS Resolution

Verified hostname resolution. Initial queries experienced intermittent timeouts, although basic DNS diagnostics passed.

![DNS Resolution](03-dns-resolution.png)

[View DNS diagnostic results](dns-diagnostics.txt)

## 4. Domain Membership

Successfully joined WS01 to the domain and verified domain controller discovery using PowerShell.

![Domain Membership](04-domain-membership-verification.png)

## 5. Active Directory Computer Registration

Confirmed WS01 was registered within Active Directory Users and Computers.

![Computer Registration](05-ad-computer-registration.png)

## Next Phase

- Organizational units
- User provisioning
- Security groups
- Identity and access management
