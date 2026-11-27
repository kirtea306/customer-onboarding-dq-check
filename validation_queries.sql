-- Data quality checks comparing crm_users and billing_accounts

-- 1. Check for missing email or phone number
SELECT user_id, full_name, email, phone
FROM crm_users
WHERE email IS NULL OR email = ''
   OR phone IS NULL OR phone = '';

-- 2. Check for invalid phone numbers (not equal to 10 digits)
SELECT user_id, full_name, phone
FROM crm_users
WHERE phone IS NOT NULL 
  AND phone <> '' 
  AND LENGTH(phone) <> 10;

-- 3. Find duplicate user signups with the same email
SELECT email, COUNT(*) AS signup_count
FROM crm_users
GROUP BY email
HAVING COUNT(*) > 1;

-- 4. Find Verified users in CRM who are missing in the Billing table
SELECT c.user_id, c.full_name, c.kyc_status
FROM crm_users c
LEFT JOIN billing_accounts b 
    ON c.user_id = b.user_id
WHERE c.kyc_status = 'Verified' 
  AND b.user_id IS NULL;

-- 5. Business rule mismatch: Active billing account even though KYC was Rejected
SELECT c.user_id, c.full_name, c.kyc_status, b.billing_status
FROM crm_users c
JOIN billing_accounts b 
    ON c.user_id = b.user_id
WHERE c.kyc_status = 'Rejected' 
  AND b.billing_status = 'Active';
