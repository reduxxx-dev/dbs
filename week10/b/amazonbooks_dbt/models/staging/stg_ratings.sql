SELECT
    ROW_NUMBER() OVER (ORDER BY TRIM(rated_at)::TIMESTAMP, TRIM(user_id)::INT, TRIM(isbn))::INT AS rating_id,
    TRIM(user_id)::INT AS user_id,
    TRIM(isbn) AS isbn,
    TRIM(rating)::INT AS rating,
    TRIM(rated_at)::TIMESTAMP AS rated_at
FROM {{ source('bronze', 'ratings') }}
