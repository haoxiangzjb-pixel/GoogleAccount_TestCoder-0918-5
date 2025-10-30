# Randomly named Crystal file demonstrating usage with Shards
# This code shows how to structure a Crystal app that would use external dependencies

require "json"

# Example class that might use external shards
class ExampleApp
  def self.run
    puts "Crystal application with external dependencies!"
    
    # Example of JSON usage (built-in but shows how external shards might be used)
    data = {
      "app" => "Random Crystal App",
      "features" => ["JSON parsing", "External shards", "Random naming"],
      "random_id" => rand(1000..9999),
      "timestamp" => Time.utc.to_s
    }
    
    puts data.to_json
  end
end

# Run the application
ExampleApp.run

# This would be where you'd typically have more functionality
# that depends on external shards managed by the shard.yml file
puts "\nThis app is structured to use the Shards package manager."
puts "To use external dependencies, add them to shard.yml and run 'shards install'."