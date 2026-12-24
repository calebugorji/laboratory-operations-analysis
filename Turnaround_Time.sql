
SELECT
    specimen_id,
    test_group,
    collection_site,
    priority,
    received_at,
    verified_at,

    ROUND(
        (EXTRACT(EPOCH FROM (verified_at - received_at)) / 60)::numeric,
        2
    ) AS turnaround_time_minutes

FROM lab_specimens
WHERE final_status = 'Verified';

SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_turnaround_time_minutes
FROM lab_specimens
WHERE final_status = 'Verified';

SELECT
    test_group,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_turnaround_time_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY test_group
ORDER BY avg_turnaround_time_minutes DESC
LIMIT 1;

SELECT
    test_group,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_turnaround_time_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY test_group
ORDER BY avg_turnaround_time_minutes ASC
LIMIT 1;

SELECT
    test_group,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_turnaround_time_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY test_group
ORDER BY avg_turnaround_time_minutes DESC;

SELECT
    collection_site,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_tat_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY collection_site
ORDER BY avg_tat_minutes DESC
LIMIT 1;

SELECT
    collection_site,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_tat_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY collection_site
ORDER BY avg_tat_minutes ASC
LIMIT 1;

SELECT
    shift,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_tat_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY shift
ORDER BY avg_tat_minutes DESC
LIMIT 1;

SELECT
    shift,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_tat_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
GROUP BY shift
ORDER BY avg_tat_minutes ASC
LIMIT 1;

SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_urgent_tat_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
  AND priority = 'Urgent';

SELECT
    ROUND(
        AVG(EXTRACT(EPOCH FROM (verified_at - received_at)) / 60),
        2
    ) AS avg_routine_tat_minutes
FROM lab_specimens
WHERE final_status = 'Verified'
  AND priority = 'Routine'; 