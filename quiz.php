<?php

    $user = $_SESSION['username'];
    $userID = $_SESSION['userID'];

    //pulling up user score
    $sql = "SELECT COALESCE(SUM(qs.score), 0) FROM Quiz_scores qs
            JOIN Users u
            on qs.userID = u.userID
            WHERE u.userID = :userID";

    $stmt = $conn->prepare($sql);
    $stmt->bindParam(':userID', $userID);

    $stmt->execute();
    $totalPoints = $stmt->fetchColumn();

    //selecting random quiz question
    $sql = "SELECT * FROM Questions q
            EXCEPT
            SELECT * FROM Quiz_scores qs
            on q.questionID = qs.questionID
            WHERE :userID = NULL OR score = 0
            ORDER BY RAND() LIMIT 1";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        'userID' => $userID
    ]);
?>

<!DOCTYPE html>
<html lang='en'>
<head>
    <meta charset='UTF-8'>
    <title>Quiz Page</title>
    <link rel= 'stylesheet' href = 'includes/css/quiz.css'>
    <script src="quiz.js" defer></script>
    <?php include 'includes/header.php'; ?>
</head>
<body>

<div id="quizStart">
    <h1>The Frog Quiz</h1>
    <p>How well do you know your frogs?</p>

    <h2>Total Points: <?php echo $totalPoints; ?></h2>

    <button onclick="startQuiz()">Start Quiz</button>
</div>

<div id ="quizQuestions">
    <h2>Question 1</h2>
    <p><?= htmlspecialchars($Questions['question']) ?></p>

    <button>Larva</button>
    <button>Tadpole</button>
    <button>Hatchling</button>
    <button>Nymph</button>

    <button onclick="exitQuiz()">Exit Quiz</button>
</div>

</body>
<?php include 'includes/footer.php'; ?>