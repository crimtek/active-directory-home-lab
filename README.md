# Active Directory Administration & Security Lab

**Isaiah Ficken | Independent IT & Cybersecurity Project**  
**Implementation completed:** December 29, 2026

An isolated, two-machine Windows enterprise lab built to practice systems administration, identity and access management, centralized security policies, resource authorization, and help desk troubleshooting. This repository documents the deployment, test procedures, observed outcomes, and incident resolutions.

[Technical portfolio (PDF)](./Portfolio.pdf) · [Verification log](./evidence/results.md) · [Deployment guide](./docs/Deployment-Guide.md)

## Lab at a glance

| Implementation milestone | Recorded outcome |
|---|---|
| Infrastructure | Domain controller, internal DNS, and domain-joined workstation operational |
| Identity management | Two standard users, dedicated OUs, and role-based group membership |
| Group Policy | 300-second workstation inactivity limit applied and tested |
| Resource security | Read-only access for authorized user; unauthorized access denied |
| Help desk | Three controlled incidents diagnosed, corrected, and retested |

All five hands-on phases are complete. The verification log records 30 passing checks and five closed/resolved incidents, including two encountered during setup and three controlled exercises. Results reflect the lab operator's reported and documented observations; the automatic locking test was observed manually.

## Environment

| System | Operating system / role | IPv4 | Internal DNS |
|---|---|---|---|
| DC01 | Windows Server 2022 Standard Evaluation; AD DS, DNS, lab SMB share | `192.168.56.10/24` | DC01 |
| WS01 | Windows 11 domain workstation | `192.168.56.20/24` | `192.168.56.10` |

- **Hypervisor:** Microsoft Hyper-V, Generation 2 VMs
- **Network:** isolated private virtual switch (`AD-Lab-Switch`); no default gateway
- **Forest/domain:** `corp.example.test`; NetBIOS: `CORP`
- **Security model:** standard domain accounts, scoped Group Policy, security groups, SMB and NTFS permissions

```mermaid
flowchart TD
    H[Hyper-V host] --> S[Private lab switch / 192.168.56.0/24]
    S --> D[DC01 / 192.168.56.10 / AD DS + DNS + FinanceLab]
    S --> W[WS01 / 192.168.56.20 / Windows 11]
    W <-->|Domain authentication and SMB| D
```

## Implementation documentation

| Phase | Focus | Evidence |
|---|---|---|
| 01 | Infrastructure Deployment | [Implementation walkthrough](./evidence/01-infrastructure-deployment/README.md) |
| 02 | Identity & Access Management | [Implementation walkthrough](./evidence/02-identity-access-management/README.md) |
| 03 | Group Policy & Automation | [Implementation walkthrough](./evidence/03-group-policy-automation/README.md) |
| 04 | Least Privilege & Resource Access | [Implementation walkthrough](./evidence/04-least-privilege-resource-access/README.md) |
| 05 | Help Desk Troubleshooting | [Implementation walkthrough](./evidence/05-help-desk-troubleshooting/README.md) |
| 06 | Final Documentation | This README, [portfolio](./Portfolio.pdf), and [verification log](./evidence/results.md) |

## Selected implementation evidence

### Domain integration

Verified workstation identity, domain membership, domain controller discovery, and secure channel integrity using PowerShell. `Test-ComputerSecureChannel` returned `True`.

![WS01 domain membership and secure channel verification](./evidence/01-infrastructure-deployment/04-domain-membership-verification.png)

### Centralized security

Linked `Workstation Security Policy` to the Workstations OU and configured a 300-second machine inactivity limit. Verified the applied policy and effective registry value. Also generated a Group Policy report and exported an Active Directory user audit to CSV.

![Applied GPO and registry verification](./evidence/03-group-policy-automation/04-gpo-verification.png)

### Role-based resource access

Configured `FinanceLab` using layered SMB and NTFS permissions. Alex Finance could read the synthetic quarterly report but could not write to the share. Jamie Support was denied access. Neither test user required administrative rights.

| Principal | Read | Write |
|---|---|---|
| Finance-Readers (Alex) | Allowed | Denied |
| Jamie Support | Denied | Denied |
| Administrators | Configured full control | Configured full control |

![Unauthorized access denied](./evidence/04-least-privilege-resource-access/07-unauthorized-access-denied.png)

### Troubleshooting and recovery

Simulated an incorrect DNS resolver on WS01, compared service-record lookup results with direct LDAP connectivity, restored DC01 as the DNS server, and verified domain connectivity.

![DNS repair verification](./evidence/05-help-desk-troubleshooting/10-dns-repair-verification.png)

## Incident register

| ID | Incident | Type | Status |
|---|---|---|---|
| INC-001 | Intermittent DNS resolution timeouts | Observed | Closed; root cause not recorded |
| INC-002 | Remote sign-in permission denied | Observed | Resolved; exact workaround not recorded |
| INC-003 | Forgotten user password | Controlled exercise | Resolved |
| INC-004 | Disabled user account | Controlled exercise | Resolved |
| INC-005 | DNS misconfiguration | Controlled exercise | Resolved |

See the [verification log](./evidence/results.md) for detailed test results, linked evidence, and lessons learned.

## Reproducing the lab

The [deployment guide](./docs/Deployment-Guide.md) contains configuration procedures. The [initialization script](./scripts/Initialize-Lab.ps1) is an optional fresh-lab bootstrap, not a script to rerun on the completed environment. The [user audit script](./scripts/Export-ADUserAudit.ps1) exports the synthetic lab accounts without modifying them.

Use isolated VMs, licensed or evaluation installation media, unique lab passwords, and non-production data. Review scripts before running them. Do not use this lab configuration as a production security baseline.

## Technical competencies

Active Directory Domain Services · Windows Server · Windows 11 · Hyper-V · DNS · Group Policy · PowerShell · Identity and Access Management · SMB · NTFS · Network Troubleshooting · Technical Support · Incident Documentation

## Scope and limitations

This is an independent learning environment, not a production deployment or penetration test. The SMB share is hosted on the domain controller for lab simplicity; a dedicated file server would ordinarily provide better separation. The lab does not test multi-controller replication, high availability, backup restoration, or enterprise-scale controls. File deletion was not independently tested. The first DNS incident was closed without a documented root cause, and the exact resolution method for the remote sign-in incident was not recorded.

No real employee data or credentials belong in this repository.
