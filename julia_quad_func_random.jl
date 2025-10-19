# Julia функция для решения квадратного уравнения ax^2 + bx + c = 0
function quadratic_root_finder(a, b, c)
    # Проверяем, является ли уравнение квадратным
    if a == 0
        if b == 0
            return c == 0 ? "Уравнение верно для всех значений x" : "Уравнение не имеет решений"
        else
            # Линейное уравнение bx + c = 0
            return [-c / b]
        end
    end

    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c

    if discriminant > 0
        # Два различных действительных корня
        sqrt_disc = sqrt(discriminant)
        root1 = (-b + sqrt_disc) / (2*a)
        root2 = (-b - sqrt_disc) / (2*a)
        return [root1, root2]
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        root = -b / (2*a)
        return [root]
    else
        # Комплексные корни
        real_part = -b / (2*a)
        imag_part = sqrt(-discriminant) / (2*a)
        root1 = complex(real_part, imag_part)
        root2 = complex(real_part, -imag_part)
        return [root1, root2]
    end
end

# Примеры использования функции
println("Примеры решения квадратных уравнений:")
println("x^2 - 8x + 15 = 0: ", quadratic_root_finder(1, -8, 15))
println("x^2 - 6x + 9 = 0: ", quadratic_root_finder(1, -6, 9))
println("x^2 + 4x + 7 = 0: ", quadratic_root_finder(1, 4, 7))