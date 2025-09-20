<?php
session_start();

// Database connection
$servername = "localhost";
$username = "root";  // Change if needed
$password = "";  // Add password if required
$dbname = "question_paper_db";

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die(json_encode(["success" => false, "message" => "Database connection failed"]));
}

// Check if form is submitted
if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST["action"]) && $_POST["action"] === "register") {
    $name = mysqli_real_escape_string($conn, $_POST["name"]);
    $email = mysqli_real_escape_string($conn, $_POST["email"]);
    $password = mysqli_real_escape_string($conn, $_POST["password"]);
    $confirm_password = mysqli_real_escape_string($conn, $_POST["confirmPassword"]);
    $role = mysqli_real_escape_string($conn, $_POST["userRole"]);

    // Check if passwords match
    if ($password !== $confirm_password) {
        echo json_encode(["success" => false, "message" => "Passwords do not match!"]);
        exit();
    }

    // Check if email already exists
    $checkEmail = "SELECT * FROM users WHERE email = '$email'";
    $result = $conn->query($checkEmail);
    if ($result->num_rows > 0) {
        echo json_encode(["success" => false, "message" => "Email already registered!"]);
        exit();
    }

    // Hash the password
    $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

    // Insert user data
    $sql = "INSERT INTO users (name, email, password, user_role) VALUES ('$name', '$email', '$hashedPassword', '$role')";
    if ($conn->query($sql) === TRUE) {
        // Redirect to dashboard.html on success
        echo "<script>
                alert('Registration successful! Redirecting...');
                window.location.href = '../dashboard.html';
              </script>";
    } else {
        echo "<script>
                alert('Error: " . $conn->error . "');
                window.history.back();
              </script>";
    }
}

$conn->close();
?>
