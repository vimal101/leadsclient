<?php
/**
 * Test Webhook - Sends a test lead to verify webhook is working
 */
include "../../model/model.php";

header('Content-Type: application/json');

$client_token = $_POST['client_token'] ?? '';

if (empty($client_token)) {
    echo json_encode(['status' => 'error', 'message' => 'Client token required']);
    exit;
}

$sq_config = mysqli_fetch_assoc(mysqlQuery("SELECT * FROM facebook_client_config WHERE client_token = '$client_token' AND active_flag = 'Active' LIMIT 1"));

if (!$sq_config) {
    echo json_encode(['status' => 'error', 'message' => 'Configuration not found']);
    exit;
}

// Create test payload
$test_payload = [
    'lead_data' => (object)[
        'field_data' => [
            (object)['name' => 'full_name', 'values' => ['Test User']],
            (object)['name' => 'email', 'values' => ['test@example.com']],
            (object)['name' => 'phone_number', 'values' => ['9876543210']],
            (object)['name' => 'tour_name', 'values' => ['Test Destination']],
            (object)['name' => 'travel_date', 'values' => ['2024-12-25']],
            (object)['name' => 'adults', 'values' => ['2']],
            (object)['name' => 'message', 'values' => ['This is a test lead from webhook test']]
        ]
    ],
    'page_id' => $sq_config['facebook_page_id'] ?? 'test_page',
    'ad_id' => 'test_ad_' . time(),
    'form_id' => 'test_form_' . time(),
    'leadgen_id' => 'test_lead_' . time(),
    'client_token' => $client_token,
    'timestamp' => time()
];

// Create signature
$signature = hash_hmac('sha256', json_encode($test_payload), $sq_config['webhook_secret']);
$test_payload['signature'] = $signature;

// Send to webhook receiver
$webhook_url = $sq_config['webhook_url'];

$ch = curl_init($webhook_url);
curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
curl_setopt($ch, CURLOPT_POST, true);
curl_setopt($ch, CURLOPT_POSTFIELDS, json_encode($test_payload));
curl_setopt($ch, CURLOPT_HTTPHEADER, [
    'Content-Type: application/json',
    'X-Webhook-Signature: ' . $signature
]);
curl_setopt($ch, CURLOPT_TIMEOUT, 10);

$response = curl_exec($ch);
$http_code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

if ($http_code == 200) {
    echo json_encode(['status' => 'success', 'message' => 'Test webhook sent successfully']);
} else {
    echo json_encode(['status' => 'error', 'message' => 'Webhook test failed. HTTP Code: ' . $http_code]);
}


