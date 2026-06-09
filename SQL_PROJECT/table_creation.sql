Create DATABASE NETFLIX;

CREATE TABLE netflix (
    show_id VARCHAR(20),
    category VARCHAR(20),
    title TEXT,
    director TEXT,
    cast_members TEXT,
    country TEXT,
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(50),
    listed_in TEXT,
    summary TEXT
);

SELECT*FROM netflix
LIMIT 10;
