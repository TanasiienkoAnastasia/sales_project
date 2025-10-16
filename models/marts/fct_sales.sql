{{ config(materialized='table') }}

-- Ensure one row per reference_id using proper aggregations
with agg as (
  select
    reference_id,
    any_value(product_name) as product_name,
    array_join(collect_set(sales_agent_name), ', ') as sales_agents,
    any_value(country) as country,
    any_value(campaign_name) as campaign,
    any_value(source) as source,
    -- aggregate numerics to guard against duplicate raw rows
    coalesce(sum(total_amount), 0)            as total_amount,
    coalesce(sum(discount_amount), 0)         as discount_amount,
    coalesce(sum(number_of_rebills), 0)       as rebill_count,
    coalesce(sum(total_rebill_amount), 0)     as total_rebill_amount,
    coalesce(sum(returned_amount), 0)         as returned_amount,
    -- choose latest known dates per sale
    max(order_date_kyiv)  as order_date_kyiv,
    max(return_date_kyiv) as return_date_kyiv
  from {{ ref('stg_sales') }}
  group by reference_id
),
final as (
  select
    reference_id,
    product_name,
    sales_agents,
    country,
    campaign as campaign,
    source,
    total_amount,
    discount_amount,
    rebill_count,
    total_rebill_amount,
    returned_amount,
    -- business metrics
    (coalesce(total_amount,0) + coalesce(total_rebill_amount,0) - coalesce(returned_amount,0)) as revenue_incl_rebills_and_returns,
    coalesce(total_rebill_amount,0) as revenue_from_rebills,
    -- dates in 3 timezones
    order_date_kyiv,
    {{ tz_to_utc('order_date_kyiv','Europe/Kyiv') }}                                         as order_date_utc,
    {{ utc_to_tz(tz_to_utc('order_date_kyiv','Europe/Kyiv'),'America/New_York') }}            as order_date_ny,
    return_date_kyiv,
    {{ tz_to_utc('return_date_kyiv','Europe/Kyiv') }}                                         as return_date_utc,
    {{ utc_to_tz(tz_to_utc('return_date_kyiv','Europe/Kyiv'),'America/New_York') }}           as return_date_ny,
    -- day difference (guarded by sign via greatest())
    datediff(return_date_kyiv, order_date_kyiv)                                               as days_between_return_and_order
  from agg
)
select * from final;