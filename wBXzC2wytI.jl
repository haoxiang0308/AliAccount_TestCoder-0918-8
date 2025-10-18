# Julia script for basic array operations

# Function to calculate sum of an array
function calculate_sum(arr)
    return sum(arr)
end

# Function to calculate mean of an array
function calculate_mean(arr)
    return sum(arr) / length(arr)
end

# Function to calculate maximum value in an array
function calculate_max(arr)
    return maximum(arr)
end

# Function to calculate minimum value in an array
function calculate_min(arr)
    return minimum(arr)
end

# Function to calculate standard deviation of an array
function calculate_std(arr)
    n = length(arr)
    mean_val = calculate_mean(arr)
    variance = sum((x - mean_val)^2 for x in arr) / n
    return sqrt(variance)
end

# Example usage
println("Basic Array Operations in Julia")
println("="^30)

# Create a sample array
sample_array = [1, 5, 3, 9, 2, 8, 4, 7, 6]

println("Sample array: ", sample_array)
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Max: ", calculate_max(sample_array))
println("Min: ", calculate_min(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Test with another array
test_array = [10.5, 20.3, 15.7, 25.1, 30.9]
println("\nTest array: ", test_array)
println("Sum: ", calculate_sum(test_array))
println("Mean: ", calculate_mean(test_array))
println("Max: ", calculate_max(test_array))
println("Min: ", calculate_min(test_array))
println("Standard Deviation: ", calculate_std(test_array))