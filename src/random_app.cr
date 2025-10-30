# A simple Crystal application demonstrating usage of external shards
require "json"

# Example of using a common shard functionality
class RandomApp
  def self.run
    puts "Hello, Crystal with Shards!"
    data = {"message" => "This is a Crystal app using external dependencies", "timestamp" => Time.utc}
    puts data.to_json
  end
end

RandomApp.run