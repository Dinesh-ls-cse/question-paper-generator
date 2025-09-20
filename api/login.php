<?php
session_start();

// Database Connection
$servername = "localhost";
$username = "root";  // Change if needed
$password = "";  // Add password if required
$dbname = "question_paper_db";

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die(json_encode(["success" => false, "message" => "Database connection failed"]));
}

// Handle login request
if ($_SERVER["REQUEST_METHOD"] == "POST" && isset($_POST["action"]) && $_POST["action"] === "login") {
    $email = mysqli_real_escape_string($conn, $_POST["email"]);
    $password = mysqli_real_escape_string($conn, $_POST["password"]);

    // Check if user exists
    $sql = "SELECT * FROM users WHERE email = '$email'";
    $result = $conn->query($sql);

    if ($result->num_rows > 0) {
        $user = $result->fetch_assoc();
        
        // Verify password
        if (password_verify($password, $user['password'])) {
            $_SESSION['user_id'] = $user['id'];
            $_SESSION['name'] = $user['name'];
            $_SESSION['role'] = $user['user_role'];

            echo "<script>
                alert('Registration successful! Redirecting...');
                window.location.href = '../dashboard.html';
              </script>";
        } else {
            echo json_encode(["success" => false, "message" => "Invalid password!"]);
        }
    } else {
        echo json_encode(["success" => false, "message" => "No account found with this email!"]);
    }
}

$conn->close();
?>
