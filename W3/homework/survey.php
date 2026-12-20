
<?php
// Homework 03 - Survey Form
// Course: INS3064

session_start();

// Check registration session
if (!isset($_SESSION['registration'])) {
    header('Location: register.php');
    exit;
}

// Escape output to prevent XSS
function e($value)
{
    return htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
}

// Define survey options
$languages = [
    'PHP',
    'JavaScript',
    'Python',
    'Java',
    'C++',
    'Other'
];

$levels = [
    'Beginner',
    'Intermediate',
    'Advanced'
];

$interestOptions = [
    'Web Development',
    'Mobile Apps',
    'Data Science',
    'Cybersecurity',
    'AI/ML'
];

// Initialize variables
$errors = [];
$language = '';
$experience = '';
$interests = [];

// Process survey submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {

    // Get form data
    $language = $_POST['language'] ?? '';
    $experience = $_POST['experience'] ?? '';
    $interests = $_POST['interests'] ?? [];

    // Validate programming language
    if (!in_array($language, $languages, true)) {
        $errors['language'] = 'Please select a programming language.';
    }

    // Validate experience level
    if (!in_array($experience, $levels, true)) {
        $errors['experience'] = 'Please select your experience level.';
    }

    // Validate interests
    if (!is_array($interests) || empty($interests)) {
        $errors['interests'] = 'Please select at least one interest.';
    } else {
        foreach ($interests as $interest) {
            if (!in_array($interest, $interestOptions, true)) {
                $errors['interests'] = 'Invalid interest selected.';
                break;
            }
        }
    }

    // Ensure interests is an array
    if (!is_array($interests)) {
        $interests = [];
    }

    // Save survey data if validation passes
    if (empty($errors)) {

        // Merge survey data into the existing session
        $_SESSION['survey'] = [
            'language' => $language,
            'experience' => $experience,
            'interests' => $interests
        ];

        header('Location: summary.php');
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

    <title>Programming Survey</title>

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
            margin-bottom: 24px;
        }

        .field-title {
            display: block;
            font-weight: bold;
            margin-bottom: 10px;
        }

        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            background: white;
        }

        .option {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 10px;
            margin-bottom: 7px;
            background: #f8f6fc;
            border: 1px solid #e6dff0;
            border-radius: 8px;
            cursor: pointer;
        }

        input[type="radio"],
        input[type="checkbox"] {
            accent-color: #7045a0;
        }

        .error {
            color: #c62828;
            font-size: 13px;
            margin-top: 5px;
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
        <div class="step active">2. Survey</div>
        <div class="step">3. Summary</div>
    </div>

    <h1>Programming Survey</h1>

    <p class="subtitle">
        Tell us about your programming preferences.
    </p>

    <form method="POST" action="survey.php" novalidate>

        <!-- Favorite Programming Language -->
        <div class="form-group">

            <label class="field-title" for="language">
                Favorite Programming Language *
            </label>

            <select id="language" name="language" required>

                <option value="">-- Select a language --</option>

                <?php foreach ($languages as $item): ?>

                    <option value="<?= e($item) ?>"
                        <?= $language === $item ? 'selected' : '' ?>>

                        <?= e($item) ?>

                    </option>

                <?php endforeach; ?>

            </select>

            <?php if (isset($errors['language'])): ?>
                <div class="error">
                    <?= e($errors['language']) ?>
                </div>
            <?php endif; ?>

        </div>

        <!-- Experience Level -->
        <div class="form-group">

            <span class="field-title">
                Experience Level *
            </span>

            <?php foreach ($levels as $level): ?>

                <label class="option">

                    <input type="radio"
                           name="experience"
                           value="<?= e($level) ?>"
                           <?= $experience === $level ? 'checked' : '' ?>
                           required>

                    <?= e($level) ?>

                </label>

            <?php endforeach; ?>

            <?php if (isset($errors['experience'])): ?>
                <div class="error">
                    <?= e($errors['experience']) ?>
                </div>
            <?php endif; ?>

        </div>

        <!-- Interests -->
        <div class="form-group">

            <span class="field-title">
                Interests * (Select at least one)
            </span>

            <?php foreach ($interestOptions as $interest): ?>

                <label class="option">

                    <input type="checkbox"
                           name="interests[]"
                           value="<?= e($interest) ?>"
                           <?= in_array($interest, $interests, true)
                               ? 'checked' : '' ?>>

                    <?= e($interest) ?>

                </label>

            <?php endforeach; ?>

            <?php if (isset($errors['interests'])): ?>
                <div class="error">
                    <?= e($errors['interests']) ?>
                </div>
            <?php endif; ?>

        </div>

        <button type="submit">Submit Survey</button>

    </form>

    <footer>
        INS3064 | Homework 03
    </footer>

</div>

</body>
</html>

