<?php
// Simple form handler script
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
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
    
    if (empty($errors)) {
        // Save to file or database (here we'll save to a text file)
        $data = "Name: $name\nEmail: $email\nMessage: $message\n---\n";
        file_put_contents('form_submissions.txt', $data, FILE_APPEND | LOCK_EX);
        
        echo "Form submitted successfully!";
    } else {
        echo "Errors:\n";
        foreach ($errors as $error) {
            echo "- $error\n";
        }
    }
} else {
    // Display a simple form for testing
    echo '
    <form method="post" action="">
        Name: <input type="text" name="name" required><br><br>
        Email: <input type="email" name="email" required><br><br>
        Message: <textarea name="message" required></textarea><br><br>
        <input type="submit" value="Submit">
    </form>';
}
?>