// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        // Check if the element is a number and is even
        return typeof num === 'number' && Number.isInteger(num) && num % 2 === 0;
    });
}

// Function to save data to a file with a random name
function saveToFile(data) {
    const fs = require('fs');
    const path = require('path');
    
    // Generate a random filename
    const randomName = `output_${Math.floor(Math.random() * 1000000)}.txt`;
    const filePath = path.join(__dirname, randomName);
    
    // Convert data to string and save to file
    fs.writeFileSync(filePath, JSON.stringify(data, null, 2));
    
    console.log(`Data saved to: ${filePath}`);
    return filePath;
}

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const evenNumbers = filterEvenNumbers(numbers);

console.log('Original array:', numbers);
console.log('Even numbers:', evenNumbers);

// Save the filtered array to a file with a random name
saveToFile(evenNumbers);

module.exports = { filterEvenNumbers, saveToFile };