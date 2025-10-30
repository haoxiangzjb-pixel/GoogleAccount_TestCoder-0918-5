# Función para resolver una ecuación lineal de la forma ax + b = 0
function solve_linear_equation(a, b)
    if a == 0
        if b == 0
            return "Infinitas soluciones (0 = 0)"
        else
            return "No tiene solución (ecuación inconsistente)"
        end
    else
        x = -b / a
        return x
    end
end

# Ejemplo de uso
println("Ejemplo: resolver 2x + 4 = 0")
result = solve_linear_equation(2, 4)
println("x = ", result)

println("\nEjemplo: resolver 3x - 6 = 0")
result = solve_linear_equation(3, -6)
println("x = ", result)