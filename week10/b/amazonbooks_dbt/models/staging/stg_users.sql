SELECT
    TRIM(user_id)::INT AS user_id,
    TRIM(f_name) AS first_name,
    TRIM(l_name) AS last_name,
    TRIM(age)::INT AS age,
    INITCAP(TRIM(gender)) AS gender,
    TRIM(occupation_id)::INT AS occupation_id,
    TRIM(education_id)::INT AS education_id
FROM {{ source('bronze', 'users') }}
