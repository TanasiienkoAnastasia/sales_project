with exploded as (
  select reference_id,
         revenue_incl_rebills_and_returns as revenue,
         discount_amount,
         explode(split(sales_agents, ',')) as agent_raw
  from {{ ref('fct_sales') }}
),
agents as (
  select trim(agent_raw) as agent,
         count(distinct reference_id) as n_sales,
         sum(revenue) as total_revenue,
         round(avg(revenue),2) as avg_revenue_per_sale,
         round(avg(discount_amount),2) as avg_discount_per_sale
  from exploded
  group by trim(agent_raw)
)
select agent, n_sales, total_revenue, avg_revenue_per_sale, avg_discount_per_sale,
       rank() over(order by total_revenue desc) as revenue_rank
from agents;
