<?php
session_start();

// Initialize failed login attempts
if (!isset($_SESSION["failed_attempts"])) {
    $_SESSION["failed_attempts"] = 0;
}

$username = "";
$message = "";
$status = "";

// Hardcoded credentials for this exercise only
$correctUsername = "admin";
$correctPassword = "123456";

// Process login form
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $username = trim($_POST["username"] ?? "");
    $password = $_POST["password"] ?? "";

    // Validate required fields
    if ($username === "" || $password === "") {

        $message = "Please enter username and password.";
        $status = "error";

    } elseif (
        $username === $correctUsername &&
        $password === $correctPassword
    ) {

        // Successful login
        $message = "Login successful! Welcome, admin.";
        $status = "success";

        // Reset failed attempts after successful login
        $_SESSION["failed_attempts"] = 0;

    } else {

        // Failed login
        $_SESSION["failed_attempts"]++;

        $message = "Invalid username or password.";
        $status = "error";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login Form</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f0f4f8;
            padding: 60px 15px;
        }

        .container {
            max-width: 400px;
            margin: auto;
            padding: 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px #00000015;
        }

        h2 {
            text-align: center;
            color: #23476a;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        button {
            width: 100%;
            margin-top: 20px;
            padding: 12px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        .success {
            margin-top: 20px;
            padding: 12px;
            background: #dcfce7;
            color: #166534;
            border-radius: 6px;
        }

        .error {
            margin-top: 20px;
            padding: 12px;
            background: #fee2e2;
            color: #b91c1c;
            border-radius: 6px;
        }

        .attempts {
            margin-top: 20px;
            text-align: center;
            color: #64748b;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Login Form</h2>

    <form method="POST" novalidate>

        <label for="username">Username</label>

        <input type="text" id="username" name="username"
               value="<?= htmlspecialchars(
                   $username, ENT_QUOTES, 'UTF-8'
               ) ?>"
               placeholder="Enter username" required>

        <label for="password">Password</label>

        <input type="password" id="password" name="password"
               placeholder="Enter password" required>

        <button type="submit">Login</button>

    </form>

    <?php if ($message !== ""): ?>

        <div class="<?= $status ?>">
            <?= htmlspecialchars($message, ENT_QUOTES, 'UTF-8') ?>
        </div>

    <?php endif; ?>

    <div class="attempts">

        Failed login attempts:
        <?= (int)$_SESSION["failed_attempts"] ?>

    </div>

</div>

</body>
</html>
