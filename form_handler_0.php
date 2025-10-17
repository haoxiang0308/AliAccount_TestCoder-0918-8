<?php
/**
 * PHP Script for Processing Form Data
 * This script handles form submission, validates input, sanitizes data, and processes it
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
        return "$fieldName is required.";
    }
    return "";
}

// Process form data when form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize form data
    $name = sanitizeInput($_POST["name"] ?? "");
    $email = sanitizeInput($_POST["email"] ?? "");
    $message = sanitizeInput($_POST["message"] ?? "");
    
    // Validation errors array
    $errors = [];
    
    // Validate required fields
    $nameError = validateRequired($name, "Name");
    if (!empty($nameError)) {
        $errors[] = $nameError;
    }
    
    $emailError = validateRequired($email, "Email");
    if (!empty($emailError)) {
        $errors[] = $emailError;
    }
    
    // Validate email format
    if (!validateEmail($email)) {
        $errors[] = "Invalid email format.";
    }
    
    $messageError = validateRequired($message, "Message");
    if (!empty($messageError)) {
        $errors[] = $messageError;
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Here you can save to database, send email, or perform other actions
        echo "<h2>Form Submission Successful</h2>";
        echo "<p>Name: " . $name . "</p>";
        echo "<p>Email: " . $email . "</p>";
        echo "<p>Message: " . $message . "</p>";
        
        // Example: Log the submission to a file
        $logData = date("Y-m-d H:i:s") . " - Name: $name, Email: $email, Message: $message\n";
        file_put_contents("form_submissions.log", $logData, FILE_APPEND | LOCK_EX);
        
        echo "<p>Your form has been submitted successfully!</p>";
    } else {
        // Display errors
        echo "<h2>Form Submission Errors</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo "<a href='javascript:history.back()'>Go Back</a>";
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 50px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 300px; padding: 8px; }
            textarea { height: 100px; }
            .submit-btn { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
            .submit-btn:hover { background: #005a87; }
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
                <textarea id="message" name="message" required></textarea>
            </div>
            
            <button type="submit" class="submit-btn">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>