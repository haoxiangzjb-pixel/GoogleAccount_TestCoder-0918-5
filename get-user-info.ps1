# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    LogonServer = $env:LOGONSERVER
    CurrentDirectory = Get-Location
    Date = Get-Date
}

# 显示当前用户信息
Write-Host "当前用户信息："
$currentUserInfo | Format-List

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# 将用户信息保存到随机命名的.ps1文件中
$scriptContent = @"
# 保存的用户信息 - 生成时间: $($currentUserInfo.Date)
`$userInfo = @{
    UserName = '$($currentUserInfo.UserName)'
    UserDomain = '$($currentUserInfo.UserDomain)'
    ComputerName = '$($currentUserInfo.ComputerName)'
    HomeDirectory = '$($currentUserInfo.HomeDirectory)'
    UserProfile = '$($currentUserInfo.UserProfile)'
    LogonServer = '$($currentUserInfo.LogonServer)'
    CurrentDirectory = '$($currentUserInfo.CurrentDirectory)'
}
"@

# 保存到文件
$scriptContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"