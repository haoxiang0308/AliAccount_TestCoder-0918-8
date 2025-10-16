<?php
// MySQL Database Connection Script

// Database configuration
$servername = "localhost"; // Change this to your MySQL server address
$username = "your_username"; // Change this to your MySQL username
$password = "your_password"; // Change this to your MySQL password
$dbname = "your_database"; // Change this to your database name

// Method 1: Procedural approach
echo "<h2>Procedural Approach</h2>\n";
$connection = mysqli_connect($servername, $username, $password, $dbname);

// Check connection
if (!$connection) {
    die("Connection failed: " . mysqli_connect_error());
}
echo "Connected successfully using procedural approach<br>\n";

// Close connection
mysqli_close($connection);

// Method 2: Object-oriented approach
echo "<h2>Object-Oriented Approach</h2>\n";
$connection = new mysqli($servername, $username, $password, $dbname);

// Check connection
if ($connection->connect_error) {
    die("Connection failed: " . $connection->connect_error);
}
echo "Connected successfully using object-oriented approach<br>\n";

// Close connection
$connection->close();

// Method 3: Using PDO (PHP Data Objects)
echo "<h2>PDO Approach</h2>\n";
try {
    $pdo = new PDO("mysql:host=$servername;dbname=$dbname", $username, $password);
    // Set the PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully using PDO approach<br>\n";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage() . "<br>\n";
}

echo "Database connection script completed.";
?>