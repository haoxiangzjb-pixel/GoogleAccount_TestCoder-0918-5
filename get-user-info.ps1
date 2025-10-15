# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserPrincipalName = (Get-WmiObject -Class Win32_ComputerSystem).UserName
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
}

# 显示当前用户信息
Write-Host "当前用户信息：" -ForegroundColor Green
$currentUserInfo | Format-List

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# 将用户信息保存到随机命名的文件中
$fullPath = Join-Path $PSScriptRoot $randomFileName
$currentUserInfo | Out-File -FilePath $fullPath -Encoding UTF8

Write-Host "用户信息已保存到: $fullPath" -ForegroundColor Green

# 输出文件内容作为验证
Write-Host "`n保存的文件内容：" -ForegroundColor Yellow
Get-Content $fullPath