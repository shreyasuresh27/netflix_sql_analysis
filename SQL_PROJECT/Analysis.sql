--TASK 1
--NO OF MOVIES,TV SHOWS AND THEIR PERCENTAGE
(SELECT  category,count(*) as Total,round(count(*)*100.0/(SELECT count(*)
from netflix ),2)
 as percentage_
FROM netflix
GROUP BY category
);

/*
TASK2-------------
1)HOW MANY TITLES WHERE ADDED EACH YEAR
2)WHICH YEAR SAW THE MOST ADDITIONS

Data Quality Note:
The date_added column contains 10 missing values (NULLs).
These records were excluded from date-based analyses.
*/
SELECT EXTRACT(YEAR FROM TO_DATE (date_added,'Month DD,YYYY'))as year_added,count(*) as total_titles
from netflix
WHERE date_added is not NULL
GROUP BY EXTRACT(YEAR FROM TO_DATE (date_added,'Month DD,YYYY'))
order by total_titles DESC;

/*
DATA ANALYSIS:2019 recorded as the year where most number of titles(2016) where added.
*/

/*
TASK 3-------------------
1)Which countries contribute the most content? 
2)What are our top 10 content-producing countries?
*/

SELECT country,count(*) as total_titles
from netflix
WHERE country is NOT NULL
GROUP by country
ORDER BY total_titles DESC
LIMIT 10;

/*
INSIGHTS-----
The United States is the largest contributor to Netflix's content library, 
followed by India and the United Kingdom. 
*/


/*
TASK 4------------
1)Do we have more family-friendly content or mature content?
*/

SELECT
 CASE 
 WHEN rating in('TV-MA','R','NC-17')THEN 'Mature'
 ELSE 'Family Friendly'
 END AS audience_type,
 count(*)as total_titles 
from netflix
where rating is not NULL
group by audience_type
ORDER BY total_titles DESC

/*
INSIGHTS-----
Netflix has more family friendly content that that of mature content
*/

/*
TASK 5------
1)What are the most popular genres
*/
SELECT listed_in,count(*) as most_popular
from netflix
group by listed_in
order by most_popular DESC
limit 10

/*
INSIGHTS

1. "Dramas, International Movies" is the most common genre combination on Netflix.

2. Documentaries and Stand-Up Comedy are among the most popular standalone categories.

3. International content appears frequently among the top genres, indicating Netflix's strong focus on global audiences.

4. Drama is a recurring genre across many of the most popular content categories.
*/

/*
1)which genre dominates movie
*/

SELECT listed_in,count(*) as total_movies
FROM netflix
WHERE category='Movie'
GROUP BY listed_in
ORDER BY total_movies DESC;

/*
"Dramas, International Movies" is the most common genre combination.

International content appears frequently.

Drama is a recurring genre.

*/


/*
TASK 6
1) Which release years contain the most content?
2) Which release year has the most content?
3) What are the oldest and newest release years?
*/


SELECT release_year,count(*) as total_content
from netflix
group by release_year
order by total_content desc
LIMIT 10;

SELECT MAX(release_year)as newest_year,MIN(release_year)as oldest_year
from netflix

/*
1.Most titles in Netflix's catalog were released in recent years
2.The newest title in the dataset was released in 2021, while the oldest title dates back to 1925
*/

/*
Top countries ranked by number of titles
*/

SELECT
    country,
    COUNT(*) AS total_titles,
    RANK() OVER (ORDER BY COUNT(*) DESC) AS country_rank
FROM netflix
WHERE country IS NOT NULL
GROUP BY country;


