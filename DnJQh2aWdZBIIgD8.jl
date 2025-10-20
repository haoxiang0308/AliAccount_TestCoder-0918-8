# Julia script for basic array operations
# This script demonstrates sum and mean operations on arrays

using Statistics

# Create sample arrays
arr1 = [1, 2, 3, 4, 5]
arr2 = [10.0, 20.5, 30.2, 40.8, 50.1]
arr3 = Float64[]  # Empty array

println("Array Operations Demo")
println("=====================")

# Function to calculate sum of an array
function calculate_sum(arr)
    if length(arr) == 0
        return 0
    end
    total = 0
    for element in arr
        total += element
    end
    return total
end

# Function to calculate mean of an array
function calculate_mean(arr)
    if length(arr) == 0
        return 0.0
    end
    return calculate_sum(arr) / length(arr)
end

# Perform operations on arr1
println("Array 1: ", arr1)
println("Sum of Array 1: ", calculate_sum(arr1))
println("Mean of Array 1: ", calculate_mean(arr1))
println()

# Perform operations on arr2
println("Array 2: ", arr2)
println("Sum of Array 2: ", calculate_sum(arr2))
println("Mean of Array 2: ", calculate_mean(arr2))
println()

# Perform operations on arr3 (empty array)
println("Array 3: ", arr3)
println("Sum of Array 3: ", calculate_sum(arr3))
println("Mean of Array 3: ", calculate_mean(arr3))
println()

# Using built-in functions for comparison
println("Using Built-in Functions:")
println("Built-in sum of Array 1: ", sum(arr1))
println("Built-in mean of Array 1: ", mean(arr1))
println("Built-in sum of Array 2: ", sum(arr2))
println("Built-in mean of Array 2: ", mean(arr2))