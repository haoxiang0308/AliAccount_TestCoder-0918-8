# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate sum
array_sum = calculate_sum(sample_array)
println("Sum of array: ", array_sum)

# Calculate mean
array_mean = calculate_mean(sample_array)
println("Mean of array: ", array_mean)

# Test with another array
another_array = [10, 20, 30, 40, 50]
println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))

# Test with floating point numbers
float_array = [1.5, 2.7, 3.2, 4.8, 5.1]
println("\nFloat array: ", float_array)
println("Sum: ", calculate_sum(float_array))
println("Mean: ", calculate_mean(float_array))