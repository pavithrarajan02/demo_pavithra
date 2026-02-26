{{ config(materialized="ephemeral") }}
with
    int_daily_txn_summary as (
        select
            *,
            case when amount > 0 then amount end as credit_amount,
            case when amount < 0 then amount end as debit_amount
        from {{ ref("bank_transactions") }}
    )

select
    *,
    sum(credit_amount) as credit_amount,
    sum(debit_amount) as debit_amount
from int_daily_txn_summary
group by account_number, txn_date
