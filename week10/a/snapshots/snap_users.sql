{% snapshot snap_users %}

{{
    config(
        target_schema='snapshots',
        unique_key='user_id',
        strategy='check',
        check_cols=['age', 'gender', 'occupation_id', 'zip_code']
    )
}}

SELECT user_id, age, gender, occupation_id, zip_code
FROM {{ ref('stg_users') }}

{% endsnapshot %}
