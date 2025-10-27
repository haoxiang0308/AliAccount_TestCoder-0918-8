/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} [directory="./"] - Optional directory to save the file in
 * @returns {string} - The name of the file where the even numbers were saved
 */
function filterEvenNumbersAndSave(array, directory = "./") {
    // Filter even numbers from the array
    const evenNumbers = array.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = `${directory}/${randomFileName}`;
    
    // Convert the even numbers array to JSON string
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // Write the JSON string to the file
    const fs = require('fs');
    fs.writeFileSync(filePath, jsonString);
    
    console.log(`Even numbers saved to: ${filePath}`);
    console.log(`Even numbers found: ${evenNumbers}`);
    
    return randomFileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFileName = filterEvenNumbersAndSave(numbers);
console.log(`File created: ${savedFileName}`);