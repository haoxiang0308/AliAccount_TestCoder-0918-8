// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个示例点
  val point = Point(3.5, 7.2)
  
  // 将样例类定义保存到随机命名的文件中
  import java.io.PrintWriter
  import scala.util.Random
  
  // 生成随机文件名
  val randomFileName = s"Point_${Random.alphanumeric.take(10).mkString("")}.scala"
  
  // 将样例类定义写入随机命名的文件
  val writer = new PrintWriter(randomFileName)
  writer.write(
    """// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例使用
val point = Point(3.5, 7.2)
println(point)
""")
  writer.close()
  
  println(s"样例类已保存到文件: $randomFileName")
  println(s"坐标点示例: $point")
}