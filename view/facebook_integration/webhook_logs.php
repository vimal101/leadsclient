<?php
include "../../model/model.php";
require_once('../layouts/admin_header.php');

$role = $_SESSION['role'];
if ($role != 'Admin' && $role != 'Branch Admin') {
    header('Location: ' . BASE_URL);
    exit;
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

// Get filter parameters
$status_filter = $_GET['status'] ?? '';
$date_from = $_GET['date_from'] ?? date('Y-m-d', strtotime('-7 days'));
$date_to = $_GET['date_to'] ?? date('Y-m-d');

// Build query
$where_conditions = ["DATE(received_at) BETWEEN '$date_from' AND '$date_to'"];
if ($status_filter) {
    $where_conditions[] = "status = '$status_filter'";
}
$where_clause = implode(' AND ', $where_conditions);

// Get logs
$sq_logs = mysqlQuery("SELECT * FROM facebook_webhook_logs WHERE $where_clause ORDER BY received_at DESC LIMIT 100");

// Get statistics
$sq_stats = mysqlQuery("SELECT 
    status,
    COUNT(*) as count,
    COUNT(DISTINCT leadgen_id) as unique_leads
    FROM facebook_webhook_logs 
    WHERE DATE(received_at) BETWEEN '$date_from' AND '$date_to'
    GROUP BY status");
$stats = [];
while ($row = mysqli_fetch_assoc($sq_stats)) {
    $stats[$row['status']] = $row;
}

// Get total counts
$sq_total = mysqli_fetch_assoc(mysqlQuery("SELECT 
    COUNT(*) as total,
    COUNT(DISTINCT leadgen_id) as total_leads,
    COUNT(CASE WHEN status = 'success' THEN 1 END) as successful,
    COUNT(CASE WHEN status = 'error' THEN 1 END) as errors,
    COUNT(CASE WHEN status = 'duplicate' THEN 1 END) as duplicates
    FROM facebook_webhook_logs 
    WHERE DATE(received_at) BETWEEN '$date_from' AND '$date_to'"));
?>
<?= begin_panel('Facebook Webhook Logs & Monitoring', 39) ?>

<div class="row">
    <div class="col-md-12">
        <div class="alert alert-info">
            <i class="fa fa-info-circle"></i> 
            <strong>Monitoring Dashboard:</strong> View all incoming webhooks, leads, and system activity in real-time.
        </div>
    </div>
</div>

<!-- Statistics Cards -->
<div class="row mg_bt_20">
    <div class="col-md-3">
        <div class="panel panel-primary">
            <div class="panel-body text-center">
                <h3><?= $sq_total['total'] ?? 0 ?></h3>
                <p class="text-muted">Total Webhooks</p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="panel panel-success">
            <div class="panel-body text-center">
                <h3><?= $sq_total['successful'] ?? 0 ?></h3>
                <p class="text-muted">Successful Leads</p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="panel panel-warning">
            <div class="panel-body text-center">
                <h3><?= $sq_total['duplicates'] ?? 0 ?></h3>
                <p class="text-muted">Duplicates</p>
            </div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="panel panel-danger">
            <div class="panel-body text-center">
                <h3><?= $sq_total['errors'] ?? 0 ?></h3>
                <p class="text-muted">Errors</p>
            </div>
        </div>
    </div>
</div>

<!-- Filters -->
<div class="row mg_bt_20">
    <div class="col-md-12">
        <div class="panel panel-default">
            <div class="panel-heading">
                <h4><i class="fa fa-filter"></i> Filters</h4>
            </div>
            <div class="panel-body">
                <form method="GET" class="form-inline">
                    <div class="form-group">
                        <label>Date From:</label>
                        <input type="date" name="date_from" class="form-control" value="<?= $date_from ?>">
                    </div>
                    <div class="form-group mg_lft_10">
                        <label>Date To:</label>
                        <input type="date" name="date_to" class="form-control" value="<?= $date_to ?>">
                    </div>
                    <div class="form-group mg_lft_10">
                        <label>Status:</label>
                        <select name="status" class="form-control">
                            <option value="">All</option>
                            <option value="received" <?= $status_filter == 'received' ? 'selected' : '' ?>>Received</option>
                            <option value="success" <?= $status_filter == 'success' ? 'selected' : '' ?>>Success</option>
                            <option value="duplicate" <?= $status_filter == 'duplicate' ? 'selected' : '' ?>>Duplicate</option>
                            <option value="error" <?= $status_filter == 'error' ? 'selected' : '' ?>>Error</option>
                        </select>
                    </div>
                    <div class="form-group mg_lft_10">
                        <button type="submit" class="btn btn-primary">
                            <i class="fa fa-search"></i> Filter
                        </button>
                        <a href="webhook_logs.php" class="btn btn-default">
                            <i class="fa fa-refresh"></i> Reset
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<!-- Logs Table -->
<div class="row">
    <div class="col-md-12">
        <div class="panel panel-default">
            <div class="panel-heading">
                <h4><i class="fa fa-list"></i> Webhook Logs (Last 100)</h4>
            </div>
            <div class="panel-body">
                <div class="table-responsive">
                    <table class="table table-bordered table-striped table-hover" id="logs_table">
                        <thead>
                            <tr>
                                <th>Time</th>
                                <th>Status</th>
                                <th>Lead ID</th>
                                <th>Ad ID</th>
                                <th>Enquiry ID</th>
                                <th>Error</th>
                                <th>IP Address</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php if (mysqli_num_rows($sq_logs) > 0): ?>
                                <?php while ($log = mysqli_fetch_assoc($sq_logs)): ?>
                                    <tr>
                                        <td><?= date('Y-m-d H:i:s', strtotime($log['received_at'])) ?></td>
                                        <td>
                                            <?php
                                            $status_class = 'default';
                                            if ($log['status'] == 'success') $status_class = 'success';
                                            elseif ($log['status'] == 'error') $status_class = 'danger';
                                            elseif ($log['status'] == 'duplicate') $status_class = 'warning';
                                            ?>
                                            <span class="label label-<?= $status_class ?>">
                                                <?= ucfirst($log['status']) ?>
                                            </span>
                                        </td>
                                        <td>
                                            <code><?= htmlspecialchars($log['leadgen_id'] ?: 'N/A') ?></code>
                                        </td>
                                        <td>
                                            <code><?= htmlspecialchars($log['ad_id'] ?: 'N/A') ?></code>
                                        </td>
                                        <td>
                                            <?php if ($log['enquiry_id']): ?>
                                                <a href="../attractions_offers_enquiry/index.php?enquiry_id=<?= $log['enquiry_id'] ?>" 
                                                   target="_blank" class="btn btn-xs btn-info">
                                                    <?= $log['enquiry_id'] ?>
                                                </a>
                                            <?php else: ?>
                                                <span class="text-muted">-</span>
                                            <?php endif; ?>
                                        </td>
                                        <td>
                                            <?php if ($log['error_message']): ?>
                                                <span class="text-danger" title="<?= htmlspecialchars($log['error_message']) ?>">
                                                    <?= htmlspecialchars(substr($log['error_message'], 0, 50)) ?>
                                                    <?= strlen($log['error_message']) > 50 ? '...' : '' ?>
                                                </span>
                                            <?php else: ?>
                                                <span class="text-muted">-</span>
                                            <?php endif; ?>
                                        </td>
                                        <td><?= htmlspecialchars($log['ip_address']) ?></td>
                                        <td>
                                            <button type="button" class="btn btn-xs btn-info" 
                                                    onclick="viewPayload(<?= $log['log_id'] ?>)">
                                                <i class="fa fa-eye"></i> View
                                            </button>
                                        </td>
                                    </tr>
                                <?php endwhile; ?>
                            <?php else: ?>
                                <tr>
                                    <td colspan="8" class="text-center text-muted">
                                        No logs found for the selected period.
                                    </td>
                                </tr>
                            <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Payload Modal -->
<div class="modal fade" id="payloadModal" tabindex="-1" role="dialog">
    <div class="modal-dialog modal-lg" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <button type="button" class="close" data-dismiss="modal">&times;</button>
                <h4 class="modal-title">Webhook Payload Details</h4>
            </div>
            <div class="modal-body">
                <pre id="payloadContent" style="max-height: 500px; overflow-y: auto;"></pre>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-default" data-dismiss="modal">Close</button>
            </div>
        </div>
    </div>
</div>

<script>
function viewPayload(logId) {
    $.ajax({
        url: '<?= BASE_URL ?>controller/facebook_leads/get_log_payload.php',
        type: 'GET',
        data: { log_id: logId },
        dataType: 'json',
        success: function(response) {
            if (response.status == 'success') {
                var payload = JSON.parse(response.payload_data);
                $('#payloadContent').text(JSON.stringify(payload, null, 2));
                $('#payloadModal').modal('show');
            } else {
                error_msg_alert(response.message);
            }
        },
        error: function() {
            error_msg_alert('Error loading payload');
        }
    });
}

// Auto-refresh every 30 seconds
setInterval(function() {
    if (document.visibilityState === 'visible') {
        location.reload();
    }
}, 30000);
</script>

<?= end_panel() ?>

<?php
require_once('../layouts/admin_footer.php');
die;
?>

