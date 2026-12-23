<?php

    session_start();

    require_once 'includes/db.php';

    //must be logged in to do the quiz
    if (!isset($_SESSION['userID'])) {
        header('Location: login.php');
        exit;
    }

    $user = $_SESSION['username'];
    $userID = $_SESSION['userID'];

    //so the question doesnt change every reload
    $quiz = $_SESSION['frogQuiz'] ?? null;

    // Clear the quiz if a different user logs in
    if ($quiz !== null && $quiz['userID'] !== $userID) {
        unset($_SESSION['frogQuiz']);
        $quiz = null;
    }

    //must be initalised outside POST as before POST they dont exist otherwise
    $selected_answer = null;
    $isCorrect = false;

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

    
    
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {

        $action = $_POST['action'] ?? '';

        // Exit quiz
        if ($action === 'exit') {

            unset($_SESSION['frogQuiz']);

        }else {

            //pull questions that a user hasnt already answered correctly
            $sql = "SELECT q.* FROM Questions q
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

            //save correct answer from row selected
            $correct_answer = $question['correct'];

            //testing what the query returns
            /*echo '<pre>';
            var_dump($question);
            echo '</pre>';*/

            //gather correct and incorrect answers + shuffle them
            $sql = "SELECT correct, wrong1, wrong2, wrong3 FROM Questions
                    WHERE questionsID = :questionsID";

            $stmt = $pdo->prepare($sql);

            $stmt->execute([
                'questionsID' => $question['questionsID']
            ]);

            $answers = $stmt->fetch(PDO::FETCH_NUM);

            // Randomise answer order
            shuffle($answers);

            //check if answer is correct
            $selected_answer = $_POST['answer'] ?? null;
            $correct_answer = $question['correct'];

            $isCorrect = $selected_answer === $correct_answer;

            if($isCorrect){
                $sql = "INSERT INTO Quiz_scores (userID, questionsID, score)
                        VALUES (:userID, :questionsID, 1)";
                
                $stmt = $pdo->prepare($sql);
                $stmt->execute([
                    'userID' => $userID,
                    'questionsID' => $question['questionsID']
                ]);
            }
        

            //store all the info for session
            $_SESSION['frogQuiz'] = [
                        'userID' => $userID,
                        'number' => $questionNumber,
                        'question' => $question ?: null,
                        'answers' => $answers,
                        'selected_answer' => null
                    ];
        }
    }



    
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

<div id="quizStart" style='display: <?= $quiz === null ? 'block' : 'none' ?>;'>
    <h1>The Frog Quiz</h1>
    <p>How well do you know your frogs?</p>

    <h2>Total Points: <?php echo $totalPoints; ?></h2>

     <button name='action' value='start'>
            Start Quiz
        </button>
</div>

<div id ="quizQuestions" style='display: <?= $quiz !== null ? 'block' : 'none' ?>;'>

    <?php if ($question !== null): ?>

    <h2>Todays Question </h2>
    <p><?= htmlspecialchars($question['questions']) ?></p>
    <?php endif; ?>

    <form method='POST'>

    <?php foreach ($answers as $answer): ?>

        <!--used to pass id and correct answer-->
        <input type='hidden' name='action' value='answer'>
        <input type='hidden' name='questionID' value='<?= $question['questionID'] ?>'>

        <button type='submit' name='answer' value='<?= htmlspecialchars($answer) ?>'

            class='<?php if ($selected_answer !== null) {
                            if ($answer === $correct_answer) {
                                echo 'correct';
                            } elseif ($answer === $selected_answer) {
                                echo 'incorrect';
                            }
                        }?>'

            <?= $selected_answer !== null ? 'disabled' : '' ?>
        >
            <?= htmlspecialchars($answer) ?>
        </button>

    <?php endforeach; ?>

</form>

<?php if ($selected_answer !== null): ?>

    <div class='<?= $isCorrect ? 'feedback correct' : 'feedback incorrect' ?>'>

        <h3><?= $isCorrect ? 'Correct!' : 'Incorrect!' ?></h3>

        <p>Total points: <?= $totalPoints ?></p>

    </div>

<?php endif; ?>

    <form method='POST'>
     <button name='action' value='start'>Start Quiz</button>
 </form>
</div>

</body>
<?php include 'includes/footer.php'; ?>