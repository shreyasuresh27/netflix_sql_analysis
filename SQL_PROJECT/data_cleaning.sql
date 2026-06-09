SELECT count(*) as missing_show_id
FROM netflix
WHERE show_id is NULL;

SELECT count(*) as missing_category
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_title
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_director
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_cast
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_country
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_date
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_release_year
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_rating
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_duration
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_listed
FROM netflix
WHERE category is NULL;

SELECT count(*) as missing_summary
FROM netflix
WHERE category is NULL;

