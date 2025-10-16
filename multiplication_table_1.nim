# Процедура для вывода таблицы умножения
proc printMultiplicationTable() =
  for i in 1..9:
    for j in 1..9:
      let result = i * j
      stdout.write align($result, 4)
    echo ""

# Вызов процедуры
printMultiplicationTable()