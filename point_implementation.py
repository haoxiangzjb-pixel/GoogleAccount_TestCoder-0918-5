import random
import string

# 定义一个类来模拟Scala样例类的功能
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y
    
    def __str__(self):
        return f"Point({self.x}, {self.y})"
    
    def __repr__(self):
        return f"Point(x={self.x}, y={self.y})"
    
    def copy(self, **kwargs):
        """模拟Scala样例类的copy功能"""
        new_x = kwargs.get('x', self.x)
        new_y = kwargs.get('y', self.y)
        return Point(new_x, new_y)

# 创建一个坐标点实例
point = Point(3.5, 7.2)

# 生成随机文件名
random_filename = f"point_{''.join(random.choices(string.ascii_letters + string.digits, k=8))}.txt"

# 将坐标点信息写入随机命名的文件
with open(random_filename, 'w') as f:
    f.write(str(point))

print(f"坐标点已保存到文件: {random_filename}")
print(f"坐标点信息: {point}")

# 展示模拟的copy功能
new_point = point.copy(x=5.0)
print(f"原始点: {point}")
print(f"复制并修改后的点: {new_point}")