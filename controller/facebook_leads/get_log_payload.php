<?php
include "../../model/model.php";

$log_id = $_GET['log_id'] ?? 0;

if (empty($log_id)) {
    echo json_encode(['status' => 'error', 'message' => 'Log ID required']);
    exit;
}

$sq_log = mysqli_fetch_assoc(mysqlQuery("SELECT payload_data FROM facebook_webhook_logs WHERE log_id = '$log_id' LIMIT 1"));

if (!$sq_log) {
    echo json_encode(['status' => 'error', 'message' => 'Log not found']);
    exit;
}

echo json_encode([
    'status' => 'success',
    'payload_data' => $sq_log['payload_data']
]);

