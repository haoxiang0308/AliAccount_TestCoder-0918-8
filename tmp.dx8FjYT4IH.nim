proc printMultiplicationTable(size: int) =
  for i in 1..size:
    for j in 1..size:
      stdout.write((i * j).align(4))
    stdout.write("\n")

printMultiplicationTable(10)