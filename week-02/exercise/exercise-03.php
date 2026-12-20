<?php
// Exercise 3: Find Prime Numbers

// Function to check whether a number is prime
function isPrime($n) {

    // Numbers less than 2 are not prime
    if ($n < 2) {
        return false;
    }

    // Check divisors up to the square root of n
    for ($i = 2; $i * $i <= $n; $i++) {
        if ($n % $i == 0) {
            return false;
        }
    }

    return true;
}

// Display prime numbers from 1 to 100
echo "<h2>Prime Numbers from 1 to 100</h2>";

$primeNumbers = [];

for ($n = 1; $n <= 100; $n++) {
    if (isPrime($n)) {
        $primeNumbers[] = $n;
    }
}

// Display all prime numbers
echo implode(", ", $primeNumbers);

// Display total number of primes
echo "<br><br>";
echo "Total prime numbers: " . count($primeNumbers);
?>
