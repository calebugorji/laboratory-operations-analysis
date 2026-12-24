SELECT
    specimen_id,
    test_group,
    collection_site,
    shift,
    priority,
    received_at,
    verified_at,
    ROUND(
        (EXTRACT(EPOCH FROM (verified_at - received_at)) / 3600)::numeric,
        2
    ) AS turnaround_time_hours
FROM lab_specimens
WHERE final_status = 'Verified'
  AND verified_at - received_at > INTERVAL '6 hours'
ORDER BY turnaround_time_hours DESC;

SELECT
    COUNT(*) AS specimens_over_6_hours
FROM lab_specimens
WHERE final_status = 'Verified'
  AND verified_at - received_at > INTERVAL '6 hours';

  SELECT
    test_group,
    COUNT(*) AS specimens_over_6_hours
FROM lab_specimens
WHERE final_status = 'Verified'
  AND verified_at - received_at > INTERVAL '6 hours'
GROUP BY test_group
ORDER BY specimens_over_6_hours DESC;

SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN verified_at - received_at > INTERVAL '6 hours'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS percentage_over_6_hours
FROM lab_specimens
WHERE final_status = 'Verified';

SELECT
    COUNT(*) AS urgent_specimens_over_6_hours
FROM lab_specimens
WHERE final_status = 'Verified'
  AND priority = 'Urgent'
  AND verified_at - received_at > INTERVAL '6 hours';

SELECT
    COUNT(*) AS routine_specimens_over_6_hours
FROM lab_specimens
WHERE final_status = 'Verified'
  AND priority = 'Routine'
  AND verified_at - received_at > INTERVAL '6 hours';

SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN verified_at - received_at > INTERVAL '6 hours'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS urgent_delay_percentage
FROM lab_specimens
WHERE final_status = 'Verified'
  AND priority = 'Urgent';

SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN verified_at - received_at > INTERVAL '6 hours'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS routine_delay_percentage
FROM lab_specimens
WHERE final_status = 'Verified'
  AND priority = 'Routine';

SELECT
    priority,
    COUNT(*) AS total_verified_specimens,
    SUM(
        CASE
            WHEN verified_at - received_at > INTERVAL '6 hours'
            THEN 1
            ELSE 0
        END
    ) AS delayed_specimens,
    ROUND(
        100.0 * SUM(
            CASE
                WHEN verified_at - received_at > INTERVAL '6 hours'
                THEN 1
                ELSE 0
            END
        ) / COUNT(*),
        2
    ) AS delay_rate_percent
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY priority
ORDER BY delay_rate_percent DESC;
