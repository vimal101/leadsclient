-- Create facebook_webhook_logs table for tracking webhook activity
CREATE TABLE IF NOT EXISTS `facebook_webhook_logs` (
  `log_id` INT(11) AUTO_INCREMENT PRIMARY KEY,
  `received_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
  `client_token` VARCHAR(255) DEFAULT NULL,
  `leadgen_id` VARCHAR(255) DEFAULT NULL,
  `ad_id` VARCHAR(255) DEFAULT NULL,
  `form_id` VARCHAR(255) DEFAULT NULL,
  `status` VARCHAR(50) DEFAULT 'received',
  `enquiry_id` INT(11) DEFAULT NULL,
  `error_message` TEXT DEFAULT NULL,
  `payload_data` TEXT DEFAULT NULL,
  `ip_address` VARCHAR(45) DEFAULT NULL,
  `user_agent` TEXT DEFAULT NULL,
  INDEX `idx_received_at` (`received_at`),
  INDEX `idx_client_token` (`client_token`),
  INDEX `idx_leadgen_id` (`leadgen_id`),
  INDEX `idx_status` (`status`),
  INDEX `idx_enquiry_id` (`enquiry_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

ALTER TABLE `enquiry_master` ADD `tour_name` TEXT NULL DEFAULT NULL AFTER `form_id`;

ALTER TABLE `enquiry_master` ADD `services` TEXT NULL DEFAULT NULL AFTER `tour_name`;
ALTER TABLE `enquiry_master` ADD `sales_person` VARCHAR(255) NULL DEFAULT NULL AFTER `services`, ADD `backoffice_person` VARCHAR(255) NULL DEFAULT NULL AFTER `sales_person`, ADD `customer_id` INT NULL DEFAULT NULL AFTER `backoffice_person`;