import random
import string
import os

# MATLAB function code
matlab_code = """function result = calculate_mean(data)
% CALCULATE_MEAN computes the mean of the input data
% Input: data - array or matrix of numbers
% Output: result - mean value

    if isempty(data)
        error('Input data is empty');
    end
    
    result = sum(data(:)) / numel(data);
end
"""

# Generate a random filename with letters and numbers
random_filename = "mean_func_" + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + ".m"

# Save the MATLAB function to the file with random name
with open(random_filename, 'w') as f:
    f.write(matlab_code)

print(f"MATLAB function saved to: {random_filename}")
print("File contents:")
print(matlab_code)

# List the file to confirm it was created
print("\nFiles in current directory:")
for file in os.listdir('.'):
    if file.endswith('.m'):
        print(f"  - {file}")