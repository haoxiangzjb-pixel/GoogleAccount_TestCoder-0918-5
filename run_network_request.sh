#!/bin/bash

# 模拟Kotlin协程网络请求并生成随机命名的.kt文件的脚本

echo "模拟使用Kotlin协程发起网络请求..."

# 使用curl发起网络请求
echo "发起网络请求到 https://jsonplaceholder.typicode.com/posts/1..."
response=$(curl -s https://jsonplaceholder.typicode.com/posts/1)
status_code=$?

if [ $status_code -eq 0 ]; then
    echo "网络请求成功"
    
    # 生成随机文件名（使用时间戳和随机数确保唯一性）
    random_filename="network_response_$(date +%s)_$$.kt"
    
    # 创建包含响应内容的.kt文件
    cat > "$random_filename" << EOF
/*
 * 网络请求响应内容
 * 生成时间: $(date)
 * 响应长度: $(echo "$response" | wc -c) 字符
 */

object NetworkResponse {
    const val statusCode = "200 OK"
    const val responseTime = "$(date)"
    
    val content = """T
$response
"""T
}
EOF

    echo "响应已保存到文件: $random_filename"
    echo "文件内容预览:"
    echo "------------------------"
    head -10 "$random_filename"
    echo "..."
    echo "------------------------"
    echo "完整文件已生成: $PWD/$random_filename"
else
    echo "网络请求失败"
    exit 1
fi