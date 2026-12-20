<?php
$name = "";
$email = "";
$phone = "";
$message = "";

$errors = [];
$success = "";

// Escape user-provided values
function escape($value) {
    return htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
}

// Process the submitted form
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $name = trim($_POST["name"] ?? "");
    $email = trim($_POST["email"] ?? "");
    $phone = trim($_POST["phone"] ?? "");
    $message = trim($_POST["message"] ?? "");

    // Validate full name
    if ($name === "") {
        $errors[] = "Full name is required.";
    }

    // Validate email
    if ($email === "") {
        $errors[] = "Email is required.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email address.";
    }

    // Validate phone number
    if ($phone === "") {
        $errors[] = "Phone number is required.";
    } elseif (!preg_match('/^\+?[0-9]{10,15}$/D', $phone)) {
        $errors[] = "Phone number must contain 10 to 15 digits.";
    }

    // Validate message
    if ($message === "") {
        $errors[] = "Message is required.";
    }

    // Display success if there are no errors
    if (empty($errors)) {
        $success = "Your contact form was submitted successfully!";

        $name = "";
        $email = "";
        $phone = "";
        $message = "";
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Form</title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f0f4f8;
            padding: 40px 15px;
        }

        .container {
            max-width: 480px;
            margin: auto;
            background: white;
            padding: 30px;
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

        input, textarea {
            width: 100%;
            padding: 12px;
            margin-top: 6px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        textarea {
            min-height: 100px;
            resize: vertical;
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

        .error {
            background: #fee2e2;
            color: #b91c1c;
            padding: 12px;
            border-radius: 6px;
            margin-bottom: 15px;
        }

        .success {
            background: #dcfce7;
            color: #166534;
            padding: 12px;
            border-radius: 6px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Contact Form</h2>

    <?php if (!empty($errors)): ?>
        <div class="error">
            <?php foreach ($errors as $error): ?>
                <p><?= escape($error) ?></p>
            <?php endforeach; ?>
        </div>
    <?php endif; ?>

    <?php if ($success !== ""): ?>
        <div class="success">
            <?= escape($success) ?>
        </div>
    <?php endif; ?>

    <form method="POST" novalidate>

        <label for="name">Full Name</label>
        <input type="text" id="name" name="name"
               value="<?= escape($name) ?>"
               placeholder="Enter your full name" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email"
               value="<?= escape($email) ?>"
               placeholder="Enter your email" required>

        <label for="phone">Phone Number</label>
        <input type="tel" id="phone" name="phone"
               value="<?= escape($phone) ?>"
               placeholder="Enter your phone number" required>

        <label for="message">Message</label>
        <textarea id="message" name="message"
                  placeholder="Enter your message"
                  required><?= escape($message) ?></textarea>

        <button type="submit">Send Message</button>

    </form>

</div>

</body>
</html>
