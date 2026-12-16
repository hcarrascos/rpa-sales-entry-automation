-- 1. Job header
SELECT
    j.job_number,
    o.owner_name AS job_owner,
    c.customer_name,
    j.delivery_date,
    COALESCE(SUM(i.quantity * i.unit_price), 0) AS total_price
FROM production.jobs AS j
JOIN production.job_owners AS o
    ON o.job_owner_id = j.job_owner_id
JOIN production.customers AS c
    ON c.customer_id = j.customer_id
LEFT JOIN production.job_items AS i
    ON i.job_number = j.job_number
WHERE j.job_number = '1001'
GROUP BY
    j.job_number,
    o.owner_name,
    c.customer_name,
    j.delivery_date;


-- 2. Job items and processes
SELECT
    i.item_code,
    i.quantity,
    i.unit_price,
    i.quantity * i.unit_price AS line_total,
    STRING_AGG(
        p.process_name, ', ' ORDER BY p.process_name
    ) AS processes
FROM production.job_items AS i
LEFT JOIN production.job_item_processes AS ip
    ON ip.job_number = i.job_number
    AND ip.item_code = i.item_code
LEFT JOIN production.processes AS p
    ON p.process_id = ip.process_id
WHERE i.job_number = '1001'
GROUP BY
    i.job_number,
    i.item_code,
    i.quantity,
    i.unit_price
ORDER BY i.item_code;