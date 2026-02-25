<?php
/**
 * API endpoint to sync Ad IDs from central system
 * This allows clients to automatically get their Ad IDs updated
 */
include "../../../model/model.php";

header('Content-Type: application/json');

$client_token = $_POST['client_token'] ?? $_GET['client_token'] ?? '';

if (empty($client_token)) {
    echo json_encode(['status' => 'error', 'message' => 'Client token required']);
    exit;
}

// Get current config
$sq_config = mysqli_fetch_assoc(mysqlQuery("SELECT * FROM facebook_client_config WHERE client_token = '$client_token' AND active_flag = 'Active' LIMIT 1"));

if (!$sq_config) {
    echo json_encode(['status' => 'error', 'message' => 'Client configuration not found']);
    exit;
}

// Call central system to get latest Ad IDs
// This would be called from central system's API
// For now, just return current Ad IDs
$ad_ids = $sq_config['facebook_ad_ids'] ?? '';
$ad_ids_array = !empty($ad_ids) ? explode(',', $ad_ids) : [];
$ad_ids_array = array_map('trim', $ad_ids_array);
$ad_ids_array = array_filter($ad_ids_array); // Remove empty

echo json_encode([
    'status' => 'success',
    'ad_ids' => $ad_ids_array,
    'count' => count($ad_ids_array)
]);







