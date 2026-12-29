# Lab Verification Log

**Status:** Hands-on implementation complete — Phases 1–5 passed; Phase 6 documentation prepared for publication.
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
| Finance directory creation | Finance directory and synthetic test document exist | PASS — Evidence confirmed | [Finance directory](./04-least-privilege-resource-access/01-finance-directory.png) |
| NTFS permissions | Administrators and SYSTEM have full control; Finance-Readers has read-only access | PASS — Evidence confirmed | [NTFS permissions](./04-least-privilege-resource-access/02-ntfs-permissions.png) |
| SMB share permissions | FinanceLab grants Administrators full control and Finance-Readers read access | PASS — Evidence confirmed | [SMB permissions](./04-least-privilege-resource-access/03-smb-share-permissions.png) |
| Access control verification | Share permissions, NTFS ACL and group membership match the lab design | PASS — Evidence confirmed | [PowerShell verification](./04-least-privilege-resource-access/04-access-control-verification.png) |
| Finance-Readers access | Alex reads; cannot write | PASS — Evidence confirmed | [Read test](./04-least-privilege-resource-access/05-authorized-read-access.png), [Write denial](./04-least-privilege-resource-access/06-write-access-denied.png) |
| Unauthorized access | Jamie denied | PASS — Evidence confirmed | [Access denial](./04-least-privilege-resource-access/07-unauthorized-access-denied.png) |
| Password reset | Password change and login succeed | PASS — Operator-reported completion | [Diagnosis](./05-help-desk-troubleshooting/01-password-reset-diagnosis.png), [Password change](./05-help-desk-troubleshooting/02-password-change-required.png), [Sign-in verification](./05-help-desk-troubleshooting/03-password-reset-verification.png) |
| Account disable/enable | Fresh sign-in blocked, then restored | PASS — Operator-reported completion | [Disabled status](./05-help-desk-troubleshooting/04-disabled-account-verification.png), [Sign-in denial](./05-help-desk-troubleshooting/05-disabled-account-sign-in-denied.png), [Restoration](./05-help-desk-troubleshooting/06-account-restoration.png), [Authentication](./05-help-desk-troubleshooting/07-restored-domain-authentication.png) |
| DNS baseline | Internal LDAP SRV lookup succeeds | PASS — Operator-reported completion | [DNS baseline](./05-help-desk-troubleshooting/08-dns-baseline.png) |
| DNS fault diagnosis | Incorrect resolver causes lookup failure while direct LDAP connectivity remains available | PASS — Operator-reported completion | [Fault diagnosis](./05-help-desk-troubleshooting/09-dns-failure-diagnosis.png) |
| DNS repair | Correct resolver restored, lookup succeeds and secure channel healthy | PASS — Operator-reported completion; separate from INC-001 | [Repair verification](./05-help-desk-troubleshooting/10-dns-repair-verification.png) |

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

**Status:** Completed — All Phase 4 verification checks passed, with evidence confirmed by the lab operator.

- Created the Finance directory and synthetic quarterly report on DC01.
- Configured restricted NTFS permissions and the FinanceLab SMB share.
- Used the Finance-Readers security group to define role-based access.
- Verified the intended share permissions, filesystem ACL and group membership using PowerShell.
- Tested authorized read access and denied write access using Alex Finance's standard domain account.
- Tested denied share access using Jamie Support's standard domain account.

All Phase 4 verification results are confirmed. File deletion was not separately tested.

[View Phase 4 implementation documentation](./04-least-privilege-resource-access/README.md)

## Phase 5 — Help Desk Troubleshooting

**Status:** Completed — All three controlled exercises completed, with screenshots captured as reported by the lab operator.

- Simulated a forgotten password for Alex Finance and performed an administrative password reset with a mandatory password change at next sign-in.
- Verified restored standard-user authentication on WS01.
- Simulated a disabled account for Jamie Support, reproduced the sign-in restriction, re-enabled the account, and verified restored access.
- Established a DNS baseline, introduced an incorrect resolver on WS01, and used DNS and direct LDAP connectivity tests to isolate the fault.
- Restored the correct DNS server and verified internal name resolution and domain connectivity.
- Recorded all three controlled incident resolutions without granting additional user privileges.

[View Phase 5 implementation documentation](./05-help-desk-troubleshooting/README.md)

## Phase 6 — Final Documentation

**Status:** Documentation prepared — publication and final repository link checks remain to be completed by the lab operator.

- Consolidated all 30 recorded verification checks into this central log.
- Consolidated the five incident records: two observed incidents and three controlled exercises, all closed or resolved.
- Prepared a final root README, updated technical portfolio, and reproducible deployment guide.
- Retained the original evidence and implementation walkthroughs for Phases 1–5.
- Preserved the distinction between observed results, operator-confirmed results, and unrecorded root causes.

[Project overview](../README.md) · [Technical portfolio](../Portfolio.pdf) · [Deployment guide](../docs/Deployment-Guide.md)

Final publication checks: confirm the evidence links render on GitHub, review reports and screenshots for sensitive data, and replace the original proposed-design portfolio with the final PDF.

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
- **Status:** Resolved — confirmed by the lab operator; exact resolution method not recorded.
- **Lessons learned:** Authentication and authorization are distinct; troubleshoot access restrictions before granting additional privileges.

### INC-003 — Forgotten User Password (Controlled Exercise)

- **Date:** December 29, 2026
- **Affected account:** Alex Finance
- **Symptom:** Simulated forgotten domain password.
- **Diagnosis:** Inspected account status, lockout status and password timestamp using PowerShell.
- **Corrective action:** Reset the password securely and required a password change at next sign-in.
- **Observed result:** Successful password change and restored domain sign-in, as reported by the lab operator.
- **Status:** Resolved.
- **Lessons learned:** Verify identity before resetting passwords; use secure input and preserve standard-user privileges.

[Diagnosis](./05-help-desk-troubleshooting/01-password-reset-diagnosis.png) · [Resolution evidence](./05-help-desk-troubleshooting/03-password-reset-verification.png)

### INC-004 — Disabled User Account (Controlled Exercise)

- **Date:** December 29, 2026
- **Affected account:** Jamie Support
- **Symptom:** Domain sign-in denied after intentionally disabling the test account.
- **Root cause:** Active Directory account disabled as part of the exercise.
- **Corrective action:** Re-enabled the account and confirmed enabled status.
- **Observed result:** Restored domain authentication, as reported by the lab operator.
- **Status:** Resolved.
- **Lessons learned:** Inspect account status and confirm authorization before restoring access; validate with a fresh sign-in.

[Sign-in denial](./05-help-desk-troubleshooting/05-disabled-account-sign-in-denied.png) · [Resolution evidence](./05-help-desk-troubleshooting/07-restored-domain-authentication.png)

### INC-005 — DNS Misconfiguration (Controlled Exercise)

- **Date:** December 29, 2026
- **Affected system:** WS01
- **Symptom:** Internal DNS lookup failure following a simulated DNS configuration fault.
- **Root cause:** Workstation configured with an incorrect DNS server (`192.168.56.254`).
- **Diagnosis:** Compared DNS client configuration, LDAP SRV lookup results and direct connectivity to DC01 on TCP port 389.
- **Corrective action:** Restored DNS to `192.168.56.10` and flushed the resolver cache.
- **Observed result:** Internal DNS resolution and domain connectivity restored, as reported by the lab operator.
- **Status:** Resolved — separate from INC-001.
- **Lessons learned:** Direct IP connectivity and DNS resolution are separate checks; validate both before changing unrelated network settings.

[Baseline](./05-help-desk-troubleshooting/08-dns-baseline.png) · [Diagnosis](./05-help-desk-troubleshooting/09-dns-failure-diagnosis.png) · [Resolution evidence](./05-help-desk-troubleshooting/10-dns-repair-verification.png)

---

Only record verified results. Do not include passwords or sensitive information in public evidence.
