// F# program to process a list of numbers

// Function to calculate the sum of a list
let sumList lst = List.sum lst

// Function to calculate the average of a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else (float (List.sum lst)) / (float (List.length lst))

// Function to find the maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find the minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to square each number in the list
let squareList lst = List.map (fun x -> x * x) lst

// Function to filter positive numbers
let positiveOnly lst = List.filter (fun x -> x > 0) lst

// Function to get even numbers only
let evenOnly lst = List.filter (fun x -> x % 2 = 0) lst

// Main processing function
let processNumbers numbers =
    printfn "Original list: %A" numbers
    printfn "Sum: %d" (sumList numbers)
    printfn "Average: %.2f" (averageList numbers)
    printfn "Maximum: %A" (maxList numbers)
    printfn "Minimum: %A" (minList numbers)
    printfn "Squared values: %A" (squareList numbers)
    printfn "Positive numbers only: %A" (positiveOnly numbers)
    printfn "Even numbers only: %A" (evenOnly numbers)
    printfn "---"

// Example usage with different lists
let sampleNumbers = [1; 5; -3; 8; 2; 10; -1; 7; 0; 15]
processNumbers sampleNumbers

let moreNumbers = [15; 23; 8; 42; 3; 16; 9; -5; -12]
processNumbers moreNumbers

let negativeNumbers = [-1; -5; -10; -3; -8]
processNumbers negativeNumbers

printfn "Program completed successfully!"