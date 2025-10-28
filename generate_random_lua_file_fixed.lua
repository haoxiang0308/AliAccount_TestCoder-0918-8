-- Script to generate a random named Lua file with student grades and average calculation

-- Function to generate a random string
function random_string(length)
    local result = {}
    for i = 1, length do
        -- Generate a random character (a-z, A-Z, 0-9)
        local choice = math.random(3)
        if choice == 1 then
            -- lowercase letter
            table.insert(result, string.char(math.random(97, 122)))
        elseif choice == 2 then
            -- uppercase letter
            table.insert(result, string.char(math.random(65, 90)))
        else
            -- digit
            table.insert(result, string.char(math.random(48, 57)))
        end
    end
    return table.concat(result)
end

-- Create a table to store student grades
local student_grades = {
    ["Alice"] = 85,
    ["Bob"] = 92,
    ["Charlie"] = 78,
    ["Diana"] = 96,
    ["Eve"] = 88
}

-- Function to calculate average grade
function calculate_average(grades)
    local total = 0
    local count = 0
    
    for name, grade in pairs(grades) do
        total = total + grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return total / count
    end
end

-- Calculate the average grade
local average_grade = calculate_average(student_grades)

-- Generate a random filename
math.randomseed(os.time()) -- Seed the random number generator
local random_filename = random_string(10) .. ".lua"

-- Create the content for the new file
local file_content = "-- Randomly generated Lua file with student grades\n"
file_content = file_content .. "-- Generated on " .. os.date("%Y-%m-%d %H:%M:%S") .. "\n\n"
file_content = file_content .. "-- Student grades table\n"
file_content = file_content .. "local student_grades = {\n"

-- Add each student and their grade to the content
for name, grade in pairs(student_grades) do
    file_content = file_content .. "    [\"" .. name .. "\"] = " .. grade .. ",\n"
end

file_content = file_content .. "}\n\n"
file_content = file_content .. "-- Function to calculate average grade\n"
file_content = file_content .. "function calculate_average(grades)\n"
file_content = file_content .. "    local total = 0\n"
file_content = file_content .. "    local count = 0\n"
file_content = file_content .. "    \n"
file_content = file_content .. "    for name, grade in pairs(grades) do\n"
file_content = file_content .. "        total = total + grade\n"
file_content = file_content .. "        count = count + 1\n"
file_content = file_content .. "    end\n"
file_content = file_content .. "    \n"
file_content = file_content .. "    if count == 0 then\n"
file_content = file_content .. "        return 0\n"
file_content = file_content .. "    else\n"
file_content = file_content .. "        return total / count\n"
file_content = file_content .. "    end\n"
file_content = file_content .. "end\n\n"
file_content = file_content .. "-- Calculate the average grade\n"
file_content = file_content .. "local average_grade = calculate_average(student_grades)\n\n"
file_content = file_content .. "-- Print the results\n"
file_content = file_content .. 'print("Student Grades:")\n'
file_content = file_content .. "for name, grade in pairs(student_grades) do\n"
file_content = file_content .. '    print(name .. ": " .. grade)\n'
file_content = file_content .. "end\n\n"
file_content = file_content .. 'print("\\nAverage Grade: " .. string.format("%.2f", average_grade))\n\n'
file_content = file_content .. "-- Return the table and average for potential use\n"
file_content = file_content .. "return {\n"
file_content = file_content .. "    grades = student_grades,\n"
file_content = file_content .. "    average = average_grade\n"
file_content = file_content .. "}\n"

-- Write the content to the random named file
local file = io.open(random_filename, "w")
if file then
    file:write(file_content)
    file:close()
    print("Random Lua file created: " .. random_filename)
else
    print("Error: Could not create file " .. random_filename)
end