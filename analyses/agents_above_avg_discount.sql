with exploded as (
  select reference_id,
         discount_amount,
         explode(split(sales_agents, ',')) as agent_raw
  from {{ ref('fct_sales') }}
),
agents as (
  select trim(agent_raw) as agent,
         avg(discount_amount) as avg_discount
  from exploded
  group by trim(agent_raw)
),
avg_all as (select avg(avg_discount) as global_avg from agents)
select a.* from agents a cross join avg_all g
where a.avg_discount > g.global_avg
order by a.avg_discount desc;
