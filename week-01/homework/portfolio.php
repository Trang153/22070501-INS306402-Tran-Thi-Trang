<?php
// ========================================
// Personal Information
// ========================================

$fullName = "Tran Thi Trang";
$studentId = "22070501";
$major = "Management Information Systems";
$university = "International School, VNU Hanoi";

$bio = "I am Management Information Systems student 
at the International School, VNU Hanoi. I am interested in 
web development, database management, and business analysis. 
I enjoy learning new technologies and developing practical skills.";

// ========================================
// Education History
// ========================================

$education = [
    [
        "school" => "International School, VNU Hanoi",
        "degree" => "Bachelor of Management Information Systems",
        "period" => "2022 - Present"
    ],
    [
        "school" => " High School",
        "degree" => "High School",
        "period" => "2019 - 2022"
    ]
];

// ========================================
// Technical Skills
// ========================================

$skills = [
    [
        "name" => "HTML & CSS",
        "level" => "Intermediate"
    ],
    [
        "name" => "PHP",
        "level" => "Beginner"
    ],
    [
        "name" => "MySQL",
        "level" => "Intermediate"
    ],
    [
        "name" => "Figma",
        "level" => "Intermediate"
    ],
    [
        "name" => "Git & GitHub",
        "level" => "Beginner"
    ]
];

// ========================================
// Hobbies and Interests
// ========================================

$hobbies = [
    "Reading books",
    "Listening to music",
    "Handmade crafts",
    "Learning new technologies"
];

// ========================================
// String Concatenation
// ========================================

$pageTitle = $fullName . " | Personal Portfolio";

// ========================================
// Dynamic Timestamp
// ========================================

date_default_timezone_set("Asia/Ho_Chi_Minh");
$lastUpdated = date("d M Y, H:i");
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title><?= $pageTitle ?></title>

    <style>
        /* General page styling */

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, Helvetica, sans-serif;
            background-color: #f6f3fb;
            color: #333333;
            line-height: 1.7;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 0 20px;
        }

        /* Profile header */

        .profile-header {
            background: linear-gradient(
                135deg,
                #7952b3,
                #b69ae0
            );
            color: white;
            padding: 40px 30px;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 6px 20px rgba(0, 0, 0, 0.1);
        }

        .avatar {
            width: 110px;
            height: 110px;
            margin: 0 auto 15px;
            border: 4px solid white;
            border-radius: 50%;
            background-color: #eee5fa;
            color: #7952b3;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 45px;
        }

        .profile-header h1 {
            margin: 10px 0;
            font-size: 36px;
        }

        .profile-header p {
            margin: 5px 0;
        }

        .student-id {
            display: inline-block;
            margin-top: 12px;
            padding: 6px 18px;
            background-color: rgba(255, 255, 255, 0.2);
            border-radius: 20px;
        }

        /* Card sections */

        .card {
            background-color: white;
            margin-top: 22px;
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.06);
        }

        .card h2 {
            color: #7045a0;
            margin-top: 0;
            padding-bottom: 10px;
            border-bottom: 2px solid #e8dcf7;
            font-size: 24px;
        }

        /* Education section */

        .education-item {
            background-color: #f8f4ff;
            border-left: 4px solid #9873cb;
            padding: 15px 20px;
            margin-top: 15px;
            border-radius: 8px;
        }

        .education-item h3 {
            color: #58387e;
            margin: 0 0 5px;
        }

        .education-item p {
            margin: 4px 0;
        }

        .period {
            color: #666666;
            font-size: 14px;
        }

        /* Technical skills section */

        .skills-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 12px;
        }

        .skill-item {
            background-color: #f8f4ff;
            border: 1px solid #e8dcf7;
            padding: 14px;
            border-radius: 10px;
        }

        .skill-name {
            display: block;
            font-weight: bold;
            color: #58387e;
        }

        .skill-level {
            display: inline-block;
            margin-top: 5px;
            padding: 3px 10px;
            background-color: #e7d9fa;
            color: #58387e;
            border-radius: 15px;
            font-size: 13px;
        }

        /* Hobbies section */

        .hobbies-list {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .hobby {
            background-color: #eee5fa;
            color: #58387e;
            padding: 8px 16px;
            border-radius: 20px;
        }

        /* Footer */

        footer {
            text-align: center;
            color: #666666;
            font-size: 14px;
            margin: 25px 0;
        }

        /* Responsive layout */

        @media (max-width: 600px) {
            .skills-grid {
                grid-template-columns: 1fr;
            }

            .profile-header h1 {
                font-size: 28px;
            }

            .card {
                padding: 18px;
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <!-- Profile Header -->

        <header class="profile-header">

            <div class="avatar" aria-label="Profile photo placeholder">
                &#128100;
            </div>

            <h1><?= $fullName ?></h1>

            <p><?= $major ?></p>

            <p><?= $university ?></p>

            <div class="student-id">
                Student ID: <?= $studentId ?>
            </div>

        </header>

        <main>

            <!-- About Me Section -->

            <section class="card">

                <h2>About Me</h2>

                <p><?= $bio ?></p>

            </section>

            <!-- Education History Section -->

            <section class="card">

                <h2>Education History</h2>

                <?php foreach ($education as $item): ?>

                    <article class="education-item">

                        <h3><?= $item["school"] ?></h3>

                        <p><?= $item["degree"] ?></p>

                        <p class="period">
                            <?= $item["period"] ?>
                        </p>

                    </article>

                <?php endforeach; ?>

            </section>

            <!-- Technical Skills Section -->

            <section class="card">

                <h2>Technical Skills</h2>

                <div class="skills-grid">

                    <?php foreach ($skills as $skill): ?>

                        <div class="skill-item">

                            <span class="skill-name">
                                <?= $skill["name"] ?>
                            </span>

                            <span class="skill-level">
                                <?= $skill["level"] ?>
                            </span>

                        </div>

                    <?php endforeach; ?>

                </div>

            </section>

            <!-- Hobbies and Interests Section -->

            <section class="card">

                <h2>Hobbies & Interests</h2>

                <div class="hobbies-list">

                    <?php foreach ($hobbies as $hobby): ?>

                        <span class="hobby">
                            <?= $hobby ?>
                        </span>

                    <?php endforeach; ?>

                </div>

            </section>

        </main>

        <!-- Footer Section -->

        <footer>

            <p>
                &copy; <?= date("Y") ?> <?= $fullName ?>
                | Personal Portfolio
            </p>

            <p>
                Last updated: <?= $lastUpdated ?>
            </p>

        </footer>

    </div>

</body>

</html>
