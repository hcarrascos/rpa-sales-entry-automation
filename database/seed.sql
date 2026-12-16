-- 1. Job owners — run once
INSERT INTO production.job_owners (owner_name)
VALUES
    ('Emma Collins'),
    ('Liam Parker'),
    ('Olivia Bennett'),
    ('Noah Mitchell'),
    ('Amelia Foster'),
    ('Lucas Hayes'),
    ('Sophie Reed');

-- 2. Customers — run once
INSERT INTO production.customers (customer_name)
VALUES
    ('Demo Northbridge'),
    ('Demo Westhaven'),
    ('Demo Oakfield'),
    ('Demo Silverbrook'),
    ('Demo Eastvale');

-- 3. Processes — run once
INSERT INTO production.processes (process_name, description)
VALUES
    ('Process 1', 'Initial preparation stage'),
    ('Process 2', 'Primary processing stage'),
    ('Process 3', 'Finishing stage'),
    ('Process 4', 'Final inspection stage');

-- 4. Jobs — run once
WITH job_data (job_number, owner_name, customer_name, delivery_date) AS (
    VALUES
        ('1001', 'Emma Collins',   'Demo Northbridge', '2027-01-11'),
        ('1002', 'Liam Parker',    'Demo Westhaven',   '2027-01-12'),
        ('1003', 'Olivia Bennett', 'Demo Oakfield',    '2027-01-13'),
        ('1004', 'Noah Mitchell',  'Demo Silverbrook', '2027-01-14'),
        ('1005', 'Amelia Foster',  'Demo Eastvale',    '2027-01-15'),
        ('1006', 'Lucas Hayes',    'Demo Northbridge', '2027-01-18'),
        ('1007', 'Sophie Reed',    'Demo Westhaven',   '2027-01-19'),
        ('1008', 'Emma Collins',   'Demo Oakfield',    '2027-01-20'),
        ('1009', 'Liam Parker',    'Demo Silverbrook', '2027-01-21'),
        ('1010', 'Olivia Bennett', 'Demo Eastvale',    '2027-01-22')
)
INSERT INTO production.jobs (
    job_number, job_owner_id, customer_id, delivery_date
)
SELECT
    d.job_number,
    o.job_owner_id,
    c.customer_id,
    d.delivery_date::DATE
FROM job_data AS d
JOIN production.job_owners AS o ON o.owner_name = d.owner_name
JOIN production.customers AS c ON c.customer_name = d.customer_name
RETURNING job_number, job_owner_id, customer_id, delivery_date;




-- 5. Job items — run once
WITH job_sizes (job_number, item_count) AS (
    VALUES
        ('1001', 3),
        ('1002', 8),
        ('1003', 15),
        ('1004', 25),
        ('1005', 50),
        ('1006', 75),
        ('1007', 100),
        ('1008', 12),
        ('1009', 30),
        ('1010', 200)
)
INSERT INTO production.job_items (
    job_number, item_code, quantity, unit_price
)
SELECT
    s.job_number,
    CASE
        WHEN n.item_number % 3 = 0 THEN 'PNL-'
        WHEN n.item_number % 3 = 1 THEN 'BRK-'
        ELSE 'SUP-'
    END || LPAD(n.item_number::TEXT, 4, '0'),
    1 + (n.item_number * 3) % 20,
    (
        12.50
        + (s.job_number::INTEGER - 1000) * 2
        + n.item_number * 0.75
    )::NUMERIC(12, 2)
FROM job_sizes AS s
CROSS JOIN LATERAL
    generate_series(1, s.item_count) AS n(item_number);


-- 6. Item processes — run once
INSERT INTO production.job_item_processes (
    job_number, item_code, process_id
)
SELECT
    i.job_number,
    i.item_code,
    p.process_id
FROM production.job_items AS i
CROSS JOIN production.processes AS p
WHERE i.job_number BETWEEN '1001' AND '1010'
  AND (
      p.process_name = 'Process 1'
      OR (
          p.process_name = 'Process 2'
          AND RIGHT(i.item_code, 4)::INTEGER % 2 = 0
      )
      OR (
          p.process_name = 'Process 3'
          AND RIGHT(i.item_code, 4)::INTEGER % 3 = 0
      )
      OR p.process_name = 'Process 4'
  );
