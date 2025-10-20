open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number as an example processing
    |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10

// Generate a random filename
let random = Random()
let randomFileName = sprintf "processed_numbers_%d.txt" (random.Next(1000, 9999))

// Example list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Convert the processed numbers to a string
let content = 
    processedNumbers 
    |> List.map string 
    |> String.concat "\n"

// Write the processed numbers to the file
File.WriteAllText(randomFileName, content)

printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" randomFileName