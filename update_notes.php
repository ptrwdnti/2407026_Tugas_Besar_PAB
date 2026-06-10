<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type");

require_once 'db.php';

$data = json_decode(file_get_contents("php://input"), true);

$id = (int)$data['id'];
$title = $conn->real_escape_string($data['title']);
$content = $conn->real_escape_string($data['content']);

$query = "UPDATE notes SET title='$title', content='$content', updated_at=NOW() WHERE id=$id";

if ($conn->query($query) === TRUE) {
    echo json_encode([
        "success" => true,
        "message" => "Note updated successfully"
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Error: " . $conn->error
    ]);
}

$conn->close();
?>