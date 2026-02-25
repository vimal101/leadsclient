<?php
include "../../model/model.php";

header('Content-Type: application/json');

// Check if user is admin
$role = $_SESSION['role'] ?? '';
if ($role != 'Admin' && $role != 'Branch Admin') {
    echo json_encode(['status' => 'error', 'message' => 'Unauthorized']);
    exit;
}

$client_token = $_POST['client_token'] ?? '';
$client_name = $_POST['client_name'] ?? '';
$facebook_page_id = $_POST['facebook_page_id'] ?? '';
$facebook_ad_ids = $_POST['facebook_ad_ids'] ?? '';
$assigned_emp_id = $_POST['assigned_emp_id'] ?? 1;
$enquiry_type = $_POST['enquiry_type'] ?? 'Package Booking';
$reference_id = $_POST['reference_id'] ?? '';

if (empty($client_token)) {
    echo json_encode(['status' => 'error', 'message' => 'Client token is required']);
    exit;
}

// Generate webhook secret if not exists
$sq_existing = mysqli_fetch_assoc(mysqlQuery("SELECT * FROM facebook_client_config WHERE client_token = '$client_token' LIMIT 1"));

if ($sq_existing) {
    $webhook_secret = $sq_existing['webhook_secret'];
    $webhook_url = BASE_URL . 'controller/facebook_leads/webhook_receiver.php';
    
    // Update existing config
    $query = "UPDATE facebook_client_config SET 
              client_name = '$client_name',
              facebook_page_id = '$facebook_page_id',
              facebook_ad_ids = '$facebook_ad_ids',
              webhook_url = '$webhook_url',
              assigned_emp_id = '$assigned_emp_id',
              enquiry_type = '$enquiry_type',
              reference_id = '$reference_id',
              updated_at = NOW()
              WHERE client_token = '$client_token'";
    
    $result = mysqlQuery($query);
    
    if ($result) {
        echo json_encode(['status' => 'success', 'message' => 'Configuration updated successfully']);
    } else {
        echo json_encode(['status' => 'error', 'message' => 'Failed to update configuration']);
    }
} else {
    // Create new config
    $webhook_secret = bin2hex(random_bytes(32));
    $webhook_url = BASE_URL . 'controller/facebook_leads/webhook_receiver.php';
    
    $query = "INSERT INTO facebook_client_config (
        client_token, client_name, facebook_page_id, facebook_ad_ids,
        webhook_url, webhook_secret, assigned_emp_id, enquiry_type, reference_id, active_flag
    ) VALUES (
        '$client_token', '$client_name', '$facebook_page_id', '$facebook_ad_ids',
        '$webhook_url', '$webhook_secret', '$assigned_emp_id', '$enquiry_type', '$reference_id', 'Active'
    )";
    
    $result = mysqlQuery($query);
    
    if ($result) {
        echo json_encode(['status' => 'success', 'message' => 'Configuration saved successfully']);
    } else {
        echo json_encode(['status' => 'error', 'message' => 'Failed to save configuration: ' . mysqli_error($conn)]);
    }
}


