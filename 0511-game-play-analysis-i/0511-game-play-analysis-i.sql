# Write your MySQL query statement below
select distinct player_id,min(event_date) as "first_login"
from Activity
group By player_id
