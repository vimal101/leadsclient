-- Add Facebook Integration menu item to sidebar
-- This adds a menu item for Admin and Branch Admin roles

-- Get max ID for new entries
SET @max_id = (SELECT COALESCE(MAX(id), 0) FROM user_assigned_roles);

-- Use a high rank number to ensure it appears at the end
SET @new_rank = '999';
SET @new_priority = '1';

-- Add menu item for Admin (role_id = 1)
INSERT INTO user_assigned_roles (
    id,
    role_id, 
    `rank`, 
    `name`, 
    `link`, 
    priority, 
    description, 
    icon,
    title
) 
SELECT 
    @max_id + 1,
    1, -- Admin role
    @new_rank,
    'Facebook Integration',
    'facebook_integration/index.php',
    @new_priority,
    'Configure Facebook Leads Integration',
    'fa fa-facebook',
    'Facebook Leads Integration'
WHERE NOT EXISTS (
    SELECT 1 FROM user_assigned_roles 
    WHERE role_id = 1 AND link = 'facebook_integration/index.php'
);

-- Add menu item for Branch Admin (role_id = 5)
INSERT INTO user_assigned_roles (
    id,
    role_id, 
    `rank`, 
    `name`, 
    `link`, 
    priority, 
    description, 
    icon,
    title
) 
SELECT 
    @max_id + 2,
    5, -- Branch Admin role
    @new_rank,
    'Facebook Integration',
    'facebook_integration/index.php',
    @new_priority,
    'Configure Facebook Leads Integration',
    'fa fa-facebook',
    'Facebook Leads Integration'
WHERE NOT EXISTS (
    SELECT 1 FROM user_assigned_roles 
    WHERE role_id = 5 AND link = 'facebook_integration/index.php'
);
