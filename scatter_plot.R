#!/usr/bin/env Rscript

# Загрузка необходимых библиотек
library(grDevices)
library(graphics)

# Генерация случайных данных для диаграммы рассеяния
set.seed(Sys.time())  # Установка зерна для случайных чисел на основе текущего времени
n <- 100  # Количество точек
x <- rnorm(n)
y <- rnorm(n)

# Создание случайного имени файла
random_name <- paste0("r_plots/scatter_plot_", sample(10000:99999, 1), ".png")

# Создание PNG файла с диаграммой рассеяния
png(random_name, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, 
     main = "Scatter Plot", 
     xlab = "X values", 
     ylab = "Y values", 
     pch = 19,  # Сплошные точки
     col = rgb(0, 0, 1, alpha = 0.6),  # Синий цвет с прозрачностью
     cex = 1.2)  # Размер точек

# Добавление линии тренда (необязательно)
abline(lm(y ~ x), col = "red", lwd = 2)

# Закрытие устройства (сохранение файла)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")