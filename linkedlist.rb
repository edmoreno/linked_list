require_relative('node')

class LinkedList
  def initialize
    @head = nil
    @tail = nil
    @size = 0
  end

  def append(value)
    new_node = Node.new(value, nil)
    if @head.nil?
      @tail = new_node
      @head = new_node
    else
      @tail.next_node = new_node
      @tail = new_node
    end
    @size += 1
    new_node
  end

  def prepend(value)
    new_node = Node.new(value, @head)
    if @head.nil?
      @head = new_node
      @tail = new_node
    else
      @head = new_node
    end
    @size += 1
    new_node
  end

  def at(index)
    current_node = @head
    current_index = 0
    while current_index < index
      current_node = current_node.next_node
      current_index += 1
    end
    current_node
  end

  def pop
    newTailIndex = size - 2
    rtnNode = tail
    @tail = at(newTailIndex)
    @tail.next_node = nil
    size -= 1
    rtnNode
  end

  def contains?(value)
    current_node = @head
    while current_node.value != value
      return false if current_node.next_node.nil?

      current_node = current_node.next_node
    end
    true
  end

  def find(value)
    current_node = @head
    index = 0
    while current_node.value != value
      return nil if current_node.next_node.nil?

      current_node = current_node.next_node
      index += 1
    end
    index
  end

  def to_s
    output = ''
    last_index = size - 1
    current_index = 0
    return "( #{at(current_index).value} )" if last_index == 0

    while current_index <= last_index
      if current_index == last_index
        output += "( #{at(current_index).value} ) -> nil"
        break
      else
        output += "( #{at(current_index).value} ) -> "
        current_index += 1
      end
    end
    output
  end

  # def insert_at(value, index)
  # end

  # def remove_at(index)
  # end
end

# list = LinkedList.new

# list.append('dog')
# list.append('cat')
# list.append('parrot')
# list.append('hamster')
# list.append('snake')
# list.append('turtle')

# p list.to_s
# list.prepend(list.pop.value)
# p list.to_s
