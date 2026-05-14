# AD Group Member Export

PowerShell-based Active Directory group auditing tool for exporting group membership details into CSV reports.

## Overview

This script exports Active Directory group members into a CSV report for administrative review and access auditing.

## Features
- Export AD group members to CSV
- Recursive nested group lookup
- Simple and lightweight script
- Supports single-domain environments
- Easy-to-read output format

## Requirements
- Windows PowerShell 5.1 or later
- Active Directory PowerShell Module
- Domain-connected machine
- Read access to Active Directory

## Usage

Update the group name inside the script:

```powershell
$groupName = "Domain Admins"
```

Run the script:

```powershell
.\AD-Group-Member-Export.ps1
```

## Output File

The script generates:

```txt
Group_Members_Report.csv
```

## Example CSV Output

| Name | SamAccountName | ObjectClass |
|---|---|---|
| John Doe | jdoe | user |
| Sarah Smith | ssmith | user |
| IT Support | it_support | group |
| Server01$ | Server01$ | computer |

## Example Use Cases
- Access review audits
- Security group validation
- Nested group membership checks
- User access reporting

## Domain Scope

This script is designed for single-domain Active Directory environments.

It targets the domain of the machine/server where the script is executed.

## Notes
- Recursive lookup is enabled using `-Recursive`
- CSV output can be opened directly in Microsoft Excel
- Script was tested in a lab environment and is intended for administrative and reporting purposes
- Review and validate the script before using it in production environments

## Author

Lokesh Yadav  
Windows System Administrator
