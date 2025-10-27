// Function to filter even numbers from an array and save to a random-named file
const fs = require('fs');
const path = require('path');

function filterEvenNumbersAndSave(inputArray) {
  // Filter even numbers from the input array
  const evenNumbers = inputArray.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = path.join(__dirname, randomFileName);
  
  // Save the even numbers to the file
  fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
  
  console.log(`Even numbers filtered and saved to: ${filePath}`);
  return { 
    evenNumbers: evenNumbers, 
    fileName: randomFileName,
    filePath: filePath 
  };
}

// Example usage
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
const result = filterEvenNumbersAndSave(testArray);

console.log('Original array:', testArray);
console.log('Filtered even numbers:', result.evenNumbers);