# Phase 2 — Identity & Access Management

**Status:** In progress — validation evidence to be confirmed.

## Overview

This phase builds on the `corp.example.test` domain by organizing directory objects, provisioning standard domain accounts, and configuring security group membership in preparation for Group Policy and resource access testing.

## 1. Organizational Units

The planned directory structure separates users, groups, and workstations into dedicated organizational units (OUs).

```text
corp.example.test
└── Lab
    ├── Users
    ├── Groups
    └── Workstations
```

![Organizational units](01-organizational-units.png)

## 2. Domain User Accounts

Two fictional employees are used to simulate different business roles. Both accounts are intended to remain standard domain users.

| Name | Username | Department |
|---|---|---|
| Alex Finance | `alex.finance` | Finance |
| Jamie Support | `jamie.support` | IT Support |

![Domain user accounts](02-domain-user-accounts.png)

## 3. Security Group Membership

The `Finance-Readers` global security group is designed to contain Alex Finance, but not Jamie Support. Resource permissions and access enforcement will be tested in a later phase.

![Finance-Readers membership](03-security-group-membership.png)

## 4. Workstation Organization

WS01 is designated for the `Lab/Workstations` OU, allowing workstation-specific Group Policy settings to be targeted in the next phase.

![Workstation organizational unit](04-workstation-ou.png)

## 5. PowerShell Verification

The following commands provide evidence of directory object creation, enabled accounts, group membership, and workstation placement.

```powershell
Get-ADOrganizationalUnit -Filter * | Select-Object Name, DistinguishedName
Get-ADUser -Filter * -SearchBase "OU=Users,OU=Lab,DC=corp,DC=example,DC=test" | Select-Object Name, SamAccountName, Enabled
Get-ADGroupMember Finance-Readers
Get-ADComputer WS01 | Select-Object Name, DistinguishedName
```

![Active Directory object verification](05-ad-object-verification.png)

## 6. Standard-User Authentication

Sign in to WS01 separately using `CORP\alex.finance` and `CORP\jamie.support`. Verify each session with `hostname`, `whoami`, and `whoami /groups`. Alex should have Finance-Readers membership; Jamie should not.

### Alex Finance

![Alex domain authentication](06-alex-domain-authentication.png)

### Jamie Support

![Jamie domain authentication](07-jamie-domain-authentication.png)

## Troubleshooting — INC-002: Remote Sign-In Permission Denied

- **Symptom:** Windows rejected a standard-user sign-in because the account lacked Remote Desktop Services sign-in rights.
- **Likely cause:** Hyper-V Enhanced Session Mode uses Remote Desktop technology, and the standard user does not have the required remote sign-in permission.
- **Proposed corrective action:** Switch WS01 to Basic Session Mode and retry the domain sign-in without elevating the account's privileges.
- **Resolution status:** Pending confirmation of successful sign-in.
- **Lesson learned:** Successful domain membership does not grant every sign-in right. Authentication and authorization must be considered separately, and unnecessary privileges should not be assigned to bypass an access restriction.

## Next Phase — Group Policy & Automation

Configure and validate a workstation inactivity policy, explore PowerShell administration, and prepare for controlled resource access testing.

[Return to the lab verification log](../results.md)
