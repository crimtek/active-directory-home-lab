# Lab Verification Log

**Status:** In progress — Phase 1 deployed; Phase 2 configuration and standard-user authentication recorded.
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
| Security group membership | Alex belongs to Finance-Readers; Jamie does not | Pending evidence review | [Group membership](./02-identity-access-management/03-security-group-membership.png) |
| Workstation OU placement | WS01 is located in Lab/Workstations | Pending evidence review | [Workstation OU](./02-identity-access-management/04-workstation-ou.png) |
| GPO application | 300-second inactivity policy applied | Pending | — |
| Finance-Readers access | Alex reads; cannot write | Pending | — |
| Unauthorized access | Jamie denied | Pending | — |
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

**Status:** OU and user creation and standard-user sign-in recorded as passed; group membership and workstation placement evidence to be checked.

- Established a Lab OU hierarchy.
- Provisioned standard domain users Alex Finance and Jamie Support.
- Recorded successful standard-user authentication on WS01.
- Configured the Finance-Readers group and workstation OU as part of the phase; verify the corresponding evidence before marking these checks as passed.

[View Phase 2 implementation documentation](./02-identity-access-management/README.md)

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
