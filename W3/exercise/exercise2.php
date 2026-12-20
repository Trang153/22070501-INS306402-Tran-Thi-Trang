<?php
$num1 = "";
$num2 = "";
$operation = "add";

$result = null;
$error = "";

function escape($value) {
    return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8');
}

// Process calculator form
if ($_SERVER["REQUEST_METHOD"] === "POST") {

    $num1 = trim($_POST["num1"] ?? "");
    $num2 = trim($_POST["num2"] ?? "");
    $operation = $_POST["operation"] ?? "add";

    // Validate input numbers
    if ($num1 === "" || $num2 === "") {
        $error = "Please enter both numbers.";
    } elseif (!is_numeric($num1) || !is_numeric($num2)) {
        $error = "Please enter valid numbers.";
    } else {

        $a = (float)$num1;
        $b = (float)$num2;

        // Perform the selected operation
        switch ($operation) {

            case "add":
                $result = $a + $b;
                break;

            case "subtract":
                $result = $a - $b;
                break;

            case "multiply":
                $result = $a * $b;
                break;

            case "divide":
                if ($b == 0) {
                    $error = "Cannot divide by zero.";
                } else {
                    $result = $a / $b;
                }
                break;

            default:
                $error = "Invalid operation.";
        }
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Simple Calculator</title>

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
            max-width: 420px;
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

        input, select {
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

        .result {
            margin-top: 20px;
            padding: 15px;
            background: #dcfce7;
            color: #166534;
            text-align: center;
            border-radius: 6px;
            font-size: 20px;
        }

        .error {
            margin-top: 20px;
            padding: 15px;
            background: #fee2e2;
            color: #b91c1c;
            border-radius: 6px;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Simple Calculator</h2>

    <form method="POST" novalidate>

        <label for="num1">First Number</label>
        <input type="number" step="any"
               id="num1" name="num1"
               value="<?= escape($num1) ?>" required>

        <label for="num2">Second Number</label>
        <input type="number" step="any"
               id="num2" name="num2"
               value="<?= escape($num2) ?>" required>

        <label for="operation">Operation</label>

        <select id="operation" name="operation">

            <option value="add"
                <?= $operation === "add" ? "selected" : "" ?>>
                Addition (+)
            </option>

            <option value="subtract"
                <?= $operation === "subtract" ? "selected" : "" ?>>
                Subtraction (-)
            </option>

            <option value="multiply"
                <?= $operation === "multiply" ? "selected" : "" ?>>
                Multiplication (×)
            </option>

            <option value="divide"
                <?= $operation === "divide" ? "selected" : "" ?>>
                Division (÷)
            </option>

        </select>

        <button type="submit">Calculate</button>

    </form>

    <?php if ($error !== ""): ?>
        <div class="error">
            <?= escape($error) ?>
        </div>
    <?php endif; ?>

    <?php if ($result !== null && $error === ""): ?>
        <div class="result">
            Result: <?= escape($result) ?>
        </div>
    <?php endif; ?>

</div>

</body>
</html>
