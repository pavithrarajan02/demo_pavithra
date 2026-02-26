{{config 
    (materialized = 'incremental',
    unique_key = 'account_number')}}
with
    dim_account as (
        select md5(account_number) as account_sk, *, current_date as updated_at
        from {{ ref("stg_accounts") }}
    )
select *
from dim_account
