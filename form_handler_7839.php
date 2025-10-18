<?php
/**
 * Form Processing Script
 * Handles form submission with validation and sanitization
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    
    // Initialize an array to store form data
    $formData = array();
    $errors = array();
    
    // Process name field
    if (isset($_POST["name"])) {
        $name = sanitizeInput($_POST["name"]);
        if (empty($name)) {
            $errors[] = "Name is required";
        } else {
            $formData['name'] = $name;
        }
    }
    
    // Process email field
    if (isset($_POST["email"])) {
        $email = sanitizeInput($_POST["email"]);
        if (empty($email)) {
            $errors[] = "Email is required";
        } else if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Invalid email format";
        } else {
            $formData['email'] = $email;
        }
    }
    
    // Process message field
    if (isset($_POST["message"])) {
        $message = sanitizeInput($_POST["message"]);
        if (empty($message)) {
            $errors[] = "Message is required";
        } else {
            $formData['message'] = $message;
        }
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // Save form data to a file (in a real application, you might save to a database)
        $filename = "form_submissions_" . date("Y-m-d") . ".txt";
        $logData = date("Y-m-d H:i:s") . " - Name: " . $formData['name'] . 
                  ", Email: " . $formData['email'] . 
                  ", Message: " . $formData['message'] . "\n";
        
        file_put_contents($filename, $logData, FILE_APPEND | LOCK_EX);
        
        // Success response
        $successMessage = "Form submitted successfully!";
    }
} else {
    // If not a POST request, initialize variables
    $errors = array();
    $successMessage = "";
    $formData = array(
        'name' => '',
        'email' => '',
        'message' => ''
    );
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Form Handler Example</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; }
        input[type="text"], input[type="email"], textarea { width: 300px; padding: 8px; }
        textarea { height: 100px; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
        .submit-btn { padding: 10px 20px; background: #007cba; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <h2>Form Example</h2>
    
    <?php if (!empty($errors)): ?>
        <div class="error">
            <ul>
            <?php foreach ($errors as $error): ?>
                <li><?php echo $error; ?></li>
            <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($successMessage) && $successMessage): ?>
        <div class="success"><?php echo $successMessage; ?></div>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($formData['name']) ? $formData['name'] : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($formData['email']) ? $formData['email'] : ''; ?>">
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message"><?php echo isset($formData['message']) ? $formData['message'] : ''; ?></textarea>
        </div>
        
        <button type="submit" class="submit-btn">Submit</button>
    </form>
</body>
</html>