$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$targetDir = 'C:\Users\user\source\repos\Agent1\data'
if (!(Test-Path -Path $targetDir)) { New-Item -ItemType Directory -Path $targetDir }
$fileName = "PCinfo_$($timestamp).txt"
$filePath = Join-Path $targetDir $fileName

$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor
$cs = Get-CimInstance Win32_ComputerSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

$info = @(
    "Timestamp: $(Get-Date)"
    "Computer Name: $env:COMPUTERNAME"
    "OS Name: $($os.Caption)"
    "OS Version: $($os.Version)"
    "CPU: $($cpu.Name)"
    "Total Memory (GB): $([Math]::Round($cs.TotalPhysicalMemory / 1GB, 2))"
    "C: Drive Free Space (GB): $([Math]::Round($disk.FreeSpace / 1GB, 2))"
    "C: Drive Total Size (GB): $([Math]::Round($disk.Size / 1GB, 2))"
)

$info | Out-File -FilePath $filePath -Encoding utf8
Write-Host "PC info saved to $filePath"
