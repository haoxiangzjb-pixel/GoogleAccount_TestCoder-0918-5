# This Crystal program demonstrates how to use external libraries (shards)
# Even though we can't install shards in this environment, this code shows
# the proper way to structure a Crystal application that would use shards

# Example of requiring an external shard (in a real project, this would come from shard.yml)
# require "some_shard"  # This would be a library installed via shards

# A simple example using Crystal's standard library to demonstrate Crystal syntax
class RandomExample
  # Generate a random number between 1 and 100
  def self.generate_random_number
    Random.rand(1..100)
  end
  
  # Generate a random string
  def self.generate_random_string(length = 10)
    chars = ("a".."z").to_a + ("A".."Z").to_a + ("0".."9").to_a
    Array.new(length) { chars.sample }.join
  end
  
  # Example of using Crystal's JSON module (part of stdlib, doesn't need shards)
  def self.create_json_data
    {
      "random_number" => generate_random_number,
      "random_string" => generate_random_string,
      "timestamp" => Time.utc.to_s,
      "crystal_version" => Crystal::VERSION
    }.to_json
  end
end

# Main execution
puts "Crystal program with random naming convention"
puts "Generated random number: #{RandomExample.generate_random_number}"
puts "Generated random string: #{RandomExample.generate_random_string(15)}"
puts "JSON data: #{RandomExample.create_json_data}"

# Example of how you would typically use external shards
# This is commented out since we can't install shards in this environment
#
# require "http_client"  # Example shard
# response = HTTPClient.get("https://api.example.com")
# puts response.body