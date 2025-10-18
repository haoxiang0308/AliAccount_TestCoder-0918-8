<?php
/**
 * Form Processing Script
 * Handles form submission, validates input, and processes data
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Function to validate required fields
function validateRequired($field, $fieldName) {
    if (empty($field)) {
        return $fieldName . " is required.<br>";
    }
    return "";
}

// Check if form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = array();
    
    // Process name
    $name = sanitizeInput($_POST["name"]);
    $errors[] = validateRequired($name, "Name");
    
    // Process email
    $email = sanitizeInput($_POST["email"]);
    $errors[] = validateRequired($email, "Email");
    if (!empty($email) && !validateEmail($email)) {
        $errors[] = "Invalid email format.<br>";
    }
    
    // Process message
    $message = sanitizeInput($_POST["message"]);
    $errors[] = validateRequired($message, "Message");
    
    // Remove empty error messages
    $errors = array_filter($errors);
    
    // If no errors, process the form
    if (empty($errors)) {
        // Here you would typically save to database, send email, etc.
        echo "<h2>Form Submitted Successfully!</h2>";
        echo "<p>Name: " . $name . "</p>";
        echo "<p>Email: " . $email . "</p>";
        echo "<p>Message: " . $message . "</p>";
        
        // Example: Save to file
        $formData = "Name: $name\nEmail: $email\nMessage: $message\n---\n";
        file_put_contents("form_submissions.txt", $formData, FILE_APPEND | LOCK_EX);
        
        echo "<p>Your form has been processed successfully.</p>";
    } else {
        // Display errors
        echo "<h2>Form Errors:</h2>";
        foreach ($errors as $error) {
            if (!empty($error)) {
                echo "<p style='color: red;'>" . $error . "</p>";
            }
        }
        echo "<a href='javascript:history.back()'>Go back and fix errors</a>";
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>