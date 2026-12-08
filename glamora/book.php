<?php
$conn = new mysqli("localhost", "root", "", "glamora_db");

if ($conn->connect_error) {
    die("Database connection failed");
}

$name = $_POST['name'];
$email = $_POST['email'];
$phone = $_POST['phone'];
$service = $_POST['service'];
$subservice = $_POST['subservice'];
$date = $_POST['date'];
$time = $_POST['time'];

if(empty($date) || empty($time)){
    echo "error";
    exit();
}

$parts = explode(" - ₹", $subservice);
$sub_name = $parts[0];
$price = isset($parts[1]) ? (int)$parts[1] : 0;

$stmt = $conn->prepare("INSERT INTO appointments 
(name, email, phone, service, subservice, price, date, time) 
VALUES (?, ?, ?, ?, ?, ?, ?, ?)");

$stmt->bind_param("sssssiss", 
    $name, 
    $email, 
    $phone, 
    $service, 
    $sub_name, 
    $price, 
    $date, 
    $time
);

if ($stmt->execute()) {
    echo "success";
} else {
    echo "error";
}

$stmt->close();
$conn->close();
?>