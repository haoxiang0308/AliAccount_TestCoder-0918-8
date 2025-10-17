/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} [directory='/workspace'] - The directory to save the file in
 * @returns {string} The name of the file that was created
 */
function filterEvenNumbersAndSave(array, directory = '/workspace') {
  // Filter even numbers from the array
  const evenNumbers = array.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = `${directory}/${randomFileName}`;
  
  // Convert the array to JSON string
  const jsonString = JSON.stringify(evenNumbers, null, 2);
  
  // Using Node.js fs module to write the file
  const fs = require('fs');
  
  // Write the even numbers to the file
  fs.writeFileSync(filePath, jsonString);
  
  console.log(`Even numbers filtered and saved to: ${filePath}`);
  console.log(`Count of even numbers: ${evenNumbers.length}`);
  
  return randomFileName;
}

// Example usage:
// const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
// const fileName = filterEvenNumbersAndSave(numbers);
// console.log(`Created file: ${fileName}`);

module.exports = { filterEvenNumbersAndSave };