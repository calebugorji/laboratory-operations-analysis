SELECT COUNT(*) AS rejected_specimens
FROM lab_specimens
WHERE final_status = 'Rejected';  

SELECT
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM lab_specimens),
        2
    ) AS rejection_percentage
FROM lab_specimens
WHERE final_status = 'Rejected';

SELECT
    rejection_reason,
    COUNT(*) AS rejection_count
FROM lab_specimens
WHERE final_status = 'Rejected'
  AND rejection_reason IS NOT NULL
GROUP BY rejection_reason
ORDER BY rejection_count DESC
LIMIT 1;

SELECT
    collection_site,
    COUNT(*) AS rejected_count
FROM lab_specimens
WHERE final_status = 'Rejected'
GROUP BY collection_site
ORDER BY rejected_count DESC
LIMIT 1;

SELECT
    test_group,
    COUNT(*) AS rejected_count
FROM lab_specimens
WHERE final_status = 'Rejected'
GROUP BY test_group
ORDER BY rejected_count DESC
LIMIT 1;

SELECT
    collection_site,
    COUNT(*) AS total_specimens,
    SUM(CASE
            WHEN final_status = 'Rejected' THEN 1
            ELSE 0
        END) AS rejected_specimens,
    ROUND(
        100.0 * SUM(CASE
                        WHEN final_status = 'Rejected' THEN 1
                        ELSE 0
                    END) / COUNT(*),
        2
    ) AS rejection_percentage
FROM lab_specimens
GROUP BY collection_site
ORDER BY rejection_percentage DESC;

SELECT
    test_group,
    COUNT(*) AS total_specimens,
    SUM(CASE
            WHEN final_status = 'Rejected' THEN 1
            ELSE 0
        END) AS rejected_specimens,
    ROUND(
        100.0 * SUM(CASE
                        WHEN final_status = 'Rejected' THEN 1
                        ELSE 0
                    END) / COUNT(*),
        2
    ) AS rejection_percentage
FROM lab_specimens
GROUP BY test_group
ORDER BY rejection_percentage DESC;

SELECT
    rejection_reason,
    COUNT(*) AS rejection_count
FROM lab_specimens
WHERE final_status = 'Rejected'
GROUP BY rejection_reason
ORDER BY rejection_count DESC;


WITH rejection_counts AS (
    SELECT
        collection_site,
        rejection_reason,
        COUNT(*) AS rejection_count,
        RANK() OVER (
            PARTITION BY collection_site
            ORDER BY COUNT(*) DESC
        ) AS rnk
    FROM lab_specimens
    WHERE final_status = 'Rejected'
      AND rejection_reason IS NOT NULL
    GROUP BY collection_site, rejection_reason
)
SELECT
    collection_site,
    rejection_reason,
    rejection_count
FROM rejection_counts
WHERE rnk = 1
ORDER BY collection_site;

SELECT
    collection_site,
    rejection_reason,
    COUNT(*) AS rejection_countSELECT
    DATE(received_at) AS specimen_date,
    COUNT(*) AS rejected_specimens
FROM lab_specimens
WHERE final_status = 'Rejected'
GROUP BY DATE(received_at)
ORDER BY rejected_specimens DESC
LIMIT 1;
FROM lab_specimens
WHERE final_status = 'Rejected'
GROUP BY collection_site, rejection_reason
ORDER BY collection_site, rejection_count DESC;

SELECT
    DATE(received_at) AS specimen_date,
    COUNT(*) AS rejected_specimens
FROM lab_specimens
WHERE final_status = 'Rejected'
GROUP BY DATE(received_at)
ORDER BY rejected_specimens DESC
LIMIT 1;

SELECT
    DATE(received_at) AS specimen_date,
    COUNT(*) AS rejected_specimens
FROM lab_specimens
WHERE final_status = 'Rejected'
GROUP BY DATE(received_at)
ORDER BY rejected_specimens ASC
LIMIT 1;

SELECT
    DATE(received_at) AS specimen_date,
    ROUND(
        100.0 * SUM(CASE WHEN final_status = 'Rejected' THEN 1 ELSE 0 END)
        / COUNT(*),
        2
    ) AS rejection_rate_percent
FROM lab_specimens
GROUP BY DATE(received_at)
ORDER BY rejection_rate_percent DESC;

WITH daily_rates AS (
    SELECT
        DATE(received_at) AS specimen_date,
        ROUND(
            100.0 * SUM(
                CASE
                    WHEN final_status = 'Rejected' THEN 1
                    ELSE 0
                END
            ) / COUNT(*),
            2
        ) AS rejection_rate_percent
    FROM lab_specimens
    GROUP BY DATE(received_at)
)
SELECT *
FROM daily_rates
WHERE rejection_rate_percent > (
    SELECT AVG(rejection_rate_percent)
    FROM daily_rates
)
ORDER BY rejection_rate_percent DESC;

SELECT
    DATE(received_at) AS specimen_date,
    COUNT(*) AS total_specimens,
    COUNT(*) FILTER (
        WHERE final_status = 'Rejected'
    ) AS rejected_specimens,
    COUNT(*) FILTER (
        WHERE final_status = 'Verified'
    ) AS verified_specimens,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE final_status = 'Rejected'
        ) / COUNT(*),
        2
    ) AS rejection_rate
FROM lab_specimens
GROUP BY DATE(received_at)
ORDER BY specimen_date;
