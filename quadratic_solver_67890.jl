function solve_quadratic_equation(a, b, c)
    # Проверяем, является ли уравнение квадратным
    if a == 0
        if b == 0
            return c == 0 ? "Бесконечное множество решений" : "Нет решений"
        else
            # Линейное уравнение: bx + c = 0
            return [-c / b]
        end
    end

    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return [root1, root2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        root = -b / (2*a)
        return [root]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imaginary_part)
        root2 = complex(real_part, -imaginary_part)
        return [root1, root2]
    end
end

# Примеры использования
println("Примеры решения квадратных уравнений:")
println("x^2 - 4x + 3 = 0 -> ", solve_quadratic_equation(1, -4, 3))
println("x^2 - 6x + 9 = 0 -> ", solve_quadratic_equation(1, -6, 9))
println("x^2 + 2x + 5 = 0 -> ", solve_quadratic_equation(1, 2, 5))