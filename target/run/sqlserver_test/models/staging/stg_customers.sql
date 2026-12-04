USE "analytics_dev_staging";
    USE "analytics_dev_staging";
    
    

    

    USE "analytics_dev_staging";
    EXEC('
        CREATE OR ALTER VIEW "dbt_test"."stg_customers__dbt_tmp__dbt_tmp_vw" AS select
    cast(cust_id as varchar(50))         as cust_id,
    cast(name as varchar(200))           as name,
    cast(company as varchar(200))        as company,
    cast(email_address as varchar(200))  as email_address,
    cast(created_at as datetime2)        as created_at
from "analytics_dev_staging"."dbt_test"."customers";
    ')

EXEC('IF OBJECT_ID(''"dbt_test"."stg_customers__dbt_tmp"'', ''U'') IS NOT NULL
            EXEC(''DROP TABLE "analytics_dev_staging"."dbt_test"."stg_customers__dbt_tmp"'');SELECT TOP 0 * INTO "analytics_dev_staging"."dbt_test"."stg_customers__dbt_tmp" FROM "analytics_dev_staging"."dbt_test"."stg_customers__dbt_tmp__dbt_tmp_vw"
        UNION ALL
        SELECT TOP 0 * FROM "analytics_dev_staging"."dbt_test"."stg_customers__dbt_tmp__dbt_tmp_vw"')
EXEC('INSERT INTO "analytics_dev_staging"."dbt_test"."stg_customers__dbt_tmp" WITH (TABLOCK)
        SELECT * FROM "analytics_dev_staging"."dbt_test"."stg_customers__dbt_tmp__dbt_tmp_vw" 
    OPTION (LABEL = ''dbt-sqlserver'');
')

    

    
    