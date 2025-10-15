object SumFunction {
  // Function to sum a list of numbers
  def sumList(numbers: List[Int]): Int = {
    numbers.sum
  }

  // Alternative implementation using fold
  def sumListFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }

  // Example usage
  def main(args: Array[String]): Unit = {
    val exampleList = List(1, 2, 3, 4, 5)
    println(s"Sum of $exampleList is: ${sumList(exampleList)}")
    
    val anotherList = List(10, -5, 3, 7)
    println(s"Sum of $anotherList is: ${sumList(anotherList)}")
  }
}