# Julia script for basic array operations

# Function to calculate sum of array elements
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of array elements
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Calculate and display sum
array_sum = calculate_sum(sample_array)
println("Sum of array elements: ", array_sum)

# Calculate and display mean
array_mean = calculate_mean(sample_array)
println("Mean of array elements: ", array_mean)

# Additional examples with different arrays
println("\n--- Additional Examples ---")

# Array with random numbers
random_array = rand(1:100, 5)
println("Random array: ", random_array)
println("Sum: ", calculate_sum(random_array))
println("Mean: ", calculate_mean(random_array))

# Float array
float_array = [1.5, 2.7, 3.2, 4.8, 5.1]
println("\nFloat array: ", float_array)
println("Sum: ", calculate_sum(float_array))
println("Mean: ", calculate_mean(float_array))