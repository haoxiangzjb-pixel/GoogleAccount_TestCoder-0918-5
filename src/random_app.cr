require "json"

# Define a simple class to demonstrate JSON usage
class Person
  include JSON::Serializable

  property name : String
  property age : Int32

  def initialize(@name : String, @age : Int32)
  end
end

# Create a person instance
person = Person.new("Crystal Developer", 1)

# Convert to JSON
json_string = person.to_json
puts "Serialized JSON: #{json_string}"

# Parse JSON back
parsed_person = Person.from_json(json_string)
puts "Parsed person: #{parsed_person.name}, age #{parsed_person.age}"

# Create a random number generator
random_num = Random.rand(1..100)
puts "Random number: #{random_num}"

# Create a hash and convert to JSON
data = {
  "id" => random_num,
  "message" => "Hello Crystal with Shards!",
  "timestamp" => Time.utc.to_s
}

puts "Data as JSON: #{data.to_json}"