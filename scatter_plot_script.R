# Скрипт R для построения диаграммы рассеяния и сохранения в файл со случайным именем

# Генерация случайного имени файла
random_string <- paste(sample(c(letters, LETTERS, 0:9), 10, replace=TRUE), collapse="")
timestamp <- format(Sys.time(), "%Y%m%d_%H%M%S")
filename <- paste0("/workspace/scatter_plot_", random_string, "_", timestamp, ".png")

# Генерация случайных данных для диаграммы рассеяния
set.seed(42)  # Для воспроизводимости результатов
x <- rnorm(100)
y <- rnorm(100)

# Создание PNG файла с диаграммой рассеяния
png(filename, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X значения", 
     ylab = "Y значения",
     pch = 19,  # Тип точки (сплошной кружок)
     col = "blue",  # Цвет точек
     cex = 0.8)  # Размер точек

# Добавление линии тренда (необязательно)
abline(lm(y ~ x), col = "red", lwd = 2)

# Закрытие PNG устройства
dev.off()

# Вывод имени созданного файла
cat("Диаграмма рассеяния сохранена в файл:", filename, "\n")