{{
    config(
        materialized='table',
        tag = 'demo'
    )
}}

select 
id,
init(name),
upper(role),
to_date(joining_date)
from {{ ref('Demo_seed') }}