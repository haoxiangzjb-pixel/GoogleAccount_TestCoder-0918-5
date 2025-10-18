# PowerShell脚本：获取当前用户信息并保存到随机命名的.ps1文件中

# 获取当前用户信息
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$env:USERNAME'").SID
    HomeDirectory = $env:USERPROFILE
    CurrentDate = Get-Date
}

# 显示当前用户信息
Write-Host "当前用户信息："
Write-Host "用户名: $($currentUserInfo.UserName)"
Write-Host "用户域: $($currentUserInfo.UserDomain)"
Write-Host "计算机名: $($currentUserInfo.ComputerName)"
Write-Host "用户SID: $($currentUserInfo.UserSID)"
Write-Host "主目录: $($currentUserInfo.HomeDirectory)"
Write-Host "当前日期: $($currentUserInfo.CurrentDate)"

# 生成随机文件名
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# 将用户信息保存到随机命名的文件中
$content = @"
# 保存的用户信息 - $(Get-Date)
`$savedUserInfo = @{
    UserName = '$($currentUserInfo.UserName)'
    UserDomain = '$($currentUserInfo.UserDomain)'
    ComputerName = '$($currentUserInfo.ComputerName)'
    UserSID = '$($currentUserInfo.UserSID)'
    HomeDirectory = '$($currentUserInfo.HomeDirectory)'
    CurrentDate = '$($currentUserInfo.CurrentDate)'
}
"@

# 保存到当前目录下的随机命名文件
$content | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "用户信息已保存到文件: $randomFileName"