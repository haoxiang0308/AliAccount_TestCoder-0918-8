import java.io.PrintWriter
import scala.util.Random

// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointExample extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  val randomFileName = s"point_file_${Random.nextInt(100000)}.txt"
  
  // 将坐标点信息保存到随机命名的文件中
  val writer = new PrintWriter(randomFileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $randomFileName")
  println(s"坐标点信息: $point")
}