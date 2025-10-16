with monthly as (
  select date_trunc('month', order_date_utc) as month,
         sum(revenue_incl_rebills_and_returns) as revenue
  from {{ ref('fct_sales') }}
  where order_date_utc is not null
  group by 1
),
calc as (
  select
    month,
    revenue,
    lag(revenue) over(order by month) as prev
  from monthly
)
select
  month,
  revenue,
  prev,
  case when nullif(prev, 0) is null then null
       else round(100 * (revenue - prev) / prev, 2)
  end as pct_change_mom
from calc
order by month;