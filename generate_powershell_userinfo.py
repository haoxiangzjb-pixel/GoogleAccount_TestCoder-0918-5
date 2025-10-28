import os
import random
import string

def generate_powershell_script():
    # PowerShell脚本内容 - 获取当前用户信息
    powershell_content = '''# 获取当前用户信息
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
'''
    
    # 生成随机文件名
    random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
    filename = f"{random_name}.ps1"
    
    # 保存PowerShell脚本
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(powershell_content)
    
    print(f"PowerShell脚本已保存到: {filename}")
    return filename

if __name__ == "__main__":
    generate_powershell_script()