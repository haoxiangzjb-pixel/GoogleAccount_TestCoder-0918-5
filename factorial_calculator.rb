# frozen_string_literal: true

module FactorialCalculator
  # Calculates the factorial of a given non-negative integer.
  # @param n [Integer] The number to calculate the factorial for.
  # @return [Integer] The factorial of n.
  # @raise [ArgumentError] If n is negative.
  def self.factorial(n)
    raise ArgumentError, "Factorial is not defined for negative numbers" if n.negative?

    return 1 if n.zero?
    (1..n).reduce(:*)
  end
end

# Example usage:
# puts FactorialCalculator.factorial(5) # => 120