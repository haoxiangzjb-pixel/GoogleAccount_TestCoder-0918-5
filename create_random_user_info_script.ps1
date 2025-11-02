# PowerShell脚本：生成包含获取当前用户信息代码的随机命名.ps1文件

# 生成随机文件名
$randomName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"
Write-Host "正在创建随机命名的PowerShell脚本: $randomName"

# 定义获取当前用户信息的脚本内容
$userInfoScript = @'
# 获取当前用户信息的PowerShell脚本
Write-Host "获取当前用户信息..."

# 获取当前用户名
$username = $env:USERNAME
Write-Host "用户名: $username"

# 获取当前用户域
$domain = $env:USERDOMAIN
Write-Host "用户域: $domain"

# 获取当前用户全名（如果可用）
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent()
$fullName = $currentUser.Name
Write-Host "完整名称: $fullName"

# 获取当前用户SID
$userSID = $currentUser.User.Value
Write-Host "用户SID: $userSID"

# 获取当前用户的主目录
$userProfile = $env:USERPROFILE
Write-Host "用户配置文件目录: $userProfile"

# 获取当前用户的主驱动器
$homeDrive = $env:HOMEDRIVE
$homePath = $env:HOMEPATH
Write-Host "主驱动器: $homeDrive$homePath"

Write-Host "用户信息获取完成！"
'@

# 将脚本内容写入随机命名的文件
$userInfoScript | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "已成功创建文件: $randomName"
Write-Host "文件路径: $(Get-Location)\$randomName"