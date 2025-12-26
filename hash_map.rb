class Node
  attr_accessor :key, :value, :next_node

  def initialize(key, value)
    @key = key
    @value = value
    @next_node = nil
  end
end

class HashMap
  attr_reader :capacity, :size

  DEFAULT_CAPACITY = 16
  LOAD_FACTOR = 0.75

  def initialize
    @capacity = DEFAULT_CAPACITY
    @buckets = Array.new(@capacity)
    @size = 0
  end

  # Hash function for string keys
  def hash(key)
    hash_code = 0
    prime_number = 31
    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }
    hash_code
  end

  def set(key, value)
    index = hash(key) % @capacity
    node = @buckets[index]

    # Check if key exists and update
    while node
      if node.key == key
        node.value = value
        return
      end
      node = node.next_node
    end

    # Insert new node at bucket head
    new_node = Node.new(key, value)
    new_node.next_node = @buckets[index]
    @buckets[index] = new_node
    @size += 1

    grow if @size.to_f / @capacity > LOAD_FACTOR
  end

  def get(key)
    index = hash(key) % @capacity
    node = @buckets[index]

    while node
      return node.value if node.key == key
      node = node.next_node
    end
    nil
  end

  def has?(key)
    !get(key).nil?
  end

  def remove(key)
    index = hash(key) % @capacity
    node = @buckets[index]
    prev = nil

    while node
      if node.key == key
        if prev
          prev.next_node = node.next_node
        else
          @buckets[index] = node.next_node
        end
        @size -= 1
        return node.value
      end
      prev = node
      node = node.next_node
    end
    nil
  end

  def length
    @size
  end

  def clear
    @buckets = Array.new(@capacity)
    @size = 0
  end

  def keys
    result = []
    @buckets.each do |node|
      while node
        result << node.key
        node = node.next_node
      end
    end
    result
  end

  def values
    result = []
    @buckets.each do |node|
      while node
        result << node.value
        node = node.next_node
      end
    end
    result
  end

  def entries
    result = []
    @buckets.each do |node|
      while node
        result << [node.key, node.value]
        node = node.next_node
      end
    end
    result
  end

  private

  # Grow buckets when load factor exceeded
  def grow
    old_buckets = @buckets
    @capacity *= 2
    @buckets = Array.new(@capacity)
    @size = 0

    old_buckets.each do |node|
      while node
        set(node.key, node.value)
        node = node.next_node
      end
    end
  end
end
