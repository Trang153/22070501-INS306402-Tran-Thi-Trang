<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Multiplication Table</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7fb;
            text-align: center;
            padding: 30px;
        }

        h2 {
            color: #23476a;
        }

        table {
            border-collapse: collapse;
            margin: 20px auto;
            background-color: white;
            width: 90%;
        }

        th, td {
            border: 1px solid #d1d5db;
            padding: 12px;
            text-align: center;
        }

        th {
            background-color: #2563eb;
            color: white;
        }

        tr:nth-child(even) {
            background-color: #eff6ff;
        }

        tr:hover {
            background-color: #dbeafe;
        }
    </style>
</head>

<body>

    <h2>Multiplication Table (2 - 9)</h2>

    <table>
        <tr>
            <?php
            // Display table headers
            for ($i = 2; $i <= 9; $i++) {
                echo "<th>Table $i</th>";
            }
            ?>
        </tr>

        <?php
        // Outer loop: multiplier from 1 to 10
        for ($j = 1; $j <= 10; $j++) {
            echo "<tr>";

            // Inner loop: multiplication tables 2 to 9
            for ($i = 2; $i <= 9; $i++) {
                $result = $i * $j;

                echo "<td>$i × $j = $result</td>";
            }

            echo "</tr>";
        }
        ?>

    </table>

</body>
</html>
