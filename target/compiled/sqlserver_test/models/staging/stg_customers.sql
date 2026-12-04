select
    cast(cust_id as varchar(50))         as cust_id,
    cast(name as varchar(200))           as name,
    cast(company as varchar(200))        as company,
    cast(email_address as varchar(200))  as email_address,
    cast(created_at as datetime2)        as created_at
from "analytics_dev_staging"."dbt_test"."customers"