// Scala function to sum a list of numbers
def sumList(numbers: List[Double]): Double = {
  numbers.sum
}

// Example usage
val exampleList = List(1.0, 2.0, 3.0, 4.0, 5.0)
println(s"Sum of $exampleList is ${sumList(exampleList)}")

// Alternative implementation using fold
def sumListWithFold(numbers: List[Double]): Double = {
  numbers.foldLeft(0.0)(_ + _)
}

// Example usage of the fold version
println(s"Sum of $exampleList using fold is ${sumListWithFold(exampleList)}")