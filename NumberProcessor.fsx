open System
open System.IO
open System.Collections.Generic

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average (List.map float numbers)
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    
    (sum, average, max, min, squared)

// Generate a random filename
let generateRandomFileName extension =
    let random = Random()
    let chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    let nameLength = 10
    let fileName = 
        [1..nameLength] 
        |> List.map (fun _ -> chars.[random.Next(chars.Length)])
        |> List.toArray
        |> System.String
    sprintf "%s%s" fileName extension

// Main execution
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

let (sum, average, max, min, squared) = processNumbers numbers

// Create output string
let output = 
    sprintf "Original numbers: %A\nSum: %d\nAverage: %.2f\nMax: %d\nMin: %d\nSquared: %A" 
        numbers sum average max min squared

// Generate random filename and save
let fileName = generateRandomFileName ".txt"
File.WriteAllText(fileName, output)

printfn "Numbers processed and saved to: %s" fileName
printfn "%s" output