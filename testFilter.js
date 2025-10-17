const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// Test the function with a sample array
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
console.log('Original array:', testArray);

const fileName = filterEvenNumbersAndSave(testArray);
console.log(`Created file: ${fileName}`);

// Test with another array
const anotherArray = [17, 22, 33, 44, 55, 66, 77, 88];
console.log('\nSecond test array:', anotherArray);

const fileName2 = filterEvenNumbersAndSave(anotherArray);
console.log(`Created file: ${fileName2}`);