-- Add OAuth columns to facebook_client_config table
-- Run this in the client database

ALTER TABLE `facebook_client_config` 
ADD COLUMN IF NOT EXISTS `facebook_page_access_token` TEXT DEFAULT NULL COMMENT 'Page Access Token from OAuth',
ADD COLUMN IF NOT EXISTS `facebook_page_name` VARCHAR(255) DEFAULT NULL COMMENT 'Facebook Page Name',
ADD COLUMN IF NOT EXISTS `oauth_connected_at` DATETIME DEFAULT NULL COMMENT 'When OAuth connection was made';
















