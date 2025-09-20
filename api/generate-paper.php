<?php
$servername = "localhost";
$username = "root";
$password = "";
$dbname = "question_paper_db";

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$subject = $_POST['paperSubject'];
$totalMarks = $_POST['totalMarks'];
$easy = isset($_POST['easyPercentage']) ? (int) $_POST['easyPercentage'] : 0;
$medium = isset($_POST['mediumPercentage']) ? (int) $_POST['mediumPercentage'] : 0;
$hard = isset($_POST['hardPercentage']) ? (int) $_POST['hardPercentage'] : 0;


$easyMarks = ($totalMarks * $easy) / 100;
$mediumMarks = ($totalMarks * $medium) / 100;
$hardMarks = ($totalMarks * $hard) / 100;

function fetchQuestions($conn, $subject, $difficulty, $marks) {
    $query = "SELECT * FROM questions WHERE subject='$subject' AND difficulty='$difficulty' ORDER BY RAND() LIMIT 5";
    $result = $conn->query($query);
    $questions = [];
    $sumMarks = 0;

    while ($row = $result->fetch_assoc()) {
        if ($sumMarks + $row['marks'] <= $marks) {
            $questions[] = $row;
            $sumMarks += $row['marks'];
        }
    }
    return $questions;
}

$paper = array_merge(
    fetchQuestions($conn, $subject, 'Easy', $easyMarks),
    fetchQuestions($conn, $subject, 'Medium', $mediumMarks),
    fetchQuestions($conn, $subject, 'Hard', $hardMarks)
);

$conn->close();
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Generated Question Paper</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background: #f4f4f4;
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .paper-container {
            background: white;
            padding: 30px;
            width: 80%;
            max-width: 800px;
            box-shadow: 0px 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
            animation: fadeIn 1s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        h2, h3 {
            text-align: center;
            color: #333;
        }
        hr {
            border: 1px solid #ddd;
            margin-bottom: 20px;
        }
        .question {
            margin-bottom: 15px;
            padding: 10px;
            background: #fafafa;
            border-left: 4px solid #007bff;
            box-shadow: 2px 2px 5px rgba(0, 0, 0, 0.1);
            border-radius: 5px;
            animation: slideIn 0.5s ease-in-out;
        }
        @keyframes slideIn {
            from { opacity: 0; transform: translateX(-20px); }
            to { opacity: 1; transform: translateX(0); }
        }
        .question strong {
            color: #007bff;
        }
    </style>
</head>
<body>
    <div class="paper-container">
        <h2>Generated Question Paper</h2>
        <h3>Subject: <?php echo htmlspecialchars($subject); ?></h3>
        <hr>
        <?php foreach ($paper as $index => $q) { ?>
            <div class="question">
                <p><strong>Q<?php echo $index + 1; ?>:</strong> <?php echo htmlspecialchars($q['question']); ?> <em>(<?php echo $q['marks']; ?> marks)</em></p>
            </div>
        <?php } ?>
    </div>
</body>
</html>

