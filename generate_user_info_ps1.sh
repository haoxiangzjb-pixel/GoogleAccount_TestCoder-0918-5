#!/bin/bash

# 获取当前用户信息
USERNAME=$(whoami)
USER_ID=$(id -u)
GROUP_ID=$(id -g)
HOME_DIR=$(eval echo ~$USERNAME)
SHELL=$(getent passwd $USERNAME | cut -d: -f7)
HOSTNAME=$(hostname)

# 生成随机文件名 (模拟PowerShell的随机命名)
RANDOM_FILE="user_info_$(date +%s).ps1"

# 创建PowerShell脚本内容
cat > "$RANDOM_FILE" << EOF
# Current User Information (Generated on $(date))
\$userInfo = @{
    "UserName" = "$USERNAME"
    "UserID" = "$USER_ID"
    "GroupID" = "$GROUP_ID"
    "HomeDirectory" = "$HOME_DIR"
    "Shell" = "$SHELL"
    "Hostname" = "$HOSTNAME"
}

# Output the user information
Write-Host "Current User Information:"
foreach (\$key in \$userInfo.Keys) {
    Write-Host "\$key : \$(\$userInfo[\$key])"
}
EOF

echo "PowerShell script with user information has been saved to: $RANDOM_FILE"
ls -la "$RANDOM_FILE"