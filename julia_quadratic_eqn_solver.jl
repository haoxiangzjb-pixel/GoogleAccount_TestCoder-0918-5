# Julia функция для решения квадратного уравнения ax^2 + bx + c = 0
function quadratic_equation_solver(a, b, c)
    # Проверяем, является ли уравнение квадратным
    if a == 0
        if b == 0
            return c == 0 ? "Уравнение имеет бесконечное число решений" : "Уравнение не имеет решений"
        else
            # Линейное уравнение: bx + c = 0
            return [-c / b]
        end
    end

    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_disc = sqrt(discriminant)
        x1 = (-b + sqrt_disc) / (2*a)
        x2 = (-b - sqrt_disc) / (2*a)
        return [x1, x2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        x = -b / (2*a)
        return [x]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imag_part)
        root2 = complex(real_part, -imag_part)
        return [root1, root2]
    end
end

# Примеры использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 3x + 2 = 0: ", quadratic_equation_solver(1, -3, 2))
println("x^2 - 4x + 4 = 0: ", quadratic_equation_solver(1, -4, 4))
println("x^2 + 2x + 5 = 0: ", quadratic_equation_solver(1, 2, 5))