#!/bin/bash

# 模拟网络请求并生成随机命名的.kt文件的脚本

echo "模拟发起网络请求..."
sleep 1  # 模拟网络延迟
response="模拟的网络响应数据: $(date)"
echo "收到响应: $response"

# 生成随机文件名
random_number=$((RANDOM * RANDOM))
filename="NetworkResult_${random_number}.kt"

# 创建包含网络响应内容的.kt文件
cat > "/workspace/$filename" << EOF
// 网络请求结果
// 生成时间: $(date)

val networkResponse = "$response"

fun printResponse() {
    println("网络请求结果: \$networkResponse")
}

fun main() {
    printResponse()
}
EOF

echo "内容已保存到文件: /workspace/$filename"
echo "完成!"