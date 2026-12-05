WITH cleaned AS (
    SELECT
        TRIM(isbn) AS isbn,
        TRIM(title) AS title,
        NULLIF(TRIM(author), '') AS author,
        CASE WHEN TRIM(year)::INT BETWEEN 1 AND 2026 THEN TRIM(year)::INT END AS publication_year,
        NULLIF(TRIM(publisher), '') AS publisher,
        ROW_NUMBER() OVER (PARTITION BY TRIM(isbn) ORDER BY TRIM(title)) AS rn
    FROM {{ source('bronze', 'books') }}
)

SELECT isbn, title, author, publication_year, publisher
FROM cleaned
WHERE rn = 1
