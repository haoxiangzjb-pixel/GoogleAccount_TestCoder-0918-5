import java.io.PrintWriter
import scala.util.Random

// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object SavePointToRandomFile extends App {
  // 生成随机文件名
  val randomFileName = s"Point_${Random.alphanumeric.take(10).mkString("")}.scala"
  val fullPath = s"/workspace/$randomFileName"
  
  // 定义要写入文件的内容
  val fileContent = 
    """// 定义一个表示坐标点的样例类
      |case class Point(x: Double, y: Double) {
      |  override def toString: String = s"Point($$x, $$y)"
      |}
      |
      |// 示例用法
      |object PointExample extends App {
      |  val point = Point(3.5, 4.2)
      |  println(point)
      |}""".stripMargin
  
  // 将内容写入随机命名的文件
  val writer = new PrintWriter(fullPath)
  try {
    writer.write(fileContent)
    println(s"Point样例类已保存到文件: $fullPath")
  } finally {
    writer.close()
  }
  
  // 验证文件是否创建成功
  val file = new java.io.File(fullPath)
  if (file.exists()) {
    println(s"文件创建成功: ${file.getName}")
  } else {
    println("文件创建失败")
  }
}