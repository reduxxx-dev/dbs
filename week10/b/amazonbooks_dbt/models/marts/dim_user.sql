SELECT
    s.dbt_scd_id AS user_key,
    s.user_id,
    s.first_name,
    s.last_name,
    s.age,
    CASE
        WHEN s.age < 25 THEN '18-24'
        WHEN s.age < 35 THEN '25-34'
        WHEN s.age < 45 THEN '35-44'
        WHEN s.age < 55 THEN '45-54'
        WHEN s.age < 65 THEN '55-64'
        ELSE '65+'
    END AS age_group,
    s.gender,
    COALESCE(o.occupation_name, 'unknown') AS occupation,
    COALESCE(e.education_name, 'unknown') AS education_level,
    s.dbt_valid_from AS valid_from,
    s.dbt_valid_to AS valid_to,
    (s.dbt_valid_to IS NULL) AS is_current
FROM {{ ref('snap_users') }} s
LEFT JOIN {{ ref('stg_occupations') }} o ON o.occupation_id = s.occupation_id
LEFT JOIN {{ ref('stg_education_levels') }} e ON e.education_id = s.education_id
