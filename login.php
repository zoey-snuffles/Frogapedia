<?php
    session_start();
    require_once 'includes/db.php';

    $error = '';
    $username = '';

    if ($_SERVER['REQUEST_METHOD'] == 'POST') {

        $username = $_POST['username'];
        $password = $_POST['password'];

        if (empty($username) || empty($password)) {

            $error = 'Please fill in all fields.';

        } else {

            $sql = "SELECT * FROM Users
                    WHERE username = :username";

            $stmt = $pdo->prepare($sql);

            $stmt->execute([
                    'username' => $username,
                ]);

            $user = $stmt->fetch(PDO::FETCH_ASSOC);

            if ($user && $password = $user['password']) {

                session_regenerate_id(true);

                $_SESSION['username'] = $user['username'];
                $_SESSION['userID'] = $user['userID'];

                header('Location: home.php');
                exit();

            } else {

                $error = 'Incorrect username or password.';

            }
        }
    }
?>

<!DOCTYPE html>
<html lang='en'>
<head>
    <meta charset='UTF-8'>
    <title>Login</title>
    <link rel='stylesheet' href='includes/css/login.css'>
</head>
<body>

    <!--main for accessiblility-->
    <main class='login-container'>
        <div class='login-card'>
            <div class='frog-panel'>
                <h2>Hop back in!</h2>
                <p>A little leap into the wonderful world of frogs.</p>
                <img src='images/Lemur_Leaf_Frog.png' alt='Lemur Leaf Frog'>
                <span>Discover. Learn. Care.</span>
            </div>

            <div class='login-panel'>
                <h1>Welcome back!</h1>
                <p class='subtitle'> Log in to continue your frog adventure. </p>

                <?php if (!empty($error)) { ?>
                    <div class='error-message' role='alert'>
                        <?php echo htmlspecialchars($error); ?>
                    </div>
                <?php } ?>

                <form method='POST' action='login.php'>
                    <label for='username'>Username</label>
                    <input type='text' id='username' name='username' placeholder='Enter your username'
                           autocomplete='username' value='<?php echo htmlspecialchars($username); ?>'required>

                    <label for='password'>Password</label>
                    <input type='password' id='password' name='password' placeholder='Enter your password'
                           autocomplete='current-password' required>

                    <button type='submit' class='login-button'> Log in </button>

                </form>
                <p class='register-text'> Don't have an account? <a href='register.php'>Sign up</a> </p>
            </div>
        </div>
    </main>
</body>

