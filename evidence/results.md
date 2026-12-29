# Lab Verification Log

**Status:** In progress — Phases 1–3 completed; Phase 4 completion assumed pending operator confirmation; subsequent lab exercises pending.
**Last updated:** December 29, 2026

## Verification Results

| Test | Expected | Actual / Status | Evidence |
|---|---|---|---|
| Static IPv4 configuration | DC01: 192.168.56.10; WS01: 192.168.56.20 | PASS — Static addresses configured | [DC01](./01-infrastructure-deployment/01-static-ipv4-configuration.png), [WS01](./01-infrastructure-deployment/01-static-ipv4-configuration2.png) |
| AD forest creation | corp.example.test; DC01 is a domain controller | PASS — Forest and domain controller verified | [Forest verification](./01-infrastructure-deployment/02-ad-forest-verification.png) |
| DNS hostname resolution | DC01 resolves to 192.168.56.10 | PASS — Correct address returned; prior timeout incident closed | [DNS lookup](./01-infrastructure-deployment/03-dns-resolution.png) |
| Internal DNS SRV lookup | Domain controller discovery records registered | PASS — SRV registration confirmed by basic DNS diagnostics | [DNS diagnostics](./01-infrastructure-deployment/dns-diagnostics.txt) |
| Basic DNS diagnostics | Connectivity, authentication and basic DNS tests pass | PASS | [Diagnostic output](./01-infrastructure-deployment/dns-diagnostics.txt) |
| Domain controller discovery | WS01 locates DC01 | PASS | [Domain verification](./01-infrastructure-deployment/04-domain-membership-verification.png) |
| Workstation registration | WS01 appears in Active Directory | PASS | [Computer registration](./01-infrastructure-deployment/05-ad-computer-registration.png) |
| Secure channel integrity | Test-ComputerSecureChannel returns True | PASS — Returned True | [Secure channel verification](./01-infrastructure-deployment/04-domain-membership-verification.png) |
| OU and user creation | Lab OUs and two enabled users | PASS — Recorded in Phase 2 verification log | [AD object verification](./02-identity-access-management/05-ad-object-verification.png) |
| Domain join and sign-in | WS01 joined; domain users sign in | PASS — Both standard-user sign-ins recorded in Phase 2 verification log | [Alex](./02-identity-access-management/06-alex-domain-authentication.png), [Jamie](./02-identity-access-management/07-jamie-domain-authentication.png) |
| Security group membership | Alex belongs to Finance-Readers; Jamie does not | PASS — Group membership confirmed by lab operator | [Group membership](./02-identity-access-management/03-security-group-membership.png) |
| Workstation OU placement | WS01 is located in Lab/Workstations | PASS — Workstation OU placement confirmed by lab operator | [Workstation OU](./02-identity-access-management/04-workstation-ou.png) |
| GPO creation and scope | Workstation Security Policy linked to Lab/Workstations | PASS — Operator-confirmed | [GPO creation](./03-group-policy-automation/01-gpo-creation.png) |
| Inactivity policy configuration | Machine inactivity limit set to 300 seconds | PASS — Operator-confirmed | [Policy configuration](./03-group-policy-automation/02-inactivity-policy-configuration.png) |
| Group Policy refresh | gpupdate /force completes successfully | PASS — Operator-confirmed | [Policy update](./03-group-policy-automation/03-group-policy-update.png) |
| GPO application | Workstation GPO applied; InactivityTimeoutSecs equals 300 | PASS — Operator-confirmed | [Policy verification](./03-group-policy-automation/04-gpo-verification.png) |
| Automatic workstation locking | WS01 locks after 300 seconds of inactivity | PASS — Operator-confirmed behavioral test | Manual observation; [policy verification](./03-group-policy-automation/04-gpo-verification.png) |
| Group Policy report | Resultant policy HTML report generated | PASS — Operator-confirmed | [Group Policy report](./03-group-policy-automation/group-policy-report.html) |
| PowerShell user audit | Lab user account information exported to CSV | PASS — Operator-confirmed | [Audit screenshot](./03-group-policy-automation/06-powershell-user-audit.png), [CSV report](./03-group-policy-automation/ad-user-audit.csv) |
| Finance directory creation | Finance directory and synthetic test document exist | PASS — Assumed; confirm evidence | [Finance directory](./04-least-privilege-resource-access/01-finance-directory.png) |
| NTFS permissions | Administrators and SYSTEM have full control; Finance-Readers has read-only access | PASS — Assumed; confirm evidence | [NTFS permissions](./04-least-privilege-resource-access/02-ntfs-permissions.png) |
| SMB share permissions | FinanceLab grants Administrators full control and Finance-Readers read access | PASS — Assumed; confirm evidence | [SMB permissions](./04-least-privilege-resource-access/03-smb-share-permissions.png) |
| Access control verification | Share permissions, NTFS ACL and group membership match the lab design | PASS — Assumed; confirm evidence | [PowerShell verification](./04-least-privilege-resource-access/04-access-control-verification.png) |
| Finance-Readers access | Alex reads; cannot write | PASS — Assumed; confirm evidence | [Read test](./04-least-privilege-resource-access/05-authorized-read-access.png), [Write denial](./04-least-privilege-resource-access/06-write-access-denied.png) |
| Unauthorized access | Jamie denied | PASS — Assumed; confirm evidence | [Access denial](./04-least-privilege-resource-access/07-unauthorized-access-denied.png) |
| Password reset | Password change and login succeed | Pending | — |
| Account disable/enable | Fresh sign-in blocked, then restored | Pending | — |
| DNS repair | Lookup fails then succeeds in a controlled troubleshooting exercise | Pending — Separate from closed INC-001 | — |

## Phase 1 — Infrastructure Deployment

**Status:** Completed — Infrastructure deployed and DNS timeout incident closed.

- Deployed DC01 (Windows Server 2022) and WS01 (Windows 11) using Microsoft Hyper-V.
- Configured static IPv4 addresses on an isolated lab network.
- Installed Active Directory Domain Services and DNS.
- Established the corp.example.test forest.
- Joined WS01 to the domain and verified domain controller discovery.
- Confirmed workstation registration and secure channel integrity.
- Passed connectivity, authentication and basic DNS diagnostic tests.

[View Phase 1 implementation documentation](./01-infrastructure-deployment/README.md)

## Phase 2 — Identity & Access Management

**Status:** Completed — All Phase 2 verification checks passed, as confirmed by the lab operator.

- Established a Lab OU hierarchy.
- Provisioned standard domain users Alex Finance and Jamie Support.
- Recorded successful standard-user authentication on WS01.
- Verified Finance-Readers group membership and WS01 placement in the Lab/Workstations OU, as confirmed by the lab operator.

[View Phase 2 implementation documentation](./02-identity-access-management/README.md)

## Phase 3 — Group Policy & Automation

**Status:** Completed — All Phase 3 checks passed as confirmed by the lab operator.

- Created a workstation security GPO and linked it to the Lab/Workstations OU.
- Configured a 300-second machine inactivity limit to lock unattended workstations.
- Refreshed Group Policy on WS01 and verified the applied GPO and effective registry setting.
- Recorded the automatic workstation locking test as passed based on the lab operator's completion confirmation.
- Generated a resultant Group Policy HTML report.
- Used PowerShell to audit Active Directory users and export account information to CSV without modifying directory objects.

[View Phase 3 implementation documentation](./03-group-policy-automation/README.md)

## Phase 4 — Least Privilege & Resource Access

**Status:** Completion assumed from the Phase 4 closeout request; confirm the actual test outcomes against implementation evidence.

- Created the Finance directory and synthetic quarterly report on DC01.
- Configured restricted NTFS permissions and the FinanceLab SMB share.
- Used the Finance-Readers security group to define role-based access.
- Verified the intended share permissions, filesystem ACL and group membership using PowerShell.
- Tested authorized read access and denied write access using Alex Finance's standard domain account.
- Tested denied share access using Jamie Support's standard domain account.

The Phase 4 PASS entries are provisional until the lab operator confirms the results. File deletion was not separately tested.

[View Phase 4 implementation documentation](./04-least-privilege-resource-access/README.md)

## Troubleshooting Notes

### INC-001 — Intermittent DNS Resolution Timeouts

- **Date:** December 28–29, 2026
- **Environment:** Windows Server 2022 / Hyper-V
- **Affected system:** DC01
- **Symptom:** DNS queries showed two-second timeouts before returning the correct address.
- **Diagnosis:** Used nslookup and `dcdiag /test:DNS /DnsBasic /v`.
- **Observed result:** Connectivity, authentication and basic DNS tests passed; required DNS records were found. Incident closure confirmed by the lab operator.
- **Configuration changes:** None confirmed.
- **Root cause:** Not determined.
- **Status:** Closed — December 29, 2026.
- **Lessons learned:** Successful hostname resolution does not rule out response delays.

[View DNS diagnostic output](./01-infrastructure-deployment/dns-diagnostics.txt)

### INC-002 — Remote Desktop Sign-In Permission Denied

- **Date:** December 29, 2026
- **Environment:** Windows 11 / Hyper-V
- **Affected system:** WS01
- **Symptom:** Standard domain user denied remote sign-in.
- **Diagnosis:** The error is consistent with Enhanced Session Mode using Remote Desktop Services and the user lacking remote sign-in permission.
- **Recommended workaround:** Use Basic Session Mode without granting additional privileges.
- **Observed result:** Both standard-user sign-ins are recorded as successful in the verification log; the exact workaround used has not been confirmed.
- **Status:** Standard-user authentication recorded as successful; resolution method to be confirmed.
- **Lessons learned:** Authentication and authorization are distinct; troubleshoot access restrictions before granting additional privileges.

---

Only record verified results. Do not include passwords or sensitive information in public evidence.
