<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Set the content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to generate a random string
function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString;
}

// Check if form was submitted using POST method
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process the form data
    $formData = array();
    
    // Collect all form fields
    foreach ($_POST as $key => $value) {
        // Sanitize the input to prevent XSS
        $formData[$key] = htmlspecialchars(stripslashes(trim($value)));
    }
    
    // Generate a random filename
    $randomFileName = 'form_data_' . generateRandomString() . '.txt';
    $filePath = $randomFileName;
    
    // Prepare data to save
    $dataToSave = "Form Submission Data:\n";
    $dataToSave .= "Submitted on: " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    
    foreach ($formData as $field => $value) {
        $dataToSave .= "$field: $value\n";
    }
    
    $dataToSave .= "\n";
    
    // Save the form data to the file
    if (file_put_contents($filePath, $dataToSave, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Form data saved to: <strong>$randomFileName</strong></p>";
        echo "<p>Data saved:</p><pre>$dataToSave</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not save the form data to the file.</p>";
    }
} else {
    // Display a simple form for testing
    echo "<!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h1>Sample Form</h1>
        <form method='post' action=''>
            <p>
                <label for='name'>Name:</label><br>
                <input type='text' id='name' name='name' required>
            </p>
            <p>
                <label for='email'>Email:</label><br>
                <input type='email' id='email' name='email' required>
            </p>
            <p>
                <label for='message'>Message:</label><br>
                <textarea id='message' name='message' rows='4' cols='50'></textarea>
            </p>
            <p>
                <input type='submit' value='Submit'>
            </p>
        </form>
    </body>
    </html>";
}
?>