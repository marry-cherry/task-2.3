update rd.account_balance ab_curr
set account_in_sum = ab_prev.account_out_sum
from rd.account_balance ab_prev
where ab_curr.account_rk = ab_prev.account_rk
  and ab_curr.effective_date = ab_prev.effective_date + INTERVAL '1 day'
  and ab_curr.account_in_sum != ab_prev.account_out_sum;
