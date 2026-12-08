<?php
session_start(); // ✅ ADD THIS
include "db.php";

$name = $_POST['name'];
$email = $_POST['email'];
$phone = $_POST['phone'];
$password = $_POST['password'];

$check = "SELECT * FROM users WHERE email='$email' OR phone='$phone'";
$result = $conn->query($check);

if($result->num_rows > 0){
    echo "exists";
} else {

    $sql = "INSERT INTO users (name, email, phone, password) 
    VALUES ('$name', '$email', '$phone', '$password')";

    if($conn->query($sql)){

        // ✅ GET NEW USER ID
        $newUserId = $conn->insert_id;

        // ✅ CREATE SESSION (MOST IMPORTANT)
        $_SESSION['user_id'] = $newUserId;

        echo "success";

    } else {
        echo "error";
    }
}
?>