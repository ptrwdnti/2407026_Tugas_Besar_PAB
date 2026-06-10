<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type");

require_once 'db.php';

$id = (int)$_GET['id'];

$query = "DELETE FROM notes WHERE id=$id";

if ($conn->query($query) === TRUE) {
    echo json_encode([
        "success" => true,
        "message" => "Note deleted successfully"
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Error: " . $conn->error
    ]);
}

$conn->close();
?>