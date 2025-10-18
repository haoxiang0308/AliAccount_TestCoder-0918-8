# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  for i in 1..10:
    for j in 1..10:
      let result = i * j
      stdout.write(result, "\t")
    stdout.write("\n")

# Вызов процедуры
printMultiplicationTable()