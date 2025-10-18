# Crystal class to manage a queue
class Crystal
  def initialize
    @queue = [] of String
  end

  # Add an item to the end of the queue
  def enqueue(item : String)
    @queue << item
  end

  # Remove and return the first item from the queue
  def dequeue : String?
    if @queue.empty?
      nil
    else
      @queue.shift
    end
  end

  # Peek at the first item without removing it
  def peek : String?
    if @queue.empty?
      nil
    else
      @queue.first
    end
  end

  # Check if the queue is empty
  def empty? : Bool
    @queue.empty?
  end

  # Get the size of the queue
  def size : Int32
    @queue.size
  end

  # Display all items in the queue
  def display
    puts "Queue contents: #{@queue}"
  end
end

# Example usage
queue_manager = Crystal.new

queue_manager.enqueue("First")
queue_manager.enqueue("Second")
queue_manager.enqueue("Third")

puts "Queue size: #{queue_manager.size}"
queue_manager.display

puts "Dequeued item: #{queue_manager.dequeue}"
puts "Queue size after dequeue: #{queue_manager.size}"
queue_manager.display

puts "Peek at next item: #{queue_manager.peek}"