proc printMultiplicationTable(size: int) =
  ## Выводит таблицу умножения размером size x size
  # Выводим заголовок
  stdout.write("   ")
  for j in 1..size:
    stdout.write(j)
    stdout.write(" ")
  stdout.write("\n")

  # Выводим строки таблицы
  for i in 1..size:
    stdout.write(i)
    stdout.write("  ")
    for j in 1..size:
      stdout.write(i * j)
      stdout.write(" ")
    stdout.write("\n")

# Вызов процедуры с размером 10
printMultiplicationTable(10)
