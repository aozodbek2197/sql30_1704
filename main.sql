-- 1-mashq
WITH all_numbers AS (
    SELECT 1 AS num
    UNION ALL
    SELECT num + 1 FROM all_numbers WHERE num < 100
)
SELECT num
FROM all_numbers
WHERE num NOT IN (SELECT number_column FROM your_table)
  AND num <= (SELECT MAX(number_column) FROM your_table);
-- 2-mashq
SELECT 
    SUM(GREATEST(0, LEAST(end1, end2) - GREATEST(start1, start2))) AS total_overlap
FROM intervals i1
JOIN intervals i2 ON i1.id < i2.id;
