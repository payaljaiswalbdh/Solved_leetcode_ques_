# Write your MySQL query statement below
SELECT 
    id,
    CASE    WHEN p_id IS NULL THEN 'Root'
            WHEN id in (select p_id from tree)  THEN 'Inner'
            else 'Leaf'
            end as type
    from Tree