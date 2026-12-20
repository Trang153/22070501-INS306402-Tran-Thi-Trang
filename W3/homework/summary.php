
<?php
// Homework 03 - Summary Page
// Course: INS3064

session_start();

// Handle Start Over
if (
    $_SERVER['REQUEST_METHOD'] === 'POST'
    && isset($_POST['start_over'])
) {
    session_unset();
    session_destroy();

    header('Location: register.php');
    exit;
}

// Check full session data
if (
    !isset($_SESSION['registration'])
    || !isset($_SESSION['survey'])
) {
    header('Location: register.php');
    exit;
}

// Get session data
$registration = $_SESSION['registration'];
$survey = $_SESSION['survey'];

// Escape output to prevent XSS
function e($value)
{
    return htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Registration Summary</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f3f0fa;
            color: #30283e;
            margin: 0;
            padding: 40px 20px;
        }

        .container {
            max-width: 650px;
            margin: auto;
            background: white;
            padding: 35px;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(0, 0, 0, 0.08);
        }

        .steps {
            display: flex;
            justify-content: space-between;
            gap: 8px;
            margin-bottom: 25px;
        }

        .step {
            flex: 1;
            text-align: center;
            background: #eeeaf4;
            color: #666;
            padding: 10px 5px;
            border-radius: 8px;
            font-size: 13px;
        }

        .active {
            background: #7045a0;
            color: white;
            font-weight: bold;
        }

        h1 {
            color: #7045a0;
            text-align: center;
            margin-bottom: 8px;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 25px;
        }

        .success-message {
            background: #e6f5eb;
            color: #236b3b;
            padding: 16px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 25px;
        }

        .section {
            background: #f8f6fc;
            border: 1px solid #e6dff0;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
        }

        h2 {
            color: #7045a0;
            font-size: 20px;
            margin-top: 0;
        }

        .info-row {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            padding: 12px 0;
            border-bottom: 1px solid #e0d9e9;
        }

        .info-row:last-child {
            border-bottom: none;
        }

        .info-label {
            font-weight: bold;
        }

        .info-value {
            text-align: right;
            overflow-wrap: anywhere;
        }

        .interest-list {
            padding-left: 22px;
        }

        .interest-list li {
            margin-bottom: 7px;
        }

        button {
            width: 100%;
            background: #7045a0;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 9px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #59347f;
        }

        footer {
            text-align: center;
            margin-top: 20px;
            color: #777;
            font-size: 13px;
        }
    </style>
</head>

<body>

<div class="container">

    <div class="steps">
        <div class="step">1. Register</div>
        <div class="step">2. Survey</div>
        <div class="step active">3. Summary</div>
    </div>

    <h1>
        Thank you, <?= e($registration['name']) ?>!
    </h1>

    <p class="subtitle">
        Your registration and survey are complete.
    </p>

    <div class="success-message">
        Registration completed successfully!
    </div>

    <!-- Registration Information -->
    <section class="section">

        <h2>Registration Information</h2>

        <div class="info-row">
            <span class="info-label">Full Name</span>

            <span class="info-value">
                <?= e($registration['name']) ?>
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">Email</span>

            <span class="info-value">
                <?= e($registration['email']) ?>
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">Password</span>

            <span class="info-value">
                Secured
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">Age</span>

            <span class="info-value">
                <?= e($registration['age']) ?>
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">Gender</span>

            <span class="info-value">
                <?= e($registration['gender']) ?>
            </span>
        </div>

    </section>

    <!-- Survey Information -->
    <section class="section">

        <h2>Survey Information</h2>

        <div class="info-row">
            <span class="info-label">
                Favorite Language
            </span>

            <span class="info-value">
                <?= e($survey['language']) ?>
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">
                Experience Level
            </span>

            <span class="info-value">
                <?= e($survey['experience']) ?>
            </span>
        </div>

        <div class="info-row">
            <span class="info-label">Interests</span>
        </div>

        <ul class="interest-list">

            <?php foreach ($survey['interests'] as $interest): ?>

                <li><?= e($interest) ?></li>

            <?php endforeach; ?>

        </ul>

    </section>

    <!-- Start Over -->
    <form method="POST" action="summary.php">

        <button type="submit" name="start_over" value="1">
            Start Over
        </button>

    </form>

    <footer>
        INS3064 | Homework 03
    </footer>

</div>

</body>
</html>
