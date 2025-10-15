//
//  string_extension_0b3d1cf8.swift
//  String Extension for Reverse Method
//

import Foundation

extension String {
    /// Reverses the string and returns a new reversed string
    func reversed() -> String {
        return String(self.reversed())
    }
}

// Example usage:
// let originalString = "Hello, World!"
// let reversedString = originalString.reversed()
// print(reversedString) // Output: "!dlroW ,olleH"