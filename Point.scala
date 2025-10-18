// Define a case class to represent a coordinate point
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  import java.io.PrintWriter
  import scala.util.Random

  // Create an instance of a coordinate point
  val point = Point(3.5, 7.2)
  println(s"Created point: $point")

  // Generate a random filename
  val randomFileName = s"point_${System.currentTimeMillis()}_${Random.nextInt(1000)}.scala"
  val filePath = s"/workspace/$randomFileName"

  // Write the coordinate point info to a randomly named file
  val writer = new PrintWriter(filePath)
  try {
    writer.write("// Point data file\n")
    writer.write(s"val storedPoint = Point(${point.x}, ${point.y})\n")
    writer.write("println(s\\\"Loaded point from file: $$storedPoint\\\")\n")
  } finally {
    writer.close()
  }

  println(s"Point has been saved to file: $randomFileName")
}