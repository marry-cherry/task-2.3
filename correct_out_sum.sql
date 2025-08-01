select 
    ab_prev.account_rk,
    ab_prev.effective_date,
    ab_prev.account_out_sum as incorrect_out_sum,
    ab_curr.account_in_sum as correct_out_sum
from rd.account_balance ab_prev
join rd.account_balance ab_curr
    on ab_prev.account_rk = ab_curr.account_rk
    and ab_prev.effective_date + INTERVAL '1 day' = ab_curr.effective_date
where ab_prev.account_out_sum != ab_curr.account_in_sum;
