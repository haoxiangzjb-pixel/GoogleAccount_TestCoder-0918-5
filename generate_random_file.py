import random
import string
import os

def generate_random_filename(extension=".scala"):
    """生成随机文件名"""
    letters = string.ascii_lowercase + string.digits
    random_name = ''.join(random.choice(letters) for i in range(10))
    return f"{random_name}{extension}"

def copy_content_to_random_file(source_file, target_dir="/workspace"):
    """将源文件内容复制到随机命名的文件中"""
    # 读取源文件内容
    with open(source_file, 'r') as src:
        content = src.read()
    
    # 生成随机文件名
    random_filename = generate_random_filename()
    target_path = os.path.join(target_dir, random_filename)
    
    # 将内容写入随机命名的文件
    with open(target_path, 'w') as target:
        target.write(content)
    
    print(f"内容已保存到随机命名的文件: {target_path}")
    return target_path

# 复制Point.scala到随机命名的文件
source_path = "/workspace/Point.scala"
random_file_path = copy_content_to_random_file(source_path)

# 显示新创建的文件名
print(f"随机生成的文件名: {os.path.basename(random_file_path)}")