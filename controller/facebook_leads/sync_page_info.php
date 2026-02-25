<?php
/**
 * Sync Page Info from Central System
 * Updates client's database with Page ID and connection info after OAuth
 */

include "../../model/model.php";

header('Content-Type: application/json');

// Only accept POST requests
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['status' => 'error', 'message' => 'Method not allowed']);
    exit;
}

// Get payload
$payload = json_decode(file_get_contents('php://input'), true);

if (empty($payload)) {
    http_response_code(400);
    echo json_encode(['status' => 'error', 'message' => 'Invalid payload']);
    exit;
}

$client_token = $payload['client_token'] ?? '';
$facebook_page_id = $payload['facebook_page_id'] ?? '';
$facebook_page_name = $payload['facebook_page_name'] ?? '';
$oauth_connected_at = $payload['oauth_connected_at'] ?? date('Y-m-d H:i:s');
$sync_secret = $payload['sync_secret'] ?? '';

if (empty($client_token) || empty($facebook_page_id)) {
    echo json_encode(['status' => 'error', 'message' => 'Missing required fields']);
    exit;
}

// Verify sync secret (basic security)
$sq_config = mysqli_fetch_assoc(mysqlQuery("SELECT * FROM facebook_client_config WHERE client_token = '$client_token' AND active_flag = 'Active' LIMIT 1"));

if (!$sq_config) {
    echo json_encode(['status' => 'error', 'message' => 'Client configuration not found']);
    exit;
}

$expected_secret = hash_hmac('sha256', $client_token . $facebook_page_id, $sq_config['webhook_secret']);
if (!hash_equals($expected_secret, $sync_secret)) {
    error_log("Sync secret mismatch for client: $client_token");
    echo json_encode(['status' => 'error', 'message' => 'Invalid sync secret']);
    exit;
}

// Update client's database with Page info
// Check if OAuth columns exist
$check_oauth = mysqli_fetch_assoc(mysqlQuery("SHOW COLUMNS FROM facebook_client_config LIKE 'oauth_connected_at'"));
$oauth_fields = $check_oauth ? ", oauth_connected_at" : "";
$oauth_values = $check_oauth ? ", '$oauth_connected_at'" : "";

$query = "UPDATE facebook_client_config SET 
          facebook_page_id = ?,
          facebook_page_name = ?$oauth_fields,
          updated_at = NOW()
          WHERE client_token = ?";

if ($check_oauth) {
    $stmt = $conn->prepare($query);
    $stmt->bind_param("ssss", $facebook_page_id, $facebook_page_name, $oauth_connected_at, $client_token);
} else {
    $query = "UPDATE facebook_client_config SET 
              facebook_page_id = ?,
              facebook_page_name = ?,
              updated_at = NOW()
              WHERE client_token = ?";
    $stmt = $conn->prepare($query);
    $stmt->bind_param("sss", $facebook_page_id, $facebook_page_name, $client_token);
}
$stmt->execute();
$update_success = ($stmt->affected_rows > 0);
$stmt->close();

if ($update_success) {
    echo json_encode(['status' => 'success', 'message' => 'Page info synced successfully']);
} else {
    echo json_encode(['status' => 'error', 'message' => 'Failed to sync page info']);
}

