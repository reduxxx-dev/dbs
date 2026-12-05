SELECT
    isbn,
    title,
    COALESCE(author, 'unknown') AS author,
    publication_year,
    COALESCE(publisher, 'unknown') AS publisher
FROM {{ ref('stg_books') }}
