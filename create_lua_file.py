import random
import string

def generate_random_filename(length=10):
    """Generate a random filename with .lua extension"""
    letters_and_digits = string.ascii_lowercase + string.digits
    random_string = ''.join(random.choice(letters_and_digits) for i in range(length))
    return random_string + ".lua"

def calculate_average(grades):
    """Calculate the average grade from a list of student grades"""
    if not grades:
        return 0
    total = sum(student['grade'] for student in grades)
    return total / len(grades)

def create_lua_content():
    """Create the content for the Lua file"""
    # Student grades data
    student_grades = [
        {'name': "Alice", 'grade': 85},
        {'name': "Bob", 'grade': 92},
        {'name': "Charlie", 'grade': 78},
        {'name': "Diana", 'grade': 96},
        {'name': "Eve", 'grade': 88}
    ]
    
    # Calculate average
    average = calculate_average(student_grades)
    
    # Create Lua file content
    lua_content = "-- Student grades data\n"
    lua_content += "local studentGrades = {\n"
    for student in student_grades:
        lua_content += f"    {{name = \"{student['name']}\", grade = {student['grade']} }},\n"
    lua_content += "}\n\n"
    lua_content += f"-- Average grade: {average:.2f}\n"
    lua_content += "return {\n"
    lua_content += "    grades = studentGrades,\n"
    lua_content += f"    average = {average}\n"
    lua_content += "}"
    
    return lua_content, student_grades, average

def main():
    # Generate random filename
    filename = generate_random_filename()
    
    # Get Lua content and data
    lua_content, student_grades, average = create_lua_content()
    
    # Write content to the random-named file
    with open(filename, 'w') as f:
        f.write(lua_content)
    
    print(f"File created: {filename}")
    print("Student Grades:")
    for student in student_grades:
        print(f"{student['name']}: {student['grade']}")
    print(f"\nAverage Grade: {average:.2f}")
    
    # Also print the content of the created file
    print(f"\nContent of {filename}:")
    print(lua_content)

if __name__ == "__main__":
    main()