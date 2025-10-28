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
    if n <= 1
        return 0.0
    end
    mean_val = calculate_mean(arr)
    variance = sum((x - mean_val)^2 for x in arr) / (n - 1)
    return sqrt(variance)
end

# Example usage
println("Basic Array Operations in Julia")

# Create a sample array
sample_array = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
println("Sample array: ", sample_array)

# Perform operations
println("Sum: ", calculate_sum(sample_array))
println("Mean: ", calculate_mean(sample_array))
println("Max: ", calculate_max(sample_array))
println("Min: ", calculate_min(sample_array))
println("Standard Deviation: ", calculate_std(sample_array))

# Another example with different numbers
another_array = [10.5, 20.3, 15.7, 8.2, 12.9]
println("\nAnother array: ", another_array)
println("Sum: ", calculate_sum(another_array))
println("Mean: ", calculate_mean(another_array))
println("Max: ", calculate_max(another_array))
println("Min: ", calculate_min(another_array))
println("Standard Deviation: ", calculate_std(another_array))