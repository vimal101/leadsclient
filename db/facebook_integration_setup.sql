-- Facebook Integration Setup Table
-- Run this SQL to create the necessary table for Facebook integration

CREATE TABLE IF NOT EXISTS `facebook_client_config` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_token` varchar(255) NOT NULL,
  `client_name` varchar(255) NOT NULL,
  `facebook_page_id` varchar(255) DEFAULT NULL,
  `facebook_ad_ids` text DEFAULT NULL,
  `webhook_url` varchar(500) NOT NULL,
  `webhook_secret` varchar(255) NOT NULL,
  `assigned_emp_id` int(11) DEFAULT 1,
  `enquiry_type` varchar(100) DEFAULT 'Package Booking',
  `reference_id` int(11) DEFAULT NULL,
  `active_flag` varchar(20) DEFAULT 'Active',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `client_token` (`client_token`),
  KEY `facebook_page_id` (`facebook_page_id`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- Add source field to enquiry_master to track Facebook leads
ALTER TABLE `enquiry_master` 
ADD COLUMN IF NOT EXISTS `source` varchar(100) DEFAULT NULL COMMENT 'Source of enquiry (Facebook, Website, etc)',
ADD COLUMN IF NOT EXISTS `facebook_lead_id` varchar(255) DEFAULT NULL COMMENT 'Facebook Lead ID',
ADD COLUMN IF NOT EXISTS `facebook_ad_id` varchar(255) DEFAULT NULL COMMENT 'Facebook Ad ID',
ADD COLUMN IF NOT EXISTS `facebook_form_id` varchar(255) DEFAULT NULL COMMENT 'Facebook Form ID';

-- Create index for faster lookups
CREATE INDEX IF NOT EXISTS `idx_facebook_lead_id` ON `enquiry_master` (`facebook_lead_id`);
CREATE INDEX IF NOT EXISTS `idx_source` ON `enquiry_master` (`source`);

















