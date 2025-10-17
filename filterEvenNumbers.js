// Function to filter even numbers from an array and save them to a randomly named file
const fs = require('fs');
const path = require('path');

/**
 * Filters even numbers from an array and saves them to a randomly named JSON file
 * @param {number[]} inputArray - Array of numbers to filter
 * @param {string} [outputDir=__dirname] - Directory to save the file (optional)
 * @returns {string} Path to the saved file
 */
function filterAndSaveEvenNumbers(inputArray, outputDir = __dirname) {
    try {
        // Validate input
        if (!Array.isArray(inputArray)) {
            throw new Error('Input must be an array');
        }
        
        // Filter even numbers from the array
        const evenNumbers = inputArray.filter(num => {
            return typeof num === 'number' && !isNaN(num) && num % 2 === 0;
        });
        
        // Generate a random filename
        const randomFileName = `even_numbers_${Date.now()}_${Math.floor(Math.random() * 1000000)}.json`;
        const filePath = path.join(outputDir, randomFileName);
        
        // Save the even numbers to the file
        fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
        
        console.log(`Even numbers filtered and saved to: ${filePath}`);
        console.log(`Found ${evenNumbers.length} even numbers: [${evenNumbers.join(', ')}]`);
        
        return filePath;
    } catch (error) {
        console.error('Error filtering and saving even numbers:', error.message);
        throw error;
    }
}

// Example usage
console.log('=== Example 1: Mixed array ===');
const testArray1 = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const file1 = filterAndSaveEvenNumbers(testArray1);

console.log('\n=== Example 2: Array with negative numbers ===');
const testArray2 = [-4, -3, -2, -1, 0, 1, 2, 3, 4];
const file2 = filterAndSaveEvenNumbers(testArray2);

console.log('\n=== Example 3: Array with non-numeric values ===');
const testArray3 = [1, 2, 'hello', 4, null, 6, undefined, 8, NaN, 10];
const file3 = filterAndSaveEvenNumbers(testArray3);

module.exports = { filterAndSaveEvenNumbers };