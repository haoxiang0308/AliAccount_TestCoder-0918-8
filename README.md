# Zig Point Structure

This directory contains a Zig program that defines a structure for storing point information (x, y coordinates) and saves an instance of this structure to a binary file with a random name.

## Files

- `point.zig`: The main Zig source file containing the Point structure and code to save it to a file
- `point_<random_number>.bin`: The binary file that will be created when the program runs (not included in this repository)

## How to Run

To run this program, you need to have Zig installed. You can download it from [ziglang.org](https://ziglang.org/).

After installing Zig, run the following command in this directory:

```sh
zig run point.zig
```

This will create a binary file with a random name containing the point data.