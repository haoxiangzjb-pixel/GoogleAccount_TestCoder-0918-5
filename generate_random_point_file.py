import random
import string
import os

# 定义Scala样例类的内容
scala_code = '''// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例用法
object PointExample extends App {
  val point = Point(3.5, 4.2)
  println(point)
}'''

# 生成随机文件名
random_filename = "Point_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".scala"
full_path = os.path.join("/workspace", random_filename)

# 将Scala代码写入随机命名的文件
with open(full_path, 'w', encoding='utf-8') as f:
    f.write(scala_code)

print(f"Point样例类已保存到文件: {full_path}")
print(f"文件创建成功: {os.path.basename(full_path)}")

# 验证文件内容
with open(full_path, 'r', encoding='utf-8') as f:
    content = f.read()
    print(f"文件内容预览:\n{content}")