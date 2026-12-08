<?php
session_start();
include "db.php";

header('Content-Type: application/json');

// CHECK LOGIN
if(!isset($_SESSION['user_id'])){
    echo json_encode(["error"=>"not_logged_in"]);
    exit();
}

$user_id = $_SESSION['user_id'];
$email = $_SESSION['email']; // ✅ IMPORTANT

// ================= USER INFO =================
$userQuery = $conn->query("SELECT name, email, phone FROM users WHERE id=$user_id");
$user = $userQuery->fetch_assoc();

// ================= BOOKINGS =================
$bookings = [];
$res1 = $conn->query("SELECT subservice, date FROM appointments WHERE email='$email'");

while($row = $res1->fetch_assoc()){
    $bookings[] = $row;
}

// FORMAT BOOKINGS
$bookingText = "";
foreach($bookings as $b){
    $bookingText .= $b['subservice'] . " on " . $b['date'] . "<br>";
}

if($bookingText == "") {
    $bookingText = "No bookings yet";
}

// ================= ENROLLMENTS =================
$enrollments = [];
$res2 = $conn->query("SELECT course FROM enrollments WHERE email='$email'");

while($row = $res2->fetch_assoc()){
    $enrollments[] = $row;
}

// FORMAT ENROLLMENTS
$enrollText = "";
foreach($enrollments as $e){
    $enrollText .= $e['course'] . "<br>";
}

if($enrollText == "") {
    $enrollText = "No enrollments yet";
}

// ================= FINAL OUTPUT =================
echo json_encode([
    "name" => $user['name'],
    "email" => $user['email'],
    "phone" => $user['phone'],
    "bookings" => $bookingText,
    "enrollments" => $enrollText,
    "totalBookings" => count($bookings),
    "totalEnroll" => count($enrollments)
]);

$conn->close();
?>