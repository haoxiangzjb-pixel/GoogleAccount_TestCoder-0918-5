import os
import random
import string
import getpass
import platform
from datetime import datetime

def get_current_user_info():
    """获取当前用户信息"""
    user_info = {
        'username': getpass.getuser(),
        'hostname': platform.node(),
        'platform': platform.platform(),
        'cwd': os.getcwd(),
        'home_dir': os.path.expanduser('~'),
        'date': datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    }
    return user_info

def generate_random_filename():
    """生成随机的.ps1文件名"""
    random_num = random.randint(1000, 9999)
    random_string = ''.join(random.choices(string.ascii_lowercase, k=5))
    return f"UserInfo_{random_string}_{random_num}.ps1"

def create_powershell_script(user_info, filename):
    """创建PowerShell脚本内容"""
    ps_script = """# 保存的用户信息 - 生成时间: {date}
$userInfo = @{{ 
    UserName = '{username}'
    ComputerName = '{hostname}'
    Platform = '{platform}'
    CurrentDirectory = '{cwd}'
    HomeDirectory = '{home_dir}'
    Date = '{date}'
}}

Write-Host "用户信息："
$userInfo
""".format(
        date=user_info['date'],
        username=user_info['username'],
        hostname=user_info['hostname'],
        platform=user_info['platform'],
        cwd=user_info['cwd'],
        home_dir=user_info['home_dir']
    )
    
    with open(filename, 'w', encoding='utf-8') as f:
        f.write(ps_script)
    
    print(f"PowerShell脚本已创建: {filename}")
    print(f"内容:\\n{ps_script}")

if __name__ == "__main__":
    # 获取当前用户信息
    user_info = get_current_user_info()
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    
    # 创建PowerShell脚本
    create_powershell_script(user_info, random_filename)
    
    print(f"完成！用户信息已保存到随机命名的.ps1文件: {random_filename}")