// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to save filtered even numbers to a randomly named file
function saveEvenNumbersToFile(arr, prefix = 'even_numbers') {
    const evenNumbers = filterEvenNumbers(arr);
    
    // Generate a random filename
    const randomId = Math.random().toString(36).substring(2, 10);
    const filename = `${prefix}_${randomId}.json`;
    
    // Convert to JSON string
    const data = JSON.stringify(evenNumbers, null, 2);
    
    // Write to file
    const fs = require('fs');
    fs.writeFileSync(filename, data);
    
    console.log(`Filtered even numbers saved to: ${filename}`);
    console.log('Even numbers:', evenNumbers);
    
    return filename;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
const savedFile = saveEvenNumbersToFile(numbers);

module.exports = { filterEvenNumbers, saveEvenNumbersToFile };