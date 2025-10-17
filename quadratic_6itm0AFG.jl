"""
    solve_quadratic(a, b, c)

Solves the quadratic equation ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2).
If the discriminant is negative, returns complex solutions.
"""
function solve_quadratic(a, b, c)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    # Calculate solutions using quadratic formula
    sqrt_discriminant = sqrt(complex(discriminant))  # Use complex to handle negative discriminants
    x1 = (-b + sqrt_discriminant) / (2*a)
    x2 = (-b - sqrt_discriminant) / (2*a)
    
    return x1, x2
end

# Example usage
println("Example: Solving x^2 - 5x + 6 = 0")
a, b, c = 1, -5, 6
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")

println("\nExample: Solving x^2 + 2x + 5 = 0 (complex solutions)")
a, b, c = 1, 2, 5
x1, x2 = solve_quadratic(a, b, c)
println("Solutions: x1 = $x1, x2 = $x2")