# 获取当前用户信息
Write-Host "当前用户信息："
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$currentUserPrincipal = New-Object System.Security.Principal.WindowsPrincipal($currentUser)

Write-Host "用户名: $($currentUser.Name)"
Write-Host "用户类型: $($currentUser.User)"
Write-Host "是否为管理员: $($currentUserPrincipal.IsInRole([System.Security.Principal.WindowsBuiltInRole]::Administrator))"
Write-Host "认证类型: $($currentUser.AuthenticationType)"
Write-Host "设备名: $env:COMPUTERNAME"
Write-Host "用户域: $env:USERDOMAIN"
Write-Host "用户目录: $env:USERPROFILE"
