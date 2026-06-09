# Netflix SQL Data Analysis Project

## Project Overview

This project analyzes Netflix's content catalog using PostgreSQL. The objective was to perform data cleaning, exploratory data analysis (EDA), and answer business-oriented questions regarding content distribution, growth trends, countries contributing content, audience targeting, genres, and release years.

The analysis was conducted using SQL queries and focuses on extracting meaningful insights from Netflix's dataset.

---

## Dataset

Source: Netflix Titles Dataset

The dataset contains information about Netflix Movies and TV Shows, including:

- Show ID
- Category (Movie / TV Show)
- Title
- Director
- Cast Members
- Country
- Date Added
- Release Year
- Rating
- Duration
- Genre (listed_in)
- Description

---

## Tools Used

- PostgreSQL
- SQL
- VS Code
- GitHub

---

## Data Cleaning

The following cleaning steps were performed:

### Missing Values
- Identified NULL values in important columns.
- The `date_added` column contained 10 missing values.
- These records were excluded from date-based analyses.

### Data Type Conversion
- Converted the `date_added` column into a proper date format 

### Validation
- Checked for missing values and inconsistent records before analysis.

---

## Business Questions

### Task 1
#### Content Distribution
- How many Movies and TV Shows are available?
- What percentage of Netflix content is Movies vs TV Shows?

### Task 2
#### Content Growth Analysis
- How many titles were added each year?
- Which year had the highest number of content additions?

### Task 3
#### Country Analysis
- Which countries contribute the most content?
- What are the top content-producing countries?

### Task 4
#### Audience Analysis
- Which rating appears most frequently?
- Does Netflix contain more family-friendly or mature content?

### Task 5
#### Genre Analysis
- What are the most popular genres?
- Which genre combinations occur most frequently?

### Task 6
#### Release Year Analysis
- Which release years contain the most content?
- What is the newest title year?
- What is the oldest title year?

---

## Key Findings

### Content Distribution
- Movies account for 69.62% of Netflix's catalog.
- TV Shows account for 30.38%.

### Content Growth
- 2019 recorded the highest number of content additions with 2,016 titles.
- Netflix experienced rapid catalog expansion between 2017 and 2020.

### Country Analysis
- The United States is the largest contributor to Netflix's content library.
- India and the United Kingdom are among the top content-producing countries.

### Audience Analysis
- Family-friendly content slightly exceeds mature content.
- Netflix maintains a balanced catalog suitable for multiple age groups.

### Genre Analysis
- "Dramas, International Movies" is the most common genre combination.
- Documentaries and Stand-Up Comedy are highly represented categories.
- International content appears frequently among the most popular genres.

### Release Year Analysis
- Most titles were released between 2017 and 2020.
- The release year with the highest number of titles is 2018.
- The newest release year in the dataset is 2021.
- The oldest title dates back to 1925.

---

## Skills Demonstrated

- SQL Query Writing
- Data Cleaning
- Aggregations
- GROUP BY
- ORDER BY
- CASE Statements
- Date Functions
- Data Analysis
- Business Insight Generation
- PostgreSQL

---

B.Tech Computer Science Engineering

Aspiring Data Analyst
