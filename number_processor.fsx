open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10
    |> List.sort  // Sort in ascending order

// Generate a random filename
let random = Random()
let randomFileName = sprintf "processed_numbers_%d.txt" (random.Next(10000, 99999))

// Create a sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Convert the list to a string for saving
let content = 
    processedNumbers
    |> List.map string
    |> String.concat ", "

// Save to file
File.WriteAllText(randomFileName, content)

printfn "Processed numbers: %A" processedNumbers
printfn "Saved to file: %s" randomFileName