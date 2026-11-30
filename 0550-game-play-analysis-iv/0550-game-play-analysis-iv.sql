# Write your MySQL query statement below
Select round(count(a.player_id)/
(select count(distinct player_id)
from activity),2) as  fraction
from activity a
join (
    -- Find first login of each player
    SELECT player_id, MIN(event_date) AS first_login
    FROM Activity
    GROUP BY player_id
) f
ON a.player_id = f.player_id

-- Check if player returned the next day
WHERE DATEDIFF(a.event_date, f.first_login) = 1;