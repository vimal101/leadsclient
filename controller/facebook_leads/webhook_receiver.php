<?php
/**
 * Client-side Facebook Webhook Receiver
 * Receives leads from central webhook and saves to enquiry_master
 */

include "../../model/model.php";
include "../../model/attractions_offers_enquiry/enquiry_master.php";

/**
 * Recursively sort array keys to ensure consistent JSON encoding
 * This is critical for signature matching
 */
function recursive_ksort(&$array) {
    if (!is_array($array)) {
        return;
    }
    
    // Check if array is indexed (sequential numeric keys starting from 0)
    $is_indexed = true;
    $keys = array_keys($array);
    $count = count($array);
    
    if ($count > 0) {
        for ($i = 0; $i < $count; $i++) {
            if (!isset($keys[$i]) || $keys[$i] !== $i) {
                $is_indexed = false;
                break;
            }
        }
    }
    
    // Only sort associative arrays (not indexed arrays)
    if (!$is_indexed) {
        ksort($array);
    }
    
    // Recursively sort all nested arrays
    foreach ($array as $key => $value) {
        if (is_array($value)) {
            recursive_ksort($array[$key]);
        }
    }
}

// Create webhook log table if it doesn't exist
$check_table = mysqli_fetch_assoc(mysqlQuery("SHOW TABLES LIKE 'facebook_webhook_logs'"));
if (empty($check_table)) {
    $create_log_table = "CREATE TABLE IF NOT EXISTS facebook_webhook_logs (
        log_id INT AUTO_INCREMENT PRIMARY KEY,
        received_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        client_token VARCHAR(255),
        leadgen_id VARCHAR(255),
        ad_id VARCHAR(255),
        form_id VARCHAR(255),
        status VARCHAR(50) DEFAULT 'received',
        enquiry_id INT NULL,
        error_message TEXT NULL,
        payload_data TEXT,
        ip_address VARCHAR(45),
        user_agent TEXT,
        INDEX idx_received_at (received_at),
        INDEX idx_client_token (client_token),
        INDEX idx_leadgen_id (leadgen_id),
        INDEX idx_status (status),
        INDEX idx_enquiry_id (enquiry_id)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4";
    mysqlQuery($create_log_table);
}

// Logging function
function log_webhook($data) {
    $log_data = [
        'client_token' => $data['client_token'] ?? '',
        'leadgen_id' => $data['leadgen_id'] ?? '',
        'ad_id' => $data['ad_id'] ?? '',
        'form_id' => $data['form_id'] ?? '',
        'status' => $data['status'] ?? 'received',
        'enquiry_id' => $data['enquiry_id'] ?? null,
        'error_message' => $data['error_message'] ?? null,
        'payload_data' => json_encode($data['payload'] ?? []),
        'ip_address' => $_SERVER['REMOTE_ADDR'] ?? '',
        'user_agent' => $_SERVER['HTTP_USER_AGENT'] ?? ''
    ];
    
    $fields = implode(', ', array_keys($log_data));
    $values = "'" . implode("', '", array_map('addslashes', array_values($log_data))) . "'";
    $values = str_replace("'NULL'", "NULL", $values);
    
    mysqlQuery("INSERT INTO facebook_webhook_logs ($fields) VALUES ($values)");
    
    // Also log to PHP error log for debugging
    error_log("Facebook Webhook: " . json_encode($log_data));
}

// Only accept POST requests
if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    log_webhook([
        'status' => 'error',
        'error_message' => 'Method not allowed: ' . $_SERVER['REQUEST_METHOD'],
        'payload' => []
    ]);
    http_response_code(405);
    exit('Method not allowed');
}

// Get webhook payload
$raw_payload = file_get_contents('php://input');
$payload = json_decode($raw_payload, true);

if (empty($payload)) {
    log_webhook([
        'status' => 'error',
        'error_message' => 'Invalid or empty payload',
        'payload' => ['raw' => substr($raw_payload, 0, 500)]
    ]);
    http_response_code(400);
    exit('Invalid payload');
}

// Log incoming webhook
log_webhook([
    'client_token' => $payload['client_token'] ?? '',
    'leadgen_id' => $payload['leadgen_id'] ?? '',
    'ad_id' => $payload['ad_id'] ?? '',
    'form_id' => $payload['form_id'] ?? '',
    'status' => 'received',
    'payload' => $payload
]);

// Authenticate using client_token
$client_token = $payload['client_token'] ?? '';
if (empty($client_token)) {
    log_webhook([
        'status' => 'error',
        'error_message' => 'Missing client token',
        'payload' => $payload
    ]);
    http_response_code(400);
    exit('Missing client token');
}

// Sanitize client_token to prevent SQL injection
$client_token_safe = mysqli_real_escape_string($conn, $client_token);
$sq_config = mysqli_fetch_assoc(mysqlQuery("SELECT * FROM facebook_client_config WHERE client_token = '$client_token_safe' AND active_flag = 'Active' LIMIT 1"));

if (!$sq_config) {
    log_webhook([
        'client_token' => $client_token,
        'status' => 'error',
        'error_message' => 'Client configuration not found or inactive',
        'payload' => $payload
    ]);
    http_response_code(404);
    exit('Client configuration not found');
}

// Client token verified - authentication passed
error_log("✅ Client token verified: $client_token (Client: " . ($sq_config['client_name'] ?? 'Unknown') . ")");

// Extract lead data
$lead_data = $payload['lead_data'] ?? null;
if (!$lead_data) {
    log_webhook([
        'client_token' => $client_token,
        'leadgen_id' => $payload['leadgen_id'] ?? '',
        'status' => 'error',
        'error_message' => 'Missing lead data in payload',
        'payload' => $payload
    ]);
    http_response_code(400);
    exit('Missing lead data');
}

// Parse lead data - handle both array and object formats
$lead_fields = [];
if (is_array($lead_data)) {
    // Data is already an array (from JSON decode)
    if (isset($lead_data['field_data']) && is_array($lead_data['field_data'])) {
        foreach ($lead_data['field_data'] as $field) {
            $field_name = is_array($field) ? ($field['name'] ?? '') : ($field->name ?? '');
            $field_values = is_array($field) ? ($field['values'] ?? []) : ($field->values ?? []);
            $lead_fields[$field_name] = is_array($field_values) ? ($field_values[0] ?? '') : '';
        }
    }
} else {
    // Data is an object (legacy format)
if (isset($lead_data->field_data)) {
    foreach ($lead_data->field_data as $field) {
        $lead_fields[$field->name] = $field->values[0] ?? '';
    }
}
}

// Log what fields we received
error_log("Lead fields received: " . json_encode($lead_fields));

// Helper function to find field value by multiple possible names (case-insensitive, handles spaces)
function getFieldValue($lead_fields, $possible_names) {
    foreach ($possible_names as $name) {
        // Try exact match first
        if (isset($lead_fields[$name])) {
            return $lead_fields[$name];
        }
        // Try case-insensitive match
        foreach ($lead_fields as $key => $value) {
            if (strtolower(trim($key)) === strtolower(trim($name))) {
                return $value;
            }
        }
    }
    return '';
}

// Map Facebook fields to enquiry fields - handle various field name formats
// Name: "full name", "full_name", "name", "first_name" + "last_name"
$name = getFieldValue($lead_fields, ['full name', 'full_name', 'name']);
if (empty($name)) {
    $first_name = getFieldValue($lead_fields, ['first_name', 'first name']);
    $last_name = getFieldValue($lead_fields, ['last_name', 'last name']);
    $name = trim($first_name . ' ' . $last_name);
}

// Email: "email", "email_address"
$email = getFieldValue($lead_fields, ['email', 'email_address']);

// Phone: "phone", "phone_number", "mobile", "mobile_number", "contact"
$phone = getFieldValue($lead_fields, ['phone', 'phone_number', 'mobile', 'mobile_number', 'contact', 'contact_number']);

// Extract country code and clean phone number
// Fix: +91 must be 2 digits only; greedy \d{1,3} was taking "+919" and losing first digit of mobile
$country_code = '+91'; // Default
$mobile_no = preg_replace('/[^0-9]/', '', $phone);

if (preg_match('/^\+(\d+)/', $phone, $m)) {
    $digits_after_plus = $m[1];
    // India: +91 is 2 digits, then 10-digit number (e.g. 9463254617)
    if (strlen($digits_after_plus) >= 11 && substr($digits_after_plus, 0, 2) === '91') {
        $country_code = '+91';
        $mobile_no = substr($digits_after_plus, 2);
    } elseif (strlen($digits_after_plus) >= 3) {
        // Other countries: assume 1-3 digit country code (greedy up to 3)
        $cc_len = min(3, strlen($digits_after_plus));
        $country_code = '+' . substr($digits_after_plus, 0, $cc_len);
        $mobile_no = substr($digits_after_plus, $cc_len);
    }
}
$landline_no = $mobile_no; // Use same for WhatsApp

// Company name and business info (for B2B leads)
$company_name = getFieldValue($lead_fields, ['company name', 'company_name', 'company', 'business_name', 'business name']);
$business_type = getFieldValue($lead_fields, ['your_business_type', 'your business type', 'business_type', 'business type']);
$employees = getFieldValue($lead_fields, ['no_of_employees_in_your_company?', 'no_of_employees_in_your_company', 'employees', 'no_of_employees', 'number of employees']);

// Additional fields from Facebook form
$tour_name = getFieldValue($lead_fields, ['tour_name', 'tour name', 'destination', 'interested_destination', 'interested destination']);
$travel_date = getFieldValue($lead_fields, ['travel_date', 'travel date', 'departure_date', 'departure date']);
$budget = getFieldValue($lead_fields, ['budget', 'price_range', 'price range']);
$adults = getFieldValue($lead_fields, ['adults', 'number_of_adults', 'number of adults', 'total_adult', 'total adult']);
if (empty($adults)) $adults = '1';
$children = getFieldValue($lead_fields, ['children', 'number_of_children', 'number of children']);
if (empty($children)) $children = '0';
$message = getFieldValue($lead_fields, ['message', 'comments', 'additional_information', 'additional information', 'enquiry']);

// Build message from all fields if empty
if (empty($message)) {
    $msg_parts = [];
    if ($company_name) $msg_parts[] = "Company: $company_name";
    if ($business_type) $msg_parts[] = "Business Type: " . str_replace('_', ' ', $business_type);
    if ($employees) $msg_parts[] = "Employees: " . str_replace('_', ' ', $employees);
    // Add any unmapped fields
    $mapped_keys = ['full name', 'full_name', 'name', 'first_name', 'first name', 'last_name', 'last name',
                     'email', 'email_address', 'phone', 'phone_number', 'mobile', 'mobile_number', 'contact', 'contact_number',
                     'company name', 'company_name', 'company', 'business_name', 'business name',
                     'your_business_type', 'your business type', 'business_type', 'business type',
                     'no_of_employees_in_your_company?', 'no_of_employees_in_your_company', 'employees', 'no_of_employees', 'number of employees',
                     'tour_name', 'tour name', 'destination', 'interested_destination', 'interested destination',
                     'travel_date', 'travel date', 'departure_date', 'departure date',
                     'budget', 'price_range', 'price range',
                     'adults', 'number_of_adults', 'number of adults', 'total_adult', 'total adult',
                     'children', 'number_of_children', 'number of children',
                     'message', 'comments', 'additional_information', 'additional information', 'enquiry'];
    foreach ($lead_fields as $key => $value) {
        $key_lower = strtolower(trim($key));
        $is_mapped = false;
        foreach ($mapped_keys as $mapped_key) {
            if ($key_lower === strtolower(trim($mapped_key))) {
                $is_mapped = true;
                break;
            }
        }
        if (!$is_mapped && !empty($value)) {
            $msg_parts[] = ucwords(str_replace(['_', '-'], ' ', $key)) . ": " . $value;
        }
    }
    if (!empty($msg_parts)) {
        $message = implode("\n", $msg_parts);
    }
}

error_log("📝 Mapped fields - Name: $name, Email: $email, Phone: $phone, Mobile: $mobile_no, Company: $company_name");

// Extract Facebook Lead ID from payload (can be in payload['leadgen_id'] or lead_data['id'])
$facebook_lead_id = $payload['leadgen_id'] ?? '';
if (empty($facebook_lead_id) && isset($lead_data['id'])) {
    $facebook_lead_id = $lead_data['id'];
}

// Check for duplicate lead (by Facebook Lead ID)
// Skip duplicate check if test_mode is set (for testing purposes)
$test_mode = $payload['test_mode'] ?? false;

// Log the lead ID being used for duplicate check
error_log("🔍 Checking for duplicate - Lead ID: " . ($facebook_lead_id ?: 'EMPTY'));

if (!$test_mode && !empty($facebook_lead_id)) {
    // Sanitize lead ID for SQL query
    $facebook_lead_id_safe = mysqli_real_escape_string($conn, $facebook_lead_id);
    $sq_duplicate = mysqli_num_rows(mysqlQuery("SELECT enquiry_id FROM enquiry_master WHERE facebook_lead_id = '$facebook_lead_id_safe' LIMIT 1"));

if ($sq_duplicate > 0) {
        $existing_enquiry = mysqli_fetch_assoc(mysqlQuery("SELECT enquiry_id FROM enquiry_master WHERE facebook_lead_id = '$facebook_lead_id_safe' LIMIT 1"));
        log_webhook([
            'client_token' => $client_token,
            'leadgen_id' => $facebook_lead_id,
            'ad_id' => $payload['ad_id'] ?? '',
            'form_id' => $payload['form_id'] ?? '',
            'status' => 'duplicate',
            'enquiry_id' => $existing_enquiry['enquiry_id'] ?? null,
            'payload' => $payload
        ]);
        error_log("❌ Duplicate Facebook lead detected: $facebook_lead_id (Enquiry ID: " . ($existing_enquiry['enquiry_id'] ?? 'N/A') . ")");
    http_response_code(200);
        echo json_encode(['status' => 'ok', 'message' => 'Duplicate lead ignored', 'existing_enquiry_id' => $existing_enquiry['enquiry_id'] ?? null]);
    exit;
    } else {
        error_log("✅ No duplicate found for Lead ID: $facebook_lead_id");
    }
} else {
    if ($test_mode) {
        error_log("⚠️ Test mode enabled - skipping duplicate check for lead: " . ($facebook_lead_id ?: 'EMPTY'));
    } else {
        error_log("⚠️ Lead ID is empty - skipping duplicate check (lead will still be saved)");
    }
}

// Prepare enquiry data
$login_id = $_SESSION['login_id'] ?? $sq_config['assigned_emp_id'];
$enquiry_type = $sq_config['enquiry_type'] ?? 'Package Booking';
$enquiry = 'Strong'; // Facebook leads are typically strong
$assigned_emp_id = $sq_config['assigned_emp_id'] ?? 1;
$reference_id = $sq_config['reference_id'] ?? '';
$branch_admin_id = $_SESSION['branch_admin_id'] ?? 1;
$financial_year_id = $_SESSION['financial_year_id'] ?? '';

// Get current financial year if not set
if (empty($financial_year_id)) {
    $cur_date = date('Y-m-d');
    $sq_fin = mysqli_fetch_assoc(mysqlQuery("SELECT financial_year_id FROM financial_year WHERE `from_date` <= '$cur_date' AND `to_date` >= '$cur_date' ORDER BY `financial_year_id` DESC LIMIT 1"));
    $financial_year_id = $sq_fin['financial_year_id'] ?? '';
}

if (empty($financial_year_id)) {
    error_log("No financial year found");
    http_response_code(500);
    exit('Financial year not configured');
}

// Build enquiry_content JSON
$enquiry_content = [];
if ($tour_name) $enquiry_content[] = ['name' => 'tour_name', 'value' => $tour_name];
if ($travel_date) $enquiry_content[] = ['name' => 'travel_from_date', 'value' => $travel_date];
if ($budget) $enquiry_content[] = ['name' => 'budget', 'value' => $budget];
if ($adults) $enquiry_content[] = ['name' => 'total_adult', 'value' => $adults];
if ($children) $enquiry_content[] = ['name' => 'children_without_bed', 'value' => $children];

$enquiry_content_json = json_encode($enquiry_content);
$enquiry_specification = $message;
$enquiry_date = date('Y-m-d H:i');
$followup_date = date('Y-m-d H:i');

// Save enquiry
$enquiry_master = new enquiry_master();

// Get next enquiry ID
$sq_max_id = mysqli_fetch_assoc(mysqlQuery("SELECT MAX(enquiry_id) as max FROM enquiry_master"));
$enquiry_id = ($sq_max_id['max'] ?? 0) + 1;

// Get database connection for escaping
global $conn;
if (!isset($conn) || !$conn) {
    $conn = $GLOBALS['conn'] ?? null;
}

// Check if source column exists, if not, don't include it
$check_source = mysqli_fetch_assoc(mysqlQuery("SHOW COLUMNS FROM enquiry_master LIKE 'source'"));
$source_field = $check_source ? ", source" : "";
$source_value = $check_source ? ", 'Facebook'" : "";

$check_fb_lead = mysqli_fetch_assoc(mysqlQuery("SHOW COLUMNS FROM enquiry_master LIKE 'facebook_lead_id'"));
$fb_fields = "";
$fb_values = "";
if ($check_fb_lead) {
    $facebook_ad_id = $payload['ad_id'] ?? '';
    $facebook_form_id = $payload['form_id'] ?? '';
    $fb_fields = ", facebook_lead_id, facebook_ad_id, facebook_form_id";
    if ($conn && function_exists('mysqli_real_escape_string')) {
        $facebook_lead_id_safe = mysqli_real_escape_string($conn, $facebook_lead_id);
        $facebook_ad_id_safe = mysqli_real_escape_string($conn, $facebook_ad_id);
        $facebook_form_id_safe = mysqli_real_escape_string($conn, $facebook_form_id);
        $fb_values = ", '$facebook_lead_id_safe', '$facebook_ad_id_safe', '$facebook_form_id_safe'";
    } else {
        $fb_values = ", '" . addslashes($facebook_lead_id) . "', '" . addslashes($facebook_ad_id) . "', '" . addslashes($facebook_form_id) . "'";
    }
}

// Sanitize all values for SQL insertion
if ($conn && function_exists('mysqli_real_escape_string')) {
    $name_safe = mysqli_real_escape_string($conn, $name);
    $email_safe = mysqli_real_escape_string($conn, $email);
    $mobile_no_safe = mysqli_real_escape_string($conn, $mobile_no);
    $landline_no_safe = mysqli_real_escape_string($conn, $landline_no);
    $country_code_safe = mysqli_real_escape_string($conn, $country_code);
    $enquiry_specification_safe = mysqli_real_escape_string($conn, $enquiry_specification);
    $tour_name_safe = mysqli_real_escape_string($conn, $tour_name);
    $enquiry_content_safe = mysqli_real_escape_string($conn, $enquiry_content_json);
    $location_safe = mysqli_real_escape_string($conn, $company_name); // Use company name as location
} else {
    $name_safe = addslashes($name);
    $email_safe = addslashes($email);
    $mobile_no_safe = addslashes($mobile_no);
    $landline_no_safe = addslashes($landline_no);
    $country_code_safe = addslashes($country_code);
    $enquiry_specification_safe = addslashes($enquiry_specification);
    $tour_name_safe = addslashes($tour_name);
    $enquiry_content_safe = addslashes($enquiry_content_json);
    $location_safe = addslashes($company_name);
}

$query = "INSERT INTO enquiry_master (
    enquiry_id, login_id, branch_admin_id, financial_year_id, enquiry_type, enquiry, 
    name, mobile_no, landline_no, country_code, email_id, location, 
    assigned_emp_id, enquiry_specification, enquiry_date, followup_date, 
    reference_id, enquiry_content, tour_name$source_field$fb_fields
) VALUES (
    '$enquiry_id', '$login_id', '$branch_admin_id', '$financial_year_id', '$enquiry_type', '$enquiry',
    '$name_safe', '$mobile_no_safe', '$landline_no_safe', '$country_code_safe', '$email_safe', '$location_safe',
    '$assigned_emp_id', '$enquiry_specification_safe', '$enquiry_date', '$followup_date',
    '$reference_id', '$enquiry_content_safe', '$tour_name_safe'$source_value$fb_values
)";

error_log("💾 Saving enquiry - Name: $name_safe, Email: $email_safe, Phone: $mobile_no_safe, Company: $location_safe");

$sq_enquiry = mysqlQuery($query);

if (!$sq_enquiry) {
    $error_msg = mysqli_error($conn);
    log_webhook([
        'client_token' => $client_token,
        'leadgen_id' => $facebook_lead_id,
        'ad_id' => $facebook_ad_id,
        'form_id' => $facebook_form_id,
        'status' => 'error',
        'error_message' => 'Failed to save enquiry: ' . $error_msg,
        'payload' => $payload
    ]);
    error_log("Failed to save enquiry: " . $error_msg);
    http_response_code(500);
    exit('Failed to save enquiry');
}

// Log successful save
log_webhook([
    'client_token' => $client_token,
    'leadgen_id' => $facebook_lead_id,
    'ad_id' => $facebook_ad_id,
    'form_id' => $facebook_form_id,
    'status' => 'success',
    'enquiry_id' => $enquiry_id,
    'payload' => $payload
]);

// Create followup entry
$sq_max = mysqli_fetch_assoc(mysqlQuery("SELECT MAX(entry_id) as max FROM enquiry_master_entries"));
$entry_id = ($sq_max['max'] ?? 0) + 1;

$sq_followup = mysqlQuery("INSERT INTO enquiry_master_entries(
    entry_id, enquiry_id, followup_reply, followup_status, followup_type, 
    followup_date, followup_stage, created_at
) VALUES(
    '$entry_id', '$enquiry_id', '', 'Active', '', '$followup_date', '$enquiry', '$enquiry_date'
)");

$sq_entryid = mysqlQuery("UPDATE enquiry_master SET entry_id='$entry_id' WHERE enquiry_id='$enquiry_id'");

// Update notification count
$row_emp = mysqli_fetch_assoc(mysqlQuery("SELECT notification_count FROM emp_master WHERE emp_id='$assigned_emp_id'"));
$notification_count = ($row_emp['notification_count'] ?? 0) + 1;
mysqlQuery("UPDATE emp_master SET notification_count='$notification_count' WHERE emp_id='$assigned_emp_id'");

// Send notifications (optional - uncomment if needed)
// $enquiry_master->send_enquiry_mail($enquiry_id, $email, $name, $enquiry_type, $enquiry_specification, $assigned_emp_id, $mobile_no, '0');
// $enquiry_master->send_sms_enquiry_master($enquiry_id, $mobile_no, $name);

// Success response
http_response_code(200);
$response = [
    'status' => 'ok',
    'message' => 'Lead saved successfully',
    'enquiry_id' => $enquiry_id,
    'timestamp' => date('Y-m-d H:i:s')
];
echo json_encode($response);
error_log("Facebook Lead Saved Successfully - Enquiry ID: $enquiry_id, Lead ID: $facebook_lead_id");

