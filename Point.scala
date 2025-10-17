// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  val randomFileName = s"point_${scala.util.Random.nextInt(10000)}.scala"
  
  // 将样例类定义写入随机命名的文件
  import java.io.{File, PrintWriter}
  val writer = new PrintWriter(new File(randomFileName))
  writer.write(
    s"""// 定义一个表示坐标点的样例类
       |case class Point(x: Double, y: Double) {
       |  override def toString: String = s"Point($$x, $$y)"
       |}
       |
       |// 创建的坐标点实例
       |val point = Point(${point.x}, ${point.y})
       |
       |// 打印坐标点
       |println(point)
       |""".stripMargin
  )
  writer.close()
  
  println(s"坐标点样例类已保存到文件: $randomFileName")
  println(s"坐标点: $point")
}