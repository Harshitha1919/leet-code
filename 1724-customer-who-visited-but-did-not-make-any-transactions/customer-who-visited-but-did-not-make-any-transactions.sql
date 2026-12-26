# Write your MySQL query statement belo
select v.customer_id,COUNT(*) as count_no_trans
from Visits v
LEFT join transactions t
on t.visit_id=v.visit_id
where t.transaction_id is NULL
group by v.customer_id;