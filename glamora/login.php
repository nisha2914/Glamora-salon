<?php
session_start(); 
include "db.php";

$emailOrPhone = $_POST['emailOrPhone'];
$password = $_POST['password'];

$sql = "SELECT * FROM users WHERE email='$emailOrPhone' OR phone='$emailOrPhone'";
$result = $conn->query($sql);

if ($result->num_rows > 0) {
    $user = $result->fetch_assoc();

    // ✅ SIMPLE PASSWORD CHECK
    if ($user['password'] == $password) {

        $_SESSION['user_id'] = $user['id'];
        $_SESSION['name'] = $user['name'];
        $_SESSION['email'] = $user['email'];
        $_SESSION['phone'] = $user['phone']; 

        echo "success";

    } else {
        echo "wrong_password";
    }
} else {
    echo "user_not_found";
}
?>