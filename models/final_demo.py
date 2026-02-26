import snowflake.snowpark.functions as f
def model (dbt,session):
    dbt.config(
        materialized="table",
        tag = 'demo'
    )
    df = dbt.ref("Demo_seed")
    final =(
        df.select(
            f.col('id'),
            f.initcap(f.col('name')).alias('name'),
            f.upper(f.col('role')).alias('role'),
            f.to_date(f.col('joining_date'),'DD-MM-YYYY').alias('joining_date')
        )
    )
    return final