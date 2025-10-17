// Example of how to use the filterAndSaveEvenNumbers function

const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Example 1: Basic usage
console.log('Example 1: Basic usage');
const numbers1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const file1 = filterAndSaveEvenNumbers(numbers1);
console.log('Saved to:', file1);

console.log('\nExample 2: With negative numbers');
const numbers2 = [-5, -4, -3, -2, -1, 0, 1, 2, 3, 4, 5];
const file2 = filterAndSaveEvenNumbers(numbers2);
console.log('Saved to:', file2);

console.log('\nExample 3: Mixed with non-numeric values');
const numbers3 = [1, 2, 'hello', 4, null, 6, undefined, 8, NaN, 10, 12];
const file3 = filterAndSaveEvenNumbers(numbers3);
console.log('Saved to:', file3);