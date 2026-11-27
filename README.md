# Customer Onboarding & Billing Data Validation

### Why I built this
When new users sign up, their profile details are stored in a CRM table while their subscription details are stored in a Billing table. Before generating monthly user reports, we need to make sure contact details are valid, duplicate signups are caught, and both tables match. I built this project using SQL and Excel to run basic data quality checks across both datasets.

### Dataset Overview
- **`crm_users.csv`**: User signup details (`user_id`, `full_name`, `email`, `phone`, `kyc_status`, `signup_date`).
- **`billing_accounts.csv`**: Subscription status (`user_id`, `plan_type`, `billing_status`, `monthly_fee`).

### Checks Performed (`validation_queries.sql`)
1. **Missing Contact Info (`IS NULL` / blank):** Flags users missing an email or phone number (`USR-104`, `USR-108`).
2. **Phone Number Length Check (`LENGTH`):** Catches phone numbers that do not have 10 digits (`USR-103` has 9 digits).
3. **Duplicate Signups (`GROUP BY` + `HAVING`):** Finds users who registered twice with the same email (`rohan.k@gmail.com` under `USR-102` and `USR-107`).
4. **Missing Billing Record (`LEFT JOIN`):** Identifies `Verified` CRM users who never got added to the billing table (`USR-106`).
5. **Status Mismatch Between Tables (`JOIN`):** Flags `USR-105`, whose `billing_status` is `Active` even though their `kyc_status` is `Rejected`.

### How to Run
1. Import `crm_users.csv` and `billing_accounts.csv` into SQLite, PostgreSQL, or MySQL.
2. Run the queries in `validation_queries.sql` to extract the flagged records, then summarize error counts in Excel using a PivotTable or `COUNTIF`.

### Tools Used
- **SQL:** `SELECT`, `WHERE`, `LENGTH`, `GROUP BY`, `HAVING`, `LEFT JOIN`, `JOIN`
- **MS Excel:** `COUNTIF` and PivotTable summary
