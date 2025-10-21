# Скрипт R для построения диаграммы рассеяния
# Используем встроенные данные mtcars для создания диаграммы рассеяния

# Загрузка данных
data(mtcars)

# Создание диаграммы рассеяния
plot(mtcars$wt, mtcars$mpg, 
     main="Диаграмма рассеяния: Вес автомобиля против расхода топлива", 
     xlab="Вес (1000 lbs)", 
     ylab="Расход топлива (mpg)", 
     pch=19,  # тип точки (сплошной кружок)
     col="blue"  # цвет точек
)

# Добавление линии тренда
abline(lm(mpg ~ wt, data=mtcars), col="red", lwd=2)

# Сохранение графика в файл
png("scatter_plot.png", width = 800, height = 600)
plot(mtcars$wt, mtcars$mpg, 
     main="Диаграмма рассеяния: Вес автомобиля против расхода топлива", 
     xlab="Вес (1000 lbs)", 
     ylab="Расход топлива (mpg)", 
     pch=19, 
     col="blue"
)
abline(lm(mpg ~ wt, data=mtcars), col="red", lwd=2)
dev.off()