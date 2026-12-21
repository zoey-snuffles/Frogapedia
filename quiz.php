<?php

    session_start();

    require_once 'includes/db.php';

    $user = $_SESSION['username'];
    $userID = $_SESSION['userID'];
    

    //pulling up user score
    $sql = "SELECT COALESCE(SUM(Quiz_scores.score), 0) FROM Quiz_scores 
            JOIN Users
            USING (userId)
            WHERE userID = :userID";

    $stmt = $pdo->prepare($sql);
    $stmt->execute([
                    'userID' => $userID
                ]);

    $totalPoints = $stmt->fetchColumn();

    //pull questions that a user hasnt already answered correctly
    $sql = "SELECT q.*
            FROM Questions q
            LEFT JOIN Quiz_scores qs
            ON q.questionID = qs.questionsID
            AND qs.userID = :userID
            WHERE qs.questionsID IS NULL OR qs.score = 0
            ORDER BY RAND()
            LIMIT 1";

    $stmt = $pdo->prepare($sql);

    $stmt->execute([
        'userID' => $userID
    ]);

    $question = $stmt->fetch(PDO::FETCH_ASSOC);

    //testing what the query returns
    /*echo '<pre>';
    var_dump($question);
    echo '</pre>';*/
        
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
    <p><?= htmlspecialchars($question['questions']) ?></p>

    <button>Larva</button>
    <button>Tadpole</button>
    <button>Hatchling</button>
    <button>Nymph</button>

    <button onclick="exitQuiz()">Exit Quiz</button>
</div>

</body>
<?php include 'includes/footer.php'; ?>