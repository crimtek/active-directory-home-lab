# Phase 4 — Least Privilege & Resource Access

**Status:** Completion assumed from the Phase 4 closeout request; confirm the test results against the captured evidence before publishing.

## Overview

This phase extends the `corp.example.test` domain with a restricted SMB file share. The objective is to enforce least privilege through Active Directory security group membership, NTFS permissions, and SMB share permissions, then verify access using two standard domain accounts on WS01.

## 1. Finance Directory Creation

On DC01, create the Finance directory and a synthetic document for testing:

```powershell
New-Item -Path 'C:\LabData\Finance' -ItemType Directory -Force
Set-Content -Path 'C:\LabData\Finance\Quarterly-Report.txt' `
    -Value 'Confidential Finance Department - Synthetic Lab Data'
```

The test document contains no real financial information.

![Finance directory and synthetic report](01-finance-directory.png)

## 2. NTFS Permissions

Configure the Finance folder through **Properties > Security > Advanced**. Disable inheritance, convert inherited permissions to explicit entries, and remove broad access grants. Retain administrative and SYSTEM access, and grant the Finance-Readers group read-only access to the directory and its contents.

| Principal | NTFS permissions |
|---|---|
| SYSTEM | Full control |
| Administrators | Full control |
| CORP\Finance-Readers | Read & execute, List folder contents, Read |
| Other standard domain users | No applicable access grant |

![NTFS permission configuration](02-ntfs-permissions.png)

## 3. SMB Share Permissions

Publish the Finance directory as `FinanceLab` using Advanced Sharing. Remove the Everyone share permission and grant access according to role.

| Setting | Configuration |
|---|---|
| Host | DC01 |
| Share name | FinanceLab |
| Local path | `C:\LabData\Finance` |
| UNC path | `\\DC01\FinanceLab` |
| Administrators | Full control |
| CORP\Finance-Readers | Read |

On the domain controller, the built-in Administrators group may be presented as `CORP\Administrators`. Its well-known SID is `S-1-5-32-544`.

![SMB share permissions](03-smb-share-permissions.png)

Network access is constrained by both the share permissions and NTFS permissions. The absence of an applicable allow permission is sufficient to deny unauthorized users; an explicit deny entry is unnecessary for this design.

## 4. Access Control Verification

Inspect the share, folder ACL and Active Directory group membership using elevated PowerShell on DC01:

```powershell
Get-SmbShare -Name FinanceLab
Get-SmbShareAccess -Name FinanceLab
(Get-Acl 'C:\LabData\Finance').Access |
    Format-Table IdentityReference, FileSystemRights, AccessControlType -AutoSize
Get-ADGroupMember Finance-Readers |
    Select-Object Name, SamAccountName
```

Alex Finance belongs to Finance-Readers; Jamie Support does not. Neither account requires administrative privileges.

![PowerShell access control verification](04-access-control-verification.png)

## 5. Authorized Read Access — Alex Finance

Sign in to WS01 using `CORP\alex.finance` and open a non-elevated PowerShell session:

```powershell
whoami
Get-ChildItem '\\DC01\FinanceLab'
Get-Content '\\DC01\FinanceLab\Quarterly-Report.txt'
```

Expected result: Alex can list the share and read the test document.

![Authorized read access](05-authorized-read-access.png)

## 6. Write Access Restriction — Alex Finance

While signed in as Alex, attempt to create a file in the restricted share:

```powershell
whoami
New-Item -Path '\\DC01\FinanceLab\Write-Test.txt' -ItemType File
```

Expected result: Access is denied. This is an intentional negative authorization test, not an infrastructure failure.

![Denied write access](06-write-access-denied.png)

## 7. Unauthorized Access — Jamie Support

Sign out of Alex's account and sign in to WS01 as `CORP\jamie.support`. In a non-elevated PowerShell session:

```powershell
whoami
Get-ChildItem '\\DC01\FinanceLab'
```

Expected result: Access is denied because Jamie is not a member of Finance-Readers and has no applicable access grant.

![Denied unauthorized access](07-unauthorized-access-denied.png)

## 8. Verification Summary

| Test | Expected outcome | Recorded status |
|---|---|---|
| Finance directory and test file | Directory and synthetic document available | PASS — assumed; confirm evidence |
| NTFS permissions | Administrative full control; Finance-Readers read only | PASS — assumed; confirm evidence |
| SMB share permissions | Administrative full control; Finance-Readers read only | PASS — assumed; confirm evidence |
| Security group and ACL verification | Correct group membership and access grants | PASS — assumed; confirm evidence |
| Alex — read test | Document successfully read | PASS — assumed; confirm evidence |
| Alex — write test | Access denied | PASS — assumed; confirm evidence |
| Jamie — access test | Access denied | PASS — assumed; confirm evidence |

These results are provisional until the lab operator confirms the outcomes. The denial tests validate the effective authorization through SMB, not the isolated behavior of each permission layer. File deletion was not separately tested.

## Next Phase — Help Desk Troubleshooting

Practice password resets, account disable/enable operations, and controlled DNS troubleshooting, documenting symptoms, diagnosis, remediation, and verification.

[Return to the lab verification log](../results.md)
