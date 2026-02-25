<?php
include "../../model/model.php";
require_once('../layouts/admin_header.php');

$role = $_SESSION['role'];
if ($role != 'Admin' && $role != 'Branch Admin') {
    header('Location: ' . BASE_URL);
    exit;
}

// Get current configuration
$sq_config = mysqli_fetch_assoc(mysqlQuery("SELECT * FROM facebook_client_config WHERE active_flag = 'Active' LIMIT 1"));
$config_exists = !empty($sq_config);

// Get webhook URL (needed for both new and existing configs)
$webhook_url = BASE_URL . 'controller/facebook_leads/webhook_receiver.php';

// Generate and save client token if not exists (to prevent token changing on each page load)
if (!$config_exists) {
    $client_token = 'ath_' . bin2hex(random_bytes(16));
    $webhook_secret = bin2hex(random_bytes(32));
    
    // Save token immediately to database so it doesn't change on each page load
    $insert_query = "INSERT INTO facebook_client_config (
        client_token, client_name, webhook_url, webhook_secret, active_flag, created_at
    ) VALUES (
        '$client_token', 'Holidays', '$webhook_url', '$webhook_secret', 'Active', NOW()
    )";
    
    $insert_result = mysqlQuery($insert_query);
    if ($insert_result) {
        // Reload config to get the saved token
        $sq_config = mysqli_fetch_assoc(mysqlQuery("SELECT * FROM facebook_client_config WHERE client_token = '$client_token' AND active_flag = 'Active' LIMIT 1"));
        $config_exists = !empty($sq_config);
    }
} else {
    $client_token = $sq_config['client_token'];
}

// Get employees for assignment
$sq_emp = mysqlQuery("SELECT emp_id, first_name, last_name FROM emp_master WHERE active_flag='Active' ORDER BY first_name");
$employees = [];
while ($row = mysqli_fetch_assoc($sq_emp)) {
    $employees[] = $row;
}

// Get references
$sq_ref = mysqlQuery("SELECT reference_id, reference_name FROM references_master WHERE active_flag='Active' ORDER BY reference_name");
$references = [];
while ($row = mysqli_fetch_assoc($sq_ref)) {
    $references[] = $row;
}
?>
<?= begin_panel('Facebook Leads Integration', 39) ?>

<div class="row">
    <div class="col-md-12">
        <?php
        // Display success/error messages from OAuth callback
        if (isset($_GET['success'])) {
            echo '<div class="alert alert-success alert-dismissible" role="alert">';
            echo '<button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>';
            echo '<i class="fa fa-check-circle"></i> <strong>Success!</strong> ' . htmlspecialchars($_GET['success']);
            echo '</div>';
        }
        if (isset($_GET['warning'])) {
            echo '<div class="alert alert-warning alert-dismissible" role="alert">';
            echo '<button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>';
            echo '<i class="fa fa-exclamation-triangle"></i> <strong>Warning!</strong> ' . htmlspecialchars($_GET['warning']);
            echo '</div>';
        }
        if (isset($_GET['error'])) {
            echo '<div class="alert alert-danger alert-dismissible" role="alert">';
            echo '<button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>';
            echo '<i class="fa fa-times-circle"></i> <strong>Error!</strong> ' . htmlspecialchars($_GET['error']);
            echo '</div>';
        }
        ?>
        <div class="alert alert-info">
            <i class="fa fa-info-circle"></i> <strong>Setup Instructions:</strong>
            <ol style="margin-top: 10px;">
                <li>Copy the <strong>Webhook URL</strong> and <strong>Client Token</strong> below</li>
                <li>Go to your central Facebook integration dashboard (demo-facebook)</li>
                <li>Register this client with the provided details</li>
                <li>Add your Facebook Page ID and Ad IDs</li>
                <li>Configure the webhook in Facebook App settings to point to: <code>https://your-domain.com/demo-facebook/crm/webhook_router.php</code></li>
            </ol>
        </div>
    </div>
</div>

<div class="row mg_tp_20">
    <div class="col-md-6">
        <div class="panel panel-default">
            <div class="panel-heading">
                <h4><i class="fa fa-cog"></i> Configuration Details</h4>
            </div>
            <div class="panel-body">
                <form id="frm_facebook_config">
                    <input type="hidden" name="client_token" id="client_token" value="<?= $client_token ?>">
                    
                    <div class="row mg_bt_10">
                        <div class="col-md-12">
                            <label>Client Token <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <input type="text" class="form-control" id="display_client_token" value="<?= $client_token ?>" readonly>
                                <span class="input-group-btn">
                                    <button type="button" class="btn btn-info" onclick="copyToClipboard('display_client_token')">
                                        <i class="fa fa-copy"></i> Copy
                                    </button>
                                </span>
                            </div>
                            <small class="text-muted">Unique identifier for this client</small>
                        </div>
                    </div>

                    <div class="row mg_bt_10">
                        <div class="col-md-12">
                            <label>Webhook URL <span class="text-danger">*</span></label>
                            <div class="input-group">
                                <input type="text" class="form-control" id="webhook_url" value="<?= $webhook_url ?>" readonly>
                                <span class="input-group-btn">
                                    <button type="button" class="btn btn-info" onclick="copyToClipboard('webhook_url')">
                                        <i class="fa fa-copy"></i> Copy
                                    </button>
                                </span>
                            </div>
                            <small class="text-muted">Endpoint where leads will be received</small>
                        </div>
                    </div>

                    <div class="row mg_bt_10">
                        <div class="col-md-12">
                            <label>Client Name</label>
                            <input type="text" class="form-control" name="client_name" id="client_name" 
                                   value="<?= $sq_config['client_name'] ?? 'Asia Trip Holidays' ?>" 
                                   placeholder="Your Company Name">
                        </div>
                    </div>

                    <div class="row mg_bt_10">
                        <div class="col-md-12">
                            <label>Connect Facebook Page</label>
                            <?php if (!empty($sq_config['facebook_page_id'])): ?>
                                <div class="alert alert-success">
                                    <i class="fa fa-check-circle"></i> 
                                    <strong>Connected:</strong> <?= htmlspecialchars($sq_config['facebook_page_name'] ?? 'Page ' . $sq_config['facebook_page_id']) ?>
                                    <br>
                                    <small>Page ID: <?= htmlspecialchars($sq_config['facebook_page_id']) ?></small>
                                    <?php if (!empty($sq_config['oauth_connected_at'])): ?>
                                        <br>
                                        <small>Connected: <?= date('Y-m-d H:i', strtotime($sq_config['oauth_connected_at'])) ?></small>
                                    <?php endif; ?>
                                </div>
                                <button type="button" class="btn btn-warning" onclick="reconnectFacebookPage()">
                                    <i class="fa fa-refresh"></i> Reconnect Page
                                </button>
                            <?php else: ?>
                                <div class="alert alert-info">
                                    <i class="fa fa-info-circle"></i> 
                                    Connect your Facebook Page to automatically receive leads from your ads. This will authorize our system to receive leads from your Facebook Page.
                                </div>
                                <button type="button" class="btn btn-primary btn-lg" onclick="connectFacebookPage()">
                                    <i class="fa fa-facebook"></i> Connect Facebook Page
                                </button>
                                <small class="text-muted d-block mg_tp_10">Or manually enter Page ID below</small>
                            <?php endif; ?>
                        </div>
                    </div>

                    <div class="row mg_bt_10">
                        <div class="col-md-12">
                            <label>Facebook Page ID (Manual Entry)</label>
                            <input type="text" class="form-control" name="facebook_page_id" id="facebook_page_id" 
                                   value="<?= $sq_config['facebook_page_id'] ?? '' ?>" 
                                   placeholder="e.g., 123456789012345">
                            <small class="text-muted">Your Facebook Page ID (optional if connected via OAuth above)</small>
                        </div>
                    </div>

                    <div class="row mg_bt_10">
                        <div class="col-md-12">
                            <label>Facebook Ad IDs</label>
                            <div class="input-group">
                                <input type="text" class="form-control" id="new_ad_id" placeholder="Enter new Ad ID">
                                <span class="input-group-btn">
                                    <button type="button" class="btn btn-success" onclick="add_ad_id()">
                                        <i class="fa fa-plus"></i> Add
                                    </button>
                                </span>
                            </div>
                            <div id="ad_ids_list" class="mg_tp_10" style="min-height: 50px;">
                <?php
                if (!empty($sq_config['facebook_ad_ids'])) {
                    $ad_ids = explode(',', $sq_config['facebook_ad_ids']);
                    $ad_ids = array_map('trim', $ad_ids);
                    $ad_ids = array_filter($ad_ids); // Remove empty
                    foreach ($ad_ids as $ad_id) {
                        if (!empty($ad_id)) {
                            echo '<span class="badge badge-info" style="margin: 5px; padding: 8px; font-size: 12px;">';
                            echo htmlspecialchars($ad_id);
                            echo ' <button type="button" class="btn btn-xs btn-danger" onclick="remove_ad_id(\'' . htmlspecialchars($ad_id, ENT_QUOTES) . '\')" style="margin-left: 5px;"><i class="fa fa-times"></i></button>';
                            echo '</span>';
                        }
                    }
                } else {
                    echo '<p class="text-muted"><small>No Ad IDs added yet. New Ad IDs will be auto-learned when leads arrive.</small></p>';
                }
                ?>
                            </div>
                            <input type="hidden" name="facebook_ad_ids" id="facebook_ad_ids" value="<?= $sq_config['facebook_ad_ids'] ?? '' ?>">
                            <small class="text-muted">
                                <i class="fa fa-info-circle"></i> <strong>Auto-Learning Enabled:</strong> New Ad IDs are automatically added when leads arrive. 
                                You can also manually add them here. Page ID is used for primary routing.
                            </small>
                        </div>
                    </div>

                    <div class="row mg_bt_10">
                        <div class="col-md-6">
                            <label>Assign Leads To</label>
                            <select name="assigned_emp_id" id="assigned_emp_id" class="form-control">
                                <option value="">Select Employee</option>
                                <?php foreach ($employees as $emp): ?>
                                    <option value="<?= $emp['emp_id'] ?>" 
                                            <?= ($sq_config['assigned_emp_id'] ?? '') == $emp['emp_id'] ? 'selected' : '' ?>>
                                        <?= $emp['first_name'] . ' ' . $emp['last_name'] ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                        <div class="col-md-6">
                            <label>Enquiry Type</label>
                            <select name="enquiry_type" id="enquiry_type" class="form-control">
                                <option value="Package Booking" <?= ($sq_config['enquiry_type'] ?? '') == 'Package Booking' ? 'selected' : '' ?>>Package Booking</option>
                                <option value="Group Booking" <?= ($sq_config['enquiry_type'] ?? '') == 'Group Booking' ? 'selected' : '' ?>>Group Booking</option>
                                <option value="Hotel" <?= ($sq_config['enquiry_type'] ?? '') == 'Hotel' ? 'selected' : '' ?>>Hotel</option>
                                <option value="Flight Ticket" <?= ($sq_config['enquiry_type'] ?? '') == 'Flight Ticket' ? 'selected' : '' ?>>Flight Ticket</option>
                            </select>
                        </div>
                    </div>

                    <div class="row mg_bt_10">
                        <div class="col-md-12">
                            <label>Reference</label>
                            <select name="reference_id" id="reference_id" class="form-control">
                                <option value="">Select Reference</option>
                                <?php foreach ($references as $ref): ?>
                                    <option value="<?= $ref['reference_id'] ?>" 
                                            <?= ($sq_config['reference_id'] ?? '') == $ref['reference_id'] ? 'selected' : '' ?>>
                                        <?= $ref['reference_name'] ?>
                                    </option>
                                <?php endforeach; ?>
                            </select>
                        </div>
                    </div>

                    <div class="row mg_tp_20">
                        <div class="col-md-12 text-center">
                            <button type="button" class="btn btn-sm btn-success" onclick="save_facebook_config()">
                                <i class="fa fa-save"></i> Save Configuration
                            </button>
                            <?php if ($config_exists): ?>
                                <button type="button" class="btn btn-sm btn-danger" onclick="test_webhook()">
                                    <i class="fa fa-flask"></i> Test Webhook
                                </button>
                                <a href="webhook_logs.php" class="btn btn-sm btn-info">
                                    <i class="fa fa-list"></i> View Logs
                                </a>
                            <?php endif; ?>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <div class="col-md-6">
        <div class="panel panel-default">
            <div class="panel-heading">
                <h4><i class="fa fa-info-circle"></i> Integration Status</h4>
            </div>
            <div class="panel-body">
                <?php if ($config_exists): ?>
                    <div class="alert alert-success">
                        <i class="fa fa-check-circle"></i> <strong>Integration Active</strong>
                        <p style="margin-top: 10px;">
                            Your Facebook leads integration is configured and active. 
                            Leads will automatically appear in the Enquiry section.
                        </p>
                    </div>
                    
                    <div class="row">
                        <div class="col-md-12">
                            <h5>Recent Facebook Leads</h5>
                            <div id="recent_leads">
                                <?php
                                $sq_recent = mysqlQuery("SELECT enquiry_id, name, mobile_no, email_id, enquiry_date, source 
                                                         FROM enquiry_master 
                                                         WHERE source = 'Facebook' 
                                                         ORDER BY enquiry_date DESC 
                                                         LIMIT 5");
                                if (mysqli_num_rows($sq_recent) > 0):
                                ?>
                                    <table class="table table-bordered table-sm">
                                        <thead>
                                            <tr>
                                                <th>Enquiry ID</th>
                                                <th>Name</th>
                                                <th>Date</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <?php while ($row = mysqli_fetch_assoc($sq_recent)): ?>
                                                <tr>
                                                    <td><?= $row['enquiry_id'] ?></td>
                                                    <td><?= $row['name'] ?></td>
                                                    <td><?= date('d-M-Y', strtotime($row['enquiry_date'])) ?></td>
                                                </tr>
                                            <?php endwhile; ?>
                                        </tbody>
                                    </table>
                                <?php else: ?>
                                    <p class="text-muted">No Facebook leads received yet.</p>
                                <?php endif; ?>
                            </div>
                        </div>
                    </div>
                    
                    <div class="row mg_tp_20">
                        <div class="col-md-12">
                            <h5>Webhook Activity</h5>
                            <?php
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
                            
                            // Get recent webhook stats
                            $sq_webhook_stats = mysqli_fetch_assoc(mysqlQuery("SELECT 
                                COUNT(*) as total,
                                COUNT(CASE WHEN status = 'success' THEN 1 END) as successful,
                                COUNT(CASE WHEN status = 'error' THEN 1 END) as errors,
                                MAX(received_at) as last_received
                                FROM facebook_webhook_logs 
                                WHERE DATE(received_at) >= DATE_SUB(NOW(), INTERVAL 24 HOUR)"));
                            
                            if ($sq_webhook_stats['total'] > 0):
                            ?>
                                <div class="alert alert-info">
                                    <strong>Last 24 Hours:</strong><br>
                                    Total Webhooks: <strong><?= $sq_webhook_stats['total'] ?></strong> | 
                                    Successful: <strong class="text-success"><?= $sq_webhook_stats['successful'] ?></strong> | 
                                    Errors: <strong class="text-danger"><?= $sq_webhook_stats['errors'] ?></strong><br>
                                    <small>Last received: <?= $sq_webhook_stats['last_received'] ? date('Y-m-d H:i:s', strtotime($sq_webhook_stats['last_received'])) : 'Never' ?></small>
                                </div>
                                <a href="webhook_logs.php" class="btn btn-info btn-sm">
                                    <i class="fa fa-list"></i> View All Logs
                                </a>
                            <?php else: ?>
                                <div class="alert alert-warning">
                                    <i class="fa fa-exclamation-triangle"></i> 
                                    No webhook activity in the last 24 hours. 
                                    <br><small>If you just connected, wait a few minutes for leads to arrive.</small>
                                </div>
                            <?php endif; ?>
                        </div>
                    </div>
                <?php else: ?>
                    <div class="alert alert-warning">
                        <i class="fa fa-exclamation-triangle"></i> <strong>Not Configured</strong>
                        <p style="margin-top: 10px;">
                            Please fill in the configuration form and save to activate Facebook leads integration.
                        </p>
                    </div>
                <?php endif; ?>
            </div>
        </div>

        <div class="panel panel-default mg_tp_20">
            <div class="panel-heading">
                <h4><i class="fa fa-list-alt"></i> Facebook Form Field Mapping Guide</h4>
            </div>
            <div class="panel-body">
                <div class="alert alert-info">
                    <i class="fa fa-info-circle"></i> <strong>Field Name Flexibility:</strong> 
                    The system automatically recognizes field names with spaces, underscores, or different cases. 
                    For example, "full name", "full_name", or "Full Name" all work the same.
                </div>
                
                <h5><i class="fa fa-star text-warning"></i> Required Fields (Recommended)</h5>
                <table class="table table-bordered table-striped table-sm">
                    <thead>
                        <tr>
                            <th width="40%">Facebook Field Name</th>
                            <th width="30%">Maps To</th>
                            <th width="30%">Examples</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><code>full name</code> or <code>full_name</code> or <code>name</code></td>
                            <td><strong>Customer Name</strong></td>
                            <td>"full name", "full_name", "name", "Full Name"</td>
                        </tr>
                        <tr>
                            <td><code>first_name</code> + <code>last_name</code></td>
                            <td><strong>Customer Name</strong> (combined)</td>
                            <td>"first_name" + "last_name"</td>
                        </tr>
                        <tr>
                            <td><code>email</code> or <code>email_address</code></td>
                            <td><strong>Email ID</strong></td>
                            <td>"email", "email_address", "Email"</td>
                        </tr>
                        <tr>
                            <td><code>phone</code> or <code>phone_number</code> or <code>mobile</code> or <code>contact</code></td>
                            <td><strong>Mobile Number</strong></td>
                            <td>"phone", "phone_number", "mobile", "contact", "+91XXXXXXXXXX"</td>
                        </tr>
                    </tbody>
                </table>

                <h5 class="mg_tp_20"><i class="fa fa-building text-primary"></i> Business Fields (B2B Leads)</h5>
                <table class="table table-bordered table-striped table-sm">
                    <thead>
                        <tr>
                            <th width="40%">Facebook Field Name</th>
                            <th width="30%">Maps To</th>
                            <th width="30%">Examples</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><code>company name</code> or <code>company_name</code> or <code>company</code></td>
                            <td><strong>Location</strong></td>
                            <td>"company name", "company_name", "Company Name"</td>
                        </tr>
                        <tr>
                            <td><code>your_business_type</code> or <code>business_type</code></td>
                            <td><strong>Enquiry Specification</strong></td>
                            <td>"your_business_type", "business_type", "travel_agency"</td>
                        </tr>
                        <tr>
                            <td><code>no_of_employees_in_your_company?</code> or <code>employees</code></td>
                            <td><strong>Enquiry Specification</strong></td>
                            <td>"no_of_employees_in_your_company?", "employees", "3-5_employees"</td>
                        </tr>
                    </tbody>
                </table>

                <h5 class="mg_tp_20"><i class="fa fa-plane text-success"></i> Travel Fields (Optional)</h5>
                <table class="table table-bordered table-striped table-sm">
                    <thead>
                        <tr>
                            <th width="40%">Facebook Field Name</th>
                            <th width="30%">Maps To</th>
                            <th width="30%">Examples</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><code>tour_name</code> or <code>destination</code> or <code>interested_destination</code></td>
                            <td><strong>Tour Name</strong></td>
                            <td>"tour_name", "destination", "interested_destination"</td>
                        </tr>
                        <tr>
                            <td><code>travel_date</code> or <code>departure_date</code></td>
                            <td><strong>Travel From Date</strong></td>
                            <td>"travel_date", "departure_date", "2026-03-15"</td>
                        </tr>
                        <tr>
                            <td><code>budget</code> or <code>price_range</code></td>
                            <td><strong>Budget</strong></td>
                            <td>"budget", "price_range", "50000-100000"</td>
                        </tr>
                        <tr>
                            <td><code>adults</code> or <code>number_of_adults</code> or <code>total_adult</code></td>
                            <td><strong>Total Adults</strong></td>
                            <td>"adults", "number_of_adults", "total_adult"</td>
                        </tr>
                        <tr>
                            <td><code>children</code> or <code>number_of_children</code></td>
                            <td><strong>Children Without Bed</strong></td>
                            <td>"children", "number_of_children"</td>
                        </tr>
                        <tr>
                            <td><code>message</code> or <code>comments</code> or <code>additional_information</code></td>
                            <td><strong>Enquiry Specification</strong></td>
                            <td>"message", "comments", "additional_information"</td>
                        </tr>
                    </tbody>
                </table>

                <div class="alert alert-warning mg_tp_20">
                    <i class="fa fa-exclamation-triangle"></i> <strong>Important Notes:</strong>
                    <ul style="margin-top: 10px; margin-bottom: 0;">
                        <li>Field names are <strong>case-insensitive</strong> - "Full Name" = "full name" = "FULL NAME"</li>
                        <li>Spaces and underscores are interchangeable - "full name" = "full_name"</li>
                        <li>If a field name doesn't match exactly, it will be included in the enquiry specification</li>
                        <li>Phone numbers with country codes (e.g., +91XXXXXXXXXX) are automatically parsed</li>
                        <li>At minimum, include: <strong>Name</strong>, <strong>Email</strong>, and <strong>Phone</strong> fields</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</div>

<?= end_panel() ?>

<script>
function copyToClipboard(elementId) {
    var copyText = document.getElementById(elementId);
    copyText.select();
    copyText.setSelectionRange(0, 99999); // For mobile devices
    document.execCommand("copy");
    msg_alert("Copied to clipboard!");
}

function save_facebook_config() {
    var base_url = $('#base_url').val();
    
    // Get all form data including Ad IDs
    var form_data = {
        client_token: $('#client_token').val(),
        client_name: $('#client_name').val(),
        facebook_page_id: $('#facebook_page_id').val(),
        facebook_ad_ids: $('#facebook_ad_ids').val(), // This contains comma-separated Ad IDs
        assigned_emp_id: $('#assigned_emp_id').val(),
        enquiry_type: $('#enquiry_type').val(),
        reference_id: $('#reference_id').val()
    };
    
    $.ajax({
        url: base_url + 'controller/facebook_leads/save_config.php',
        type: 'POST',
        data: form_data,
        dataType: 'json',
        success: function(response) {
            if (response.status == 'success') {
                msg_alert(response.message);
                setTimeout(function() {
                    location.reload();
                }, 1500);
            } else {
                error_msg_alert(response.message);
            }
        },
        error: function() {
            error_msg_alert('Error saving configuration');
        }
    });
}

function test_webhook() {
    var base_url = $('#base_url').val();
    var client_token = $('#client_token').val();
    
    $.ajax({
        url: base_url + 'controller/facebook_leads/test_webhook.php',
        type: 'POST',
        data: { client_token: client_token },
        dataType: 'json',
        success: function(response) {
            if (response.status == 'success') {
                msg_alert('Test webhook sent successfully! Check your enquiry list.');
            } else {
                error_msg_alert(response.message);
            }
        },
        error: function() {
            error_msg_alert('Error testing webhook');
        }
    });
}

function add_ad_id() {
    var new_ad_id = $('#new_ad_id').val().trim();
    if (!new_ad_id) {
        error_msg_alert('Please enter an Ad ID');
        return;
    }
    
    var current_ids = $('#facebook_ad_ids').val();
    var ad_ids_array = current_ids ? current_ids.split(',') : [];
    ad_ids_array = ad_ids_array.map(function(id) { return id.trim(); });
    
    if (ad_ids_array.indexOf(new_ad_id) !== -1) {
        error_msg_alert('This Ad ID already exists');
        return;
    }
    
    ad_ids_array.push(new_ad_id);
    $('#facebook_ad_ids').val(ad_ids_array.join(','));
    
    // Add to display
    var badge = '<span class="badge badge-info" style="margin: 5px; padding: 8px; font-size: 12px;">' +
                new_ad_id +
                ' <button type="button" class="btn btn-xs btn-danger" onclick="remove_ad_id(\'' + new_ad_id + '\')" style="margin-left: 5px;"><i class="fa fa-times"></i></button>' +
                '</span>';
    
    if ($('#ad_ids_list').find('p.text-muted').length > 0) {
        $('#ad_ids_list').html(badge);
    } else {
        $('#ad_ids_list').append(badge);
    }
    
    $('#new_ad_id').val('');
}

function connectFacebookPage() {
    var clientToken = $('#client_token').val();
    
    if (!clientToken) {
        error_msg_alert('Client token not found. Please save configuration first.');
        return;
    }
    
    // Central OAuth URL - Update this to your actual domain
    var centralOAuthUrl = 'https://facebook.itoursdemo.co.in/crm/controller/facebook_oauth/initiate.php?client_token=' + encodeURIComponent(clientToken);
    
    // Open in new window or redirect
    window.location.href = centralOAuthUrl;
}

function reconnectFacebookPage() {
    if (confirm('This will disconnect and reconnect your Facebook Page. Continue?')) {
        connectFacebookPage();
    }
}

function remove_ad_id(ad_id) {
    var current_ids = $('#facebook_ad_ids').val();
    var ad_ids_array = current_ids ? current_ids.split(',') : [];
    ad_ids_array = ad_ids_array.map(function(id) { return id.trim(); });
    
    var index = ad_ids_array.indexOf(ad_id);
    if (index !== -1) {
        ad_ids_array.splice(index, 1);
        $('#facebook_ad_ids').val(ad_ids_array.join(','));
        
        // Remove from display
        $('#ad_ids_list').find('span.badge').each(function() {
            if ($(this).text().indexOf(ad_id) !== -1) {
                $(this).remove();
            }
        });
        
        if (ad_ids_array.length === 0) {
            $('#ad_ids_list').html('<p class="text-muted"><small>No Ad IDs added yet. New Ad IDs will be auto-learned when leads arrive.</small></p>');
        }
    }
}
</script>

<?php
require_once('../layouts/admin_footer.php');
die;
?>

