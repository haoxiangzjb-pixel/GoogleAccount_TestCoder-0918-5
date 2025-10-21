# PowerShell脚本：获取当前用户信息
Write-Host "获取当前用户信息..."

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取当前用户域（如果适用）
$userdomain = $env:USERDOMAIN
Write-Host "用户域: $userdomain"

# 获取用户全名（如果在AD中设置）
$fullname = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$username'").FullName
if ($fullname) {
    Write-Host "全名: $fullname"
} else {
    Write-Host "全名: 未设置或无法获取"
}

# 获取用户SID
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$userSid = $currentUser.User.Value
Write-Host "用户SID: $userSid"

# 获取当前用户的所有组成员身份
$userGroups = $currentUser.Groups | ForEach-Object {
    try {
        (New-Object System.Security.Principal.SecurityIdentifier($_)).Translate([System.Security.Principal.NTAccount]).Value
    } catch {
        $_.Value
    }
}
Write-Host "用户组:"
$userGroups | ForEach-Object { Write-Host "  - $_" }

# 显示当前工作目录
Write-Host "当前目录: $PWD"

# 显示当前时间戳
Write-Host "查询时间: $(Get-Date)"