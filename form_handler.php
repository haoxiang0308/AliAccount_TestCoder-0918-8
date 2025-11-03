<?php
/**
 * Form Handler Script
 * Processes form submissions and saves data
 */

// Generate a random filename for the output
$random_filename = 'form_data_' . uniqid() . '.txt';

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Collect form data
    $form_data = [];
    
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $form_data[$key] = implode(', ', $value);
        } else {
            $form_data[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Prepare data to save
    $data_to_save = "Form Submission - " . date('Y-m-d H:i:s') . "\n";
    $data_to_save .= "------------------------\n";
    
    foreach ($form_data as $field => $value) {
        $data_to_save .= "$field: $value\n";
    }
    
    $data_to_save .= "\n";
    
    // Save form data to file with random name
    if (file_put_contents($random_filename, $data_to_save, FILE_APPEND | LOCK_EX)) {
        echo "<h2>Form submitted successfully!</h2>";
        echo "<p>Data saved to file: <strong>$random_filename</strong></p>";
        echo "<p>Submitted data:</p>";
        echo "<pre>" . print_r($form_data, true) . "</pre>";
    } else {
        echo "<h2>Error saving form data!</h2>";
        echo "<p>Could not write to file: $random_filename</p>";
    }
} else {
    // Display a simple form for testing
    echo '<!DOCTYPE html>
    <html>
    <head>
        <title>Test Form</title>
    </head>
    <body>
        <h2>Test Form</h2>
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
                <textarea id="message" name="message" rows="5" cols="40"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>';
}
?>