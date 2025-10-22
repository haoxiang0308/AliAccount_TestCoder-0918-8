<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Function to generate a random filename
function generateRandomFilename($extension = 'txt') {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < 10; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString . '.' . $extension;
}

// Process form data if form was submitted
if ($_POST) {
    // Sanitize input data
    $formData = array();
    foreach ($_POST as $key => $value) {
        $formData[$key] = htmlspecialchars(stripslashes(trim($value)));
    }
    
    // Generate random filename
    $randomFileName = generateRandomFilename('txt');
    $filePath = __DIR__ . '/' . $randomFileName;
    
    // Save form data to file
    $fileContent = "Form Submission Data:\n";
    $fileContent .= "Submitted at: " . date('Y-m-d H:i:s') . "\n\n";
    
    foreach ($formData as $field => $value) {
        $fileContent .= ucfirst($field) . ": " . $value . "\n";
    }
    
    $fileContent .= "\n--- End of Submission ---\n";
    
    // Write to file
    if (file_put_contents($filePath, $fileContent)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Your data has been saved to: <strong>{$randomFileName}</strong></p>";
        echo "<p>Content saved:</p><pre>{$fileContent}</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not write to file.</p>";
    }
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>';
}
?>