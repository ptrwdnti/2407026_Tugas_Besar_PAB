<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type");

require_once 'db.php';

// Terima data dari Flutter
$data = json_decode(file_get_contents("php://input"), true);

$title = $conn->real_escape_string($data['title']);
$content = $conn->real_escape_string($data['content']);

$query = "INSERT INTO notes (title, content) VALUES ('$title', '$content')";

if ($conn->query($query) === TRUE) {
    $last_id = (int)$conn->insert_id;
    echo json_encode([
        "success" => true,
        "message" => "Note created successfully",
        "id" => $last_id
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Error: " . $conn->error
    ]);
}

$conn->close();
?>