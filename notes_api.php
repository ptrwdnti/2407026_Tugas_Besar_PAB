<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE");
header("Access-Control-Allow-Headers: Content-Type");

$host = "localhost";
$user = "root";
$password = "";
$database = "nama_database_anda";

$conn = new mysqli($host, $user, $password, $database);

if ($conn->connect_error) {
    die(json_encode(["error" => "Connection failed: " . $conn->connect_error]));
}

$method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        if (isset($_GET['id'])) {
            // Get single note
            $id = $_GET['id'];
            $result = $conn->query("SELECT * FROM notes WHERE id = $id");
            echo json_encode($result->fetch_assoc());
        } else {
            // Get all notes
            $result = $conn->query("SELECT * FROM notes ORDER BY created_at DESC");
            $notes = [];
            while ($row = $result->fetch_assoc()) {
                $notes[] = $row;
            }
            echo json_encode($notes);
        }
        break;

    case 'POST':
        // Create note
        $data = json_decode(file_get_contents("php://input"), true);
        $title = $conn->real_escape_string($data['title']);
        $content = $conn->real_escape_string($data['content']);
        
        $conn->query("INSERT INTO notes (title, content) VALUES ('$title', '$content')");
        echo json_encode(["message" => "Note created", "id" => $conn->insert_id]);
        break;

    case 'PUT':
        // Update note
        $data = json_decode(file_get_contents("php://input"), true);
        $id = $data['id'];
        $title = $conn->real_escape_string($data['title']);
        $content = $conn->real_escape_string($data['content']);
        
        $conn->query("UPDATE notes SET title='$title', content='$content' WHERE id=$id");
        echo json_encode(["message" => "Note updated"]);
        break;

    case 'DELETE':
        // Delete note
        $id = $_GET['id'];
        $conn->query("DELETE FROM notes WHERE id=$id");
        echo json_encode(["message" => "Note deleted"]);
        break;
}

$conn->close();
?>