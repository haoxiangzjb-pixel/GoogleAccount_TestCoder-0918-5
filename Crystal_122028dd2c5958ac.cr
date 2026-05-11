# Crystal Queue Management Class

class Crystal
  # Generic queue class for managing a collection of items
  class Queue(T)
    @items : Array(T)

    def initialize
      @items = [] of T
    end

    # Add an item to the end of the queue
    def enqueue(item : T) : Nil
      @items << item
    end

    # Remove and return the first item from the queue
    # Returns nil if queue is empty
    def dequeue : T?
      return nil if @items.empty?
      @items.shift
    end

    # Peek at the first item without removing it
    def peek : T?
      @items.first?
    end

    # Check if the queue is empty
    def empty? : Bool
      @items.empty?
    end

    # Get the current size of the queue
    def size : Int32
      @items.size
    end

    # Clear all items from the queue
    def clear : Nil
      @items.clear
    end

    # Convert queue to array
    def to_a : Array(T)
      @items.dup
    end

    # String representation
    def to_s : String
      @items.to_s
    end
  end
end

# Example usage:
# queue = Crystal::Queue(Int32).new
# queue.enqueue(1)
# queue.enqueue(2)
# queue.enqueue(3)
# puts queue.dequeue  # => 1
# puts queue.peek     # => 2
# puts queue.size     # => 2
