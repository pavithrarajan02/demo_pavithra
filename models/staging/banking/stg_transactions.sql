{{ config(materialized="view") }}
with
    stg_transactions as (
        select
            account_number,
            txn_id,
            {{ clean_string("txn_type") }} as txn_type,
            to_date(txn_date, 'dd-mm-yyyy') as txn_date,
            round(amount, 2) as amount,
            {{ clean_string("txn_status") }} as txn_status
        from {{ ref("bank_transactions") }}
    )
select *
from stg_transactions
