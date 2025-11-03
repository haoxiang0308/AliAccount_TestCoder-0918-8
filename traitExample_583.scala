// Scala trait with both abstract and concrete methods
trait Vehicle {
  // Abstract methods (no implementation)
  def start(): Unit
  def stop(): Unit
  def maxSpeed: Int

  // Concrete method (with implementation)
  def honk(): Unit = {
    println("Beep! Beep!")
  }

  // Another concrete method using abstract method
  def displayMaxSpeed(): Unit = {
    println(s"Maximum speed is: ${maxSpeed} km/h")
  }
}

// Example implementation of the trait
class Car(val maxSpeed: Int) extends Vehicle {
  def start(): Unit = {
    println("Car engine started")
  }

  def stop(): Unit = {
    println("Car engine stopped")
  }
}

// Example usage
object Main extends App {
  val myCar = new Car(200)
  myCar.start()
  myCar.honk()
  myCar.displayMaxSpeed()
  myCar.stop()
}