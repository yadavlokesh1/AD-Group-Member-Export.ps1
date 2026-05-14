Import-Module ActiveDirectory

$groupName = "Domain Admins"
$outputPath = "$env:USERPROFILE\Desktop\Group_Members_Report.csv"

$members = Get-ADGroupMember -Identity $groupName -Recursive |
Select-Object Name, SamAccountName, ObjectClass

$members | Export-Csv -Path $outputPath -NoTypeInformation

Write-Host "Group membership report exported to $outputPath"
