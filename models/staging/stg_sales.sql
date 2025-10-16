{{ config(materialized='view') }}
with raw as (
  select
    trim(ReferenceID) as reference_id,
    coalesce(trim(Country), 'N/A') as country,
    coalesce(trim(`Product Code`), 'N/A') as product_code,
    coalesce(trim(Product_Name), 'N/A') as product_name,
    to_timestamp(Order_Date_Kyiv) as order_date_kyiv,
    to_timestamp(Return_Date_Kyiv) as return_date_kyiv,
    to_timestamp(Last_Revill_Date_Kyiv) as last_revill_date_kyiv,
    coalesce(Total_Amount,0) as total_amount,
    coalesce(Total_Rebill_Amount,0) as total_rebill_amount,
    coalesce(Returned_Amount,0) as returned_amount,
    coalesce(Discount_Amount,0) as discount_amount,
    coalesce(Number_Of_Rebills,0) as number_of_rebills,
    coalesce(trim(Sales_Agent_Name),'N/A') as sales_agent_name,
    coalesce(trim(Source),'N/A') as source,
    coalesce(trim(Campaign_Name),'N/A') as campaign_name
  from {{ ref('sales_data') }}
)
select * from raw;
