import uuid
import json
import random

# 模拟Scala样例类的概念，使用Python类
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return self.__str__()
    
    # 模拟Scala样例类的copy方法
    def copy(self, x=None, y=None):
        new_x = x if x is not None else self.x
        new_y = y if y is not None else self.y
        return Point(new_x, new_y)

# 创建一个坐标点实例
point = Point(3.5, 7.2)

# 生成随机文件名
random_file_name = f"point_{str(uuid.uuid4())[:8]}.txt"

# 将坐标点信息保存到随机命名的文件中
with open(random_file_name, 'w') as f:
    f.write(str(point))
    f.write('\n')  # 添加换行符

print(f"坐标点已保存到文件: {random_file_name}")
print(f"点的坐标: {point}")

# 额外演示：创建更多点来展示类的功能
points = [Point(random.uniform(-10, 10), random.uniform(-10, 10)) for _ in range(3)]
print(f"额外创建的点: {points}")