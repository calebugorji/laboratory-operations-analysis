
select count( distinct specimen_id) as total_specimen
from lab_specimens;

SELECT COUNT(*) AS duplicate_specimen_ids
FROM (
    SELECT specimen_id
    FROM lab_specimens
    GROUP BY specimen_id
    HAVING COUNT(*) > 1
) ;

SELECT DISTINCT test_group
FROM lab_specimens
ORDER BY test_group;

SELECT DISTINCT final_status
FROM lab_specimens
ORDER BY final_status;

SELECT
    COUNT(*) FILTER (
        WHERE specimen_id IS NULL OR TRIM(specimen_id) = ''
    ) AS missing_specimen_id,

    COUNT(*) FILTER (
        WHERE collection_site IS NULL OR TRIM(collection_site) = ''
    ) AS missing_collection_site,

    COUNT(*) FILTER (
        WHERE test_group IS NULL OR TRIM(test_group) = ''
    ) AS missing_test_group,

    COUNT(*) FILTER (
        WHERE received_at IS NULL
    ) AS missing_received_at,

    COUNT(*) FILTER (
        WHERE final_status IS NULL OR TRIM(final_status) = ''
    ) AS missing_final_status

FROM lab_specimens;



SELECT
    SUM(
        CASE
            WHEN final_status = 'Verified'
             AND verified_at IS NULL
            THEN 1 ELSE 0
        END
    ) AS verified_missing_timestamp,

    SUM(
        CASE
            WHEN final_status IN ('Rejected', 'Pending')
             AND verified_at IS NOT NULL
            THEN 1 ELSE 0
        END
    ) AS non_verified_with_timestamp
FROM lab_specimens;
