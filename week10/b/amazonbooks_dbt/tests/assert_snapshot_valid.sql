SELECT *
FROM {{ ref('snap_users') }}
WHERE dbt_valid_to IS NOT NULL
  AND dbt_valid_to < dbt_valid_from
