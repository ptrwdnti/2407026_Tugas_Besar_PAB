<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type");

require_once 'db.php';

$result = $conn->query("SELECT * FROM notes ORDER BY created_at DESC");

$notes = [];
while ($row = $result->fetch_assoc()) {
    // Pastikan id sebagai integer
    $row['id'] = (int)$row['id'];
    $notes[] = $row;
}

echo json_encode($notes);
?>