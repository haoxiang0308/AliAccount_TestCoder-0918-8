# Filter Even Numbers Function

This JavaScript function filters even numbers from an array and saves them to a randomly named JSON file.

## Function Description

The `filterAndSaveEvenNumbers` function:
- Takes an array of numbers as input
- Filters out the even numbers
- Saves the even numbers to a randomly named JSON file
- Returns the path to the saved file

## Features

- Validates input to ensure it's an array
- Handles negative numbers correctly
- Filters out non-numeric values (strings, null, undefined, NaN)
- Generates random filenames using timestamp and random number
- Provides detailed console output

## Usage

```javascript
const { filterAndSaveEvenNumbers } = require('./filterEvenNumbers');

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const filePath = filterAndSaveEvenNumbers(numbers);
// Creates a file like: even_numbers_1760676661868_985317.json
```

## Example Output

For an input array `[1, 2, 3, 4, 5, 6, 7, 8, 9, 10]`, the function will create a JSON file containing:
```json
[
  2,
  4,
  6,
  8,
  10
]
```

## File Naming

The generated files follow the pattern: `even_numbers_[timestamp]_[random_number].json`