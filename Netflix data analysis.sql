CREATE DATABASE netflix_db;
USE netflix_db;
USE netflix_db;

SHOW TABLES;
CREATE DATABASE IF NOT EXISTS netflix_db;

USE netflix_db;
USE netflix_db;

SHOW TABLES;
SELECT * FROM netflix LIMIT 10;

USE netflix_db;

CREATE TABLE netflix (
    show_id VARCHAR(20),
    type VARCHAR(20),
    title TEXT,
    director TEXT,
    cast TEXT,
    country TEXT,
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT
);

SHOW TABLES;
DESCRIBE netflix;

SELECT * FROM netflix LIMIT 10;

CREATE DATABASE IF NOT EXISTS netflix_db;

USE netflix_db;

CREATE TABLE IF NOT EXISTS netflix (
    show_id VARCHAR(20),
    type VARCHAR(20),
    title TEXT,
    director TEXT,
    cast TEXT,
    country TEXT,
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT
);

USE netflix_db;

SHOW TABLES;

CREATE TABLE IF NOT EXISTS netflix (
    show_id VARCHAR(20),
    type VARCHAR(20),
    title TEXT,
    director TEXT,
    cast TEXT,
    country TEXT,
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    description TEXT
);

USE netflix_db;



USE netflix_db;

SHOW TABLES;

DESCRIBE netflix;

SELECT * FROM netflix LIMIT 10;

SELECT COUNT(*) AS Total_Records
FROM netflix;

SELECT type, COUNT(*) AS Total
FROM netflix
GROUP BY type;

SELECT listed_in, COUNT(*) AS Total
FROM netflix
GROUP BY listed_in
ORDER BY Total DESC
LIMIT 10;

SELECT country, COUNT(*) AS Total
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY Total DESC
LIMIT 10;

SELECT release_year, COUNT(*) AS Total
FROM netflix
GROUP BY release_year
ORDER BY release_year;

SELECT rating, COUNT(*) AS Total
FROM netflix
GROUP BY rating
ORDER BY Total DESC;

SELECT title, release_year
FROM netflix
WHERE type = 'Movie'
AND release_year > 2020;

SELECT type, COUNT(*) AS total
FROM netflix
GROUP BY type
ORDER BY total DESC
LIMIT 1;

SELECT title, duration
FROM netflix
WHERE type = 'Movie'
ORDER BY CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) DESC
LIMIT 10;

SELECT title, duration
FROM netflix
WHERE type = 'TV Show'
ORDER BY CAST(SUBSTRING_INDEX(duration, ' ', 1) AS UNSIGNED) DESC
LIMIT 10;

SELECT YEAR(STR_TO_DATE(date_added, '%M %d, %Y')) AS added_year,
       COUNT(*) AS total
FROM netflix
WHERE date_added IS NOT NULL
GROUP BY added_year
ORDER BY added_year;

SELECT title, release_year
FROM netflix
WHERE type = 'Movie'
ORDER BY release_year DESC
LIMIT 10;

SELECT 
    c.country_name,
    COUNT(*) AS total_content
FROM netflix,
JSON_TABLE(
    CONCAT('["', REPLACE(country, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        country_name VARCHAR(100) PATH '$'
    )
) AS c
WHERE country IS NOT NULL
GROUP BY c.country_name
ORDER BY total_content DESC
LIMIT 10;

SELECT 
    g.genre,
    COUNT(*) AS total
FROM netflix,
JSON_TABLE(
    CONCAT('["', REPLACE(listed_in, ', ', '","'), '"]'),
    '$[*]' COLUMNS (
        genre VARCHAR(100) PATH '$'
    )
) AS g
WHERE listed_in IS NOT NULL
GROUP BY g.genre
ORDER BY total DESC
LIMIT 10;

SELECT
    type,
    COUNT(*) AS total,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM netflix),
        2
    ) AS percentage
FROM netflix
GROUP BY type;

