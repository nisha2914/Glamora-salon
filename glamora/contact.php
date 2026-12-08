<?php
$conn = new mysqli("localhost", "root", "", "glamora_db");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$name = $_POST['name'];
$email = $_POST['email'];
$message = $_POST['message'];

// Secure insert
$stmt = $conn->prepare("INSERT INTO contact_messages (name, email, message) VALUES (?, ?, ?)");
$stmt->bind_param("sss", $name, $email, $message);

if ($stmt->execute()) {
    echo "<script>
        alert('Message Sent Successfully 💖');
        window.location.href='contact.html';
    </script>";
} else {
    echo "Error: " . $conn->error;
}

$stmt->close();
$conn->close();
?>