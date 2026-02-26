{{
    config(
        materialized='table',
        tag = 'demo'
    )
}}

select 
id,
INITCAP(name) as name,
upper(role) as role,
to_date(joining_date,'DD-MM-YYYY') as joining_date
from {{ ref('Demo_seed') }}