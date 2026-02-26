{{ config(materialized="view") }}
with
    stg_accounts as (
        select
            upper(account_number) as account_number,
            {{ clean_string("account_type") }} as account_type,
            to_date(open_date, 'dd-mm-yyyy') as open_date,
            current_timestamp as created_at
        from {{ ref("bank_accounts") }}
    )
select *
from stg_accounts
