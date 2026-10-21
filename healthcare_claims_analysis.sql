-- Healthcare Claims Analysis - SQL
-- Portfolio Practice Project
-- Dataset: Fully synthetic healthcare claims data
-- Purpose: Demonstrate exposure to core SQL concepts used in data analysis.

-- 1. View sample claims
SELECT *
FROM claims
LIMIT 10;

-- 2. Filter denied claims
SELECT *
FROM claims
WHERE claim_status = 'Denied';

-- 3. Count claims by status
SELECT
    claim_status,
    COUNT(*) AS claim_count
FROM claims
GROUP BY claim_status;

-- 4. Total billed and paid by payer
SELECT
    payer,
    ROUND(SUM(billed_amount), 2) AS total_billed,
    ROUND(SUM(paid_amount), 2) AS total_paid
FROM claims
GROUP BY payer
ORDER BY total_billed DESC;

-- 5. Denials by reason
SELECT
    denial_reason,
    COUNT(*) AS denial_count
FROM claims
WHERE claim_status = 'Denied'
GROUP BY denial_reason
ORDER BY denial_count DESC;

-- 6. Join claims to provider information
SELECT
    c.claim_id,
    c.provider_id,
    p.provider_name,
    p.specialty,
    c.claim_status
FROM claims AS c
JOIN providers AS p
    ON c.provider_id = p.provider_id
LIMIT 10;

-- 7. Join claims to CPT descriptions
SELECT
    c.claim_id,
    c.cpt_code,
    cp.cpt_description,
    cp.category,
    c.billed_amount
FROM claims AS c
JOIN cpt_codes AS cp
    ON c.cpt_code = cp.cpt_code
LIMIT 10;

-- 8. Calculate outstanding balance and payment category
SELECT
    claim_id,
    allowed_amount,
    paid_amount,
    ROUND(allowed_amount - paid_amount, 2) AS outstanding_balance,
    CASE
        WHEN paid_amount = allowed_amount THEN 'Fully Paid'
        WHEN paid_amount = 0 THEN 'No Payment'
        ELSE 'Partial Payment'
    END AS payment_category
FROM claims
LIMIT 10;

-- 9. Average processing time by provider specialty
SELECT
    p.specialty,
    ROUND(
        AVG(julianday(c.processed_date) - julianday(c.submission_date)),
        2
    ) AS avg_days_to_process
FROM claims AS c
JOIN providers AS p
    ON c.provider_id = p.provider_id
WHERE c.processed_date IS NOT NULL
GROUP BY p.specialty
ORDER BY avg_days_to_process DESC;

-- 10. Filter grouped results with HAVING
SELECT
    payer,
    COUNT(*) AS claim_count,
    ROUND(AVG(allowed_amount - paid_amount), 2) AS avg_outstanding_balance
FROM claims
GROUP BY payer
HAVING AVG(allowed_amount - paid_amount) > 300
ORDER BY avg_outstanding_balance DESC;

-- 11. CTE: payer payment rate
WITH payer_summary AS (
    SELECT
        payer,
        SUM(billed_amount) AS total_billed,
        SUM(paid_amount) AS total_paid
    FROM claims
    GROUP BY payer
)
SELECT
    payer,
    ROUND(total_billed, 2) AS total_billed,
    ROUND(total_paid, 2) AS total_paid,
    ROUND((total_paid / total_billed) * 100, 2) AS payment_rate_percent
FROM payer_summary
ORDER BY payment_rate_percent DESC;

-- 12. Subquery: claims billed above the overall average
SELECT
    claim_id,
    payer,
    billed_amount
FROM claims
WHERE billed_amount > (
    SELECT AVG(billed_amount)
    FROM claims
)
ORDER BY billed_amount DESC;

-- 13. Window function: rank billed claims within each payer
SELECT
    claim_id,
    payer,
    billed_amount,
    RANK() OVER (
        PARTITION BY payer
        ORDER BY billed_amount DESC
    ) AS billed_rank_within_payer
FROM claims
ORDER BY payer, billed_rank_within_payer;
