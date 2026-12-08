<?php
session_start();
include "db.php";

if(!isset($_SESSION['user_id'])){
    echo json_encode(["error"=>"not_logged_in"]);
    exit();
}

$user_id = $_SESSION['user_id'];

// USER
$user = $conn->query("SELECT name, email, phone FROM users WHERE id=$user_id")->fetch_assoc();

// BOOKINGS
$bookings = [];
$res1 = $conn->query("SELECT service, date FROM appointments WHERE user_id=$user_id");
while($row = $res1->fetch_assoc()){
    $bookings[] = $row;
}

// ENROLLMENTS
$enrollments = [];
$res2 = $conn->query("SELECT course FROM enrollments WHERE user_id=$user_id");
while($row = $res2->fetch_assoc()){
    $enrollments[] = $row;
}

echo json_encode([
    "user"=>$user,
    "bookings"=>$bookings,
    "enrollments"=>$enrollments
]);
?>