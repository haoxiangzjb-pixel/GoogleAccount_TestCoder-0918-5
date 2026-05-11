class Queue(T)
  @items : Array(T)

  def initialize
    @items = [] of T
  end

  def enqueue(item : T)
    @items << item
  end

  def dequeue : T?
    @items.shift?
  end

  def peek : T?
    @items.first?
  end

  def empty? : Bool
    @items.empty?
  end

  def size : Int32
    @items.size
  end

  def clear
    @items.clear
  end

  def to_a : Array(T)
    @items.dup
  end

  def to_s : String
    "Queue(#{@items.join(", ")})"
  end
end

# Пример использования:
# q = Queue(Int32).new
# q.enqueue(1)
# q.enqueue(2)
# puts q.dequeue # => 1
# puts q.peek    # => 2
# puts q.empty?  # => false
# puts q.size    # => 1
