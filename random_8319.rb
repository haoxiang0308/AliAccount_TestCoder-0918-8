def factorial(n)
  return 1 if n == 0 || n == 1
  return nil if n < 0
  result = 1
  (2..n).each {|i| result *= i}
  result
end
