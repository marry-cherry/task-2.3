select 
    ab_curr.account_rk,
    ab_curr.effective_date,
    ab_curr.account_in_sum as incorrect_in_sum,
    ab_prev.account_out_sum as correct_in_sum
from rd.account_balance ab_curr
join rd.account_balance ab_prev
    on ab_curr.account_rk = ab_prev.account_rk
    and ab_curr.effective_date = ab_prev.effective_date + INTERVAL '1 day'
where ab_curr.account_in_sum != ab_prev.account_out_sum;
