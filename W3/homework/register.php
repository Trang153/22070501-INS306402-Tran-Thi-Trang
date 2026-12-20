
<?php
// Homework 03 - Registration Form
// Course: INS3064

session_start();

// Initialize variables
$errors = [];
$name = '';
$email = '';
$age = '';
$gender = '';

// Escape output to prevent XSS
function e($value)
{
    return htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
}

// Process form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // Get form data
    $name = trim($_POST['name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $confirmPassword = $_POST['confirm_password'] ?? '';
    $age = trim($_POST['age'] ?? '');
    $gender = $_POST['gender'] ?? '';

    // Validate full name
    if ($name === '') {
        $errors['name'] = 'Full name is required.';
    }

    // Validate email
    if ($email === '') {
        $errors['email'] = 'Email is required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors['email'] = 'Please enter a valid email address.';
    }

    // Validate password
    if (strlen($password) < 6) {
        $errors['password'] = 'Password must have at least 6 characters.';
    }

    // Validate confirm password
    if ($confirmPassword === '') {
        $errors['confirm_password'] = 'Please confirm your password.';
    } elseif ($password !== $confirmPassword) {
        $errors['confirm_password'] = 'Passwords do not match.';
    }

    // Validate age
    if (
        filter_var($age, FILTER_VALIDATE_INT) === false
        || (int)$age < 10
        || (int)$age > 100
    ) {
        $errors['age'] = 'Age must be an integer between 10 and 100.';
    }

    // Validate gender
    $allowedGenders = ['Male', 'Female', 'Other'];

    if (!in_array($gender, $allowedGenders, true)) {
        $errors['gender'] = 'Please select your gender.';
    }

    // Save data and redirect if validation passes
    if (empty($errors)) {

        // Clear previous registration and survey data
        $_SESSION = [];

        $_SESSION['registration'] = [
            'name' => $name,
            'email' => $email,
            'password_hash' => password_hash(
                $password,
                PASSWORD_DEFAULT
            ),
            'age' => (int)$age,
            'gender' => $gender
        ];

        header('Location: survey.php');
        exit;
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Registration Form</title>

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

        .form-group {
            margin-bottom: 18px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 7px;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"],
        input[type="number"] {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
        }

        input:focus {
            outline: 2px solid #b49bd8;
            border-color: #7045a0;
        }

        .radio-group {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }

        .radio-group label {
            font-weight: normal;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .error {
            color: #c62828;
            font-size: 13px;
            margin-top: 5px;
        }

        .invalid {
            border-color: #c62828 !important;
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
        <div class="step active">1. Register</div>
        <div class="step">2. Survey</div>
        <div class="step">3. Summary</div>
    </div>

    <h1>Registration Form</h1>

    <p class="subtitle">
        Enter your information to get started.
    </p>

    <form method="POST" action="register.php" novalidate>

        <!-- Full Name -->
        <div class="form-group">
            <label for="name">Full Name *</label>

            <input type="text"
                   id="name"
                   name="name"
                   value="<?= e($name) ?>"
                   class="<?= isset($errors['name']) ? 'invalid' : '' ?>"
                   required>

            <?php if (isset($errors['name'])): ?>
                <div class="error">
                    <?= e($errors['name']) ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Email -->
        <div class="form-group">
            <label for="email">Email *</label>

            <input type="email"
                   id="email"
                   name="email"
                   value="<?= e($email) ?>"
                   class="<?= isset($errors['email']) ? 'invalid' : '' ?>"
                   required>

            <?php if (isset($errors['email'])): ?>
                <div class="error">
                    <?= e($errors['email']) ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Password -->
        <div class="form-group">
            <label for="password">Password *</label>

            <input type="password"
                   id="password"
                   name="password"
                   minlength="6"
                   required>

            <?php if (isset($errors['password'])): ?>
                <div class="error">
                    <?= e($errors['password']) ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Confirm Password -->
        <div class="form-group">
            <label for="confirm_password">
                Confirm Password *
            </label>

            <input type="password"
                   id="confirm_password"
                   name="confirm_password"
                   minlength="6"
                   required>

            <?php if (isset($errors['confirm_password'])): ?>
                <div class="error">
                    <?= e($errors['confirm_password']) ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Age -->
        <div class="form-group">
            <label for="age">Age *</label>

            <input type="number"
                   id="age"
                   name="age"
                   min="10"
                   max="100"
                   value="<?= e($age) ?>"
                   required>

            <?php if (isset($errors['age'])): ?>
                <div class="error">
                    <?= e($errors['age']) ?>
                </div>
            <?php endif; ?>
        </div>

        <!-- Gender -->
        <div class="form-group">
            <label>Gender *</label>

            <div class="radio-group">

                <?php foreach (['Male', 'Female', 'Other'] as $option): ?>

                    <label>
                        <input type="radio"
                               name="gender"
                               value="<?= e($option) ?>"
                               <?= $gender === $option ? 'checked' : '' ?>
                               required>

                        <?= e($option) ?>
                    </label>

                <?php endforeach; ?>

            </div>

            <?php if (isset($errors['gender'])): ?>
                <div class="error">
                    <?= e($errors['gender']) ?>
                </div>
            <?php endif; ?>
        </div>

        <button type="submit">Continue to Survey</button>

    </form>

    <footer>
        INS3064 | Homework 03
    </footer>

</div>

</body>
</html>

