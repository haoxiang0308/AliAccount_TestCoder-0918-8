# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  let size = 10  # Размер таблицы 10x10
  # Вывод заголовка
  stdout.write("   |")
  for j in 1..size:
    stdout.write(" ", j, "\t")
  stdout.write("\n")
  stdout.write("---|")
  for j in 1..size:
    stdout.write("---\t")
  stdout.write("\n")

  # Вывод строк таблицы
  for i in 1..size:
    stdout.write(i, "  |")
    for j in 1..size:
      stdout.write(" ", i * j, "\t")
    stdout.write("\n")

# Вызов процедуры
printMultiplicationTable()