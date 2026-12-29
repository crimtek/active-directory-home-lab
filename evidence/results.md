# Lab Verification Log

**Status:** In Progress — Infrastructure deployed.
**Last updated:** December 29, 2026

## Verification Results

| Test | Expected | Actual / Status | Evidence |
|---|---|---|---|
| Internal DNS SRV lookup | DC01 resolves | PASS — SRV registration confirmed; intermittent query delays remain | dns-diagnostics.txt |
| OU and user creation | Lab OUs and two enabled users | Pending | — |
| Domain join and sign-in | WS01 joined; domain user signs in | PASS — Domain joined and administrator authenticated; standard-user login pending | 04-domain-membership-verification.webp |
| GPO application | 300-second inactivity policy applied | Pending | — |
| Finance-Readers access | Alex reads; cannot write | Pending | — |
| Unauthorized access | Jamie denied | Pending | — |
| Password reset | Password change and login succeed | Pending | — |
| Account disable/enable | Fresh sign-in blocked, then restored | Pending | — |
| DNS repair | Lookup fails then succeeds | Pending | — |

## Infrastructure Deployment

- Deployed DC01 and WS01 using Microsoft Hyper-V.
- Configured static IPv4 addressing.
- Installed Active Directory Domain Services and DNS.
- Established the corp.example.test forest.
- Successfully joined WS01 to the domain.
- Verified domain controller discovery and authentication.
- Passed basic DNS diagnostic testing.

[View implementation evidence](./01-infrastructure-deployment/)

## Troubleshooting Log

### INC-001 — Intermittent DNS Resolution Timeouts

- **Date:** December 28–29, 2026
- **Environment:** Windows Server 2022 / Hyper-V
- **Symptom:** Intermittent DNS query timeouts despite successful hostname resolution.
- **Diagnosis:** Ran nslookup and DCDiag to investigate DNS functionality.
- **Change made:** None yet.
- **Observed result:** Authentication and basic DNS diagnostics passed.
- **Root cause:** Not yet determined.
- **Status:** Under investigation.
- **Lessons learned:** Successful DNS resolution does not necessarily indicate optimal DNS performance.

[DNS diagnostic output](./01-infrastructure-deployment/dns-diagnostics.txt)
