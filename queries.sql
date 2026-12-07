-- Netflix Content Trends: SQL queries (SQLite)

-- Q1: How many movies and TV shows were added each year?
SELECT year_added, type, COUNT(*) AS titles
FROM titles
WHERE year_added IS NOT NULL
GROUP BY year_added, type
ORDER BY year_added;

-- Q2: Which 10 countries have the most titles?
SELECT main_country, COUNT(*) AS titles
FROM titles
WHERE main_country <> 'Unknown'
GROUP BY main_country
ORDER BY titles DESC
LIMIT 10;

-- Q3: What are the top 10 genres for movies?
SELECT g.genre, COUNT(*) AS titles
FROM genres g
JOIN titles t ON g.show_id = t.show_id
WHERE t.type = 'Movie'
GROUP BY g.genre
ORDER BY titles DESC
LIMIT 10;

-- Q4: What share of titles has each rating?
SELECT rating,
       COUNT(*) AS titles,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM titles WHERE rating IS NOT NULL AND rating NOT LIKE '%min'), 1) AS percent
FROM titles
WHERE rating IS NOT NULL AND rating NOT LIKE '%min'
GROUP BY rating
ORDER BY titles DESC;

-- Q5: Which months get the most new titles?
SELECT month_added, COUNT(*) AS titles
FROM titles
WHERE month_added IS NOT NULL
GROUP BY month_added
ORDER BY titles DESC;

-- Q6: What are the top 10 genres for titles released in 2018 or later?
SELECT g.genre, COUNT(*) AS titles
FROM genres g
JOIN titles t ON g.show_id = t.show_id
WHERE t.release_year >= 2018
GROUP BY g.genre
ORDER BY titles DESC
LIMIT 10;
