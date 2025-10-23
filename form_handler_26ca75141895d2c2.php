<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the form data file path
$data_file = __DIR__ . '/form_data.txt';

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Collect and sanitize form data
    $name = isset($_POST['name']) ? sanitize_input($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitize_input($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitize_input($_POST['message']) : '';
    $subject = isset($_POST['subject']) ? sanitize_input($_POST['subject']) : '';
    
    // Validation
    $errors = [];
    
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data to save
        $form_data = [
            'timestamp' => date('Y-m-d H:i:s'),
            'name' => $name,
            'email' => $email,
            'subject' => $subject,
            'message' => $message
        ];
        
        // Convert to string format
        $data_string = "-------------------------\n";
        $data_string .= "Date: " . $form_data['timestamp'] . "\n";
        $data_string .= "Name: " . $form_data['name'] . "\n";
        $data_string .= "Email: " . $form_data['email'] . "\n";
        $data_string .= "Subject: " . $form_data['subject'] . "\n";
        $data_string .= "Message: " . $form_data['message'] . "\n";
        $data_string .= "-------------------------\n\n";
        
        // Save to file
        if (file_put_contents($data_file, $data_string, FILE_APPEND | LOCK_EX)) {
            $success_message = "Form submitted successfully!";
        } else {
            $errors[] = "Error saving form data";
        }
    }
}

// Display the form
function display_form() {
    global $errors, $name, $email, $subject, $message;
    
    echo '<!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            textarea { height: 120px; }
            .btn { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            .btn:hover { background-color: #45a049; }
            .error { color: red; margin-bottom: 10px; }
            .success { color: green; margin-bottom: 10px; }
        </style>
    </head>
    <body>
        <h2>Contact Form</h2>';
    
    // Display errors if any
    if (!empty($errors)) {
        echo '<div class="error"><strong>Errors:</strong><ul>';
        foreach ($errors as $error) {
            echo '<li>' . $error . '</li>';
        }
        echo '</ul></div>';
    }
    
    // Display success message if available
    if (isset($success_message)) {
        echo '<div class="success">' . $success_message . '</div>';
    }
    
    echo '<form method="post" action="">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="' . (isset($name) ? htmlspecialchars($name) : '') . '" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="' . (isset($email) ? htmlspecialchars($email) : '') . '" required>
            </div>
            
            <div class="form-group">
                <label for="subject">Subject:</label>
                <input type="text" id="subject" name="subject" value="' . (isset($subject) ? htmlspecialchars($subject) : '') . '">
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" required>' . (isset($message) ? htmlspecialchars($message) : '') . '</textarea>
            </div>
            
            <button type="submit" class="btn">Submit</button>
        </form>
    </body>
    </html>';
}

// Show the form
display_form();
?>