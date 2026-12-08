<?php
$conn = new mysqli("localhost", "root", "", "glamora_db");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$name = $_POST['name'];
$phone = $_POST['phone'];
$email = $_POST['email']; 
$course = $_POST['course'];

$sql = "INSERT INTO enrollments (name, phone, email, course)
        VALUES ('$name', '$phone', '$email', '$course')"; 

if ($conn->query($sql) === TRUE) {
    echo "Success";
} else {
    echo "Error";
}

$conn->close();
?>