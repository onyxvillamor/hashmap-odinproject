require_relative 'hash_map'

test = HashMap.new

test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
# ... add all other keys
test.set('moon', 'silver')  # triggers growth

p test.get('apple')          # => 'red'
p test.has?('banana')        # => true
p test.remove('carrot')      # => 'orange'
p test.length                # => number of keys
p test.keys
p test.values
p test.entries
