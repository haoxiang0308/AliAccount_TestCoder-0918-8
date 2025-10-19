-- Function to generate a random string
local function randomString(length)
    local result = {}
    for i = 1, length do
        -- Using characters from 'a' to 'z' and '0' to '9'
        local charType = math.random(2)
        if charType == 1 then
            result[i] = string.char(math.random(97, 122)) -- 'a' to 'z'
        else
            result[i] = string.char(math.random(48, 57)) -- '0' to '9'
        end
    end
    return table.concat(result)
end

-- Create a random filename
local randomName = randomString(10)
local filename = randomName .. ".lua"

-- Lua table to store student grades
local studentGrades = {
    {name = "Alice", grade = 85},
    {name = "Bob", grade = 92},
    {name = "Charlie", grade = 78},
    {name = "Diana", grade = 96},
    {name = "Eve", grade = 88}
}

-- Function to calculate average grade
function calculateAverage(grades)
    local sum = 0
    local count = 0
    
    for i, student in ipairs(grades) do
        sum = sum + student.grade
        count = count + 1
    end
    
    if count == 0 then
        return 0
    else
        return sum / count
    end
end

-- Calculate the average
local average = calculateAverage(studentGrades)

-- Create file content as a string
local fileContent = "-- Student grades data\n"
fileContent = fileContent .. "local studentGrades = {\n"
for i, student in ipairs(studentGrades) do
    fileContent = fileContent .. "    {name = \"" .. student.name .. "\", grade = " .. student.grade .. "},\n"
end
fileContent = fileContent .. "}\n\n"
fileContent = fileContent .. "-- Average grade: " .. string.format("%.2f", average) .. "\n"
fileContent = fileContent .. "return {\n"
fileContent = fileContent .. "    grades = studentGrades,\n"
fileContent = fileContent .. "    average = " .. average .. "\n"
fileContent = fileContent .. "}"

-- Write the content to the random-named file
local file = io.open(filename, "w")
if file then
    file:write(fileContent)
    file:close()
    print("File created: " .. filename)
    print("Student Grades:")
    for i, student in ipairs(studentGrades) do
        print(student.name .. ": " .. student.grade)
    end
    print("\nAverage Grade: " .. string.format("%.2f", average))
else
    print("Error: Could not create file " .. filename)
end