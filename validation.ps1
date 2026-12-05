$os = (Get-ComputerInfo).WindowsProductName
$disk = [math]::Round((Get-PSDrive C).Free / 1GB,2)
$service = (Get-Service Spooler).Status

if($disk -lt 20)
{
    $status = "FAILED"
}
else
{
    $status = "SUCCESS"
}

$output = @"

WINDOWS VALIDATION REPORT

Operating System : $os

Free Disk Space : $disk GB

Spooler Service : $service

Status : $status

"@

Write-Host $output

$output | Out-File C:\Scripts\report.txt