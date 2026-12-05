Write-Host ""
Write-Host "UPGRADE READINESS CHECK"
Write-Host ""

# Simulate low disk space

$disk = 5

Write-Host "Available Disk Space :" $disk "GB"

if($disk -lt 20)
{
    Write-Host ""
    Write-Host "STATUS : FAILED"
    Write-Host "REASON : INSUFFICIENT DISK SPACE"
}
else
{
    Write-Host ""
    Write-Host "STATUS : SUCCESS"
}