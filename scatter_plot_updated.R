# Создание диаграммы рассеяния и сохранение в файл со случайным именем

# Генерация случайных данных
set.seed(123)  # Для воспроизводимости результатов
x <- rnorm(50)
y <- rnorm(50)

# Генерация случайного имени файла с использованием времени для большей случайности
time_seed <- as.integer(Sys.time()) %% 1000000  # Используем только последние цифры времени
set.seed(time_seed)
random_chars <- paste0(sample(c(letters, LETTERS, 0:9), 8, replace = TRUE), collapse = "")
random_name <- paste0("scatter_plot_", random_chars, ".png")

# Создание графического устройства PNG
png(filename = random_name, width = 800, height = 600)

# Построение диаграммы рассеяния
plot(x, y, 
     main = "Диаграмма рассеяния", 
     xlab = "X", 
     ylab = "Y", 
     pch = 16, 
     col = "blue")

# Добавление линии тренда
abline(lm(y ~ x), col = "red", lwd = 2)

# Закрытие графического устройства
dev.off()

# Вывод имени созданного файла
cat("Файл сохранен как:", random_name, "\n")