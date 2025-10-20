// 定义一个表示坐标点的Scala样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例使用
object PointExample extends App {
  val point = Point(3.5, 4.2)
  println(s"创建的坐标点: $point")
  
  // 可以访问x和y坐标
  println(s"X坐标: ${point.x}")
  println(s"Y坐标: ${point.y}")
}