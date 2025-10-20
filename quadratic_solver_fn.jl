# Function to solve quadratic equations of the form ax² + bx + c = 0
function solve_quadratic(a, b, c)
    # Check if it's actually a quadratic equation
    if a == 0
        if b == 0
            if c == 0
                println("Infinite solutions (0=0)")
                return nothing
            else
                println("No solution (contradiction)")
                return nothing
            end
        else
            # Linear equation: bx + c = 0
            x = -c / b
            println("Not a quadratic equation. Solution: x = $x")
            return [x]
        end
    end
    
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        println("Two real solutions:")
        println("x₁ = $x1")
        println("x₂ = $x2")
        return [x1, x2]
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        println("One real solution (repeated root):")
        println("x = $x")
        return [x]
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        println("Two complex solutions:")
        println("x₁ = $(real_part) + $(imaginary_part)im")
        println("x₂ = $(real_part) - $(imaginary_part)im")
        return [real_part + imaginary_part*im, real_part - imaginary_part*im]
    end
end

# Example usage:
println("Example: x² - 5x + 6 = 0")
solve_quadratic(1, -5, 6)

println("\nExample: x² - 2x + 1 = 0")
solve_quadratic(1, -2, 1)

println("\nExample: x² + 1 = 0")
solve_quadratic(1, 0, 1)