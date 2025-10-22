<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    if (empty($name) || empty($email)) {
        $error = "Name and email are required fields.";
    } else {
        // Validate email format
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $error = "Invalid email format.";
        } else {
            // Prepare data for saving
            $data = [
                'name' => $name,
                'email' => $email,
                'message' => $message,
                'timestamp' => date('Y-m-d H:i:s')
            ];
            
            // Save to file (in JSON format)
            $filename = 'form_data_' . date('Y-m-d') . '.json';
            $existing_data = [];
            
            if (file_exists($filename)) {
                $existing_data = json_decode(file_get_contents($filename), true) ?: [];
            }
            
            $existing_data[] = $data;
            file_put_contents($filename, json_encode($existing_data, JSON_PRETTY_PRINT));
            
            $success = "Form submitted successfully!";
        }
    }
}

// Generate a random filename
$random_filename = 'form_handler_' . bin2hex(random_bytes(8)) . '.php';

// Copy the current script to the random filename
copy('form_handler.php', $random_filename);

echo "<h2>Form Processing Script</h2>";
echo "<p>Script saved with random filename: <strong>$random_filename</strong></p>";

if (isset($error)) {
    echo "<p style='color: red;'>Error: $error</p>";
}

if (isset($success)) {
    echo "<p style='color: green;'>$success</p>";
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Form Processing Example</title>
</head>
<body>
    <h3>Sample Form</h3>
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
</html>