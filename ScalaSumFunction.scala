object ScalaSumFunction {
  // Function to sum a list of numbers
  def sumList(numbers: List[Double]): Double = {
    numbers.sum
  }

  // Alternative implementation using fold
  def sumListFold(numbers: List[Double]): Double = {
    numbers.foldLeft(0.0)(_ + _)
  }

  // Overloaded function for integer lists
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  def main(args: Array[String]): Unit = {
    val doubleList = List(1.5, 2.5, 3.0, 4.5)
    val intList = List(1, 2, 3, 4, 5)
    
    println(s"Sum of $doubleList is: ${sumList(doubleList)}")
    println(s"Sum of $intList is: ${sumList(intList)}")
    
    // Using the fold implementation
    println(s"Sum of $doubleList using fold: ${sumListFold(doubleList)}")
  }
}