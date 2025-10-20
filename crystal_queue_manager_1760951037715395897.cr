# A simple queue implementation in Crystal
class CrystalQueue
  def initialize
    @queue = [] of String
  end

  # Add an item to the end of the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue : String?
    @queue.shift
  end

  # Return the first item without removing it
  def peek : String?
    @queue.first?
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Display the queue contents
  def display
    puts "Queue: [#{@queue.join(', ')}]"
  end
end

# Example usage
queue = CrystalQueue.new
queue.enqueue("First")
queue.enqueue("Second")
queue.enqueue("Third")
queue.display

puts "Dequeued: #{queue.dequeue}"
queue.display

puts "Peek: #{queue.peek}"
puts "Size: #{queue.size}"