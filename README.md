# Netflix Content Trends

I wanted to practice SQL, Excel and Tableau on one project, so I used the Netflix movies and TV shows dataset (8,807 titles). I asked six questions with SQL, made pivot tables and charts in Excel, and built a dashboard in Tableau Public.

**Dashboard:** [Netflix Content Trends on Tableau Public](https://public.tableau.com/app/profile/divya.suthar/viz/NetflixContentTrends_17966664806460/Dashboard1)

![Dashboard](dashboard.png)

## What I found

1. TV shows are a bigger part of what Netflix adds each year. In 2018 about 25% of new titles were TV shows. By 2021 it was about 34% (2021 only goes up to September). Movies peaked in 2019 with 1,424 added.
2. The US has the most titles: 3,211 out of 8,807 (about 36%). India is second with 1,008 and the UK is third with 628.
3. "International Movies" is the biggest movie genre (2,752 titles). For titles released since 2018, "International TV Shows" is third (754).

## The six SQL questions

The queries are in `queries.sql`.

1. How many movies and TV shows were added each year?
2. Which 10 countries have the most titles?
3. What are the top 10 genres for movies?
4. What share of titles has each rating?
5. Which months get the most new titles?
6. What are the top 10 genres for titles released in 2018 or later?

SQL I used: SELECT, WHERE, GROUP BY, ORDER BY, LIMIT, COUNT, ROUND, JOIN and one subquery.

## Files

- `Netflix_Content_Trends.ipynb`: cleans the data and runs the six queries
- `queries.sql`: the six queries
- `Netflix_Analysis.xlsx`: pivot tables, charts, the findings, and a lookup sheet using VLOOKUP and INDEX/MATCH
- `netflix_data.csv`: the original data
- `dashboard.png`: screenshot of the dashboard

## Problems I ran into

- 10 titles have no date added. They showed up as a "Null" bar in Tableau, so I excluded them from that chart.
- 831 titles have no country. I left them out of the country ranking.
- Some titles list several countries. I used the first one.
- 3 ratings were really movie lengths (66 min, 74 min, 84 min). I left them out of the rating charts and the rating query.
- All the genres of a title were in one cell. I split them into their own rows so I could count them.
- Excel did not run on my laptop, so I used Excel for the web.

## Limits

- The data stops in September 2021, so 2021 is only part of a year.
- It is a list of what is in the catalog. It has no views, costs or revenue, so it can't say which titles did well.

## Tools

Python (pandas, sqlite3), SQL (SQLite), Excel for the web, Tableau Public, Jupyter Notebook.

## Data

Netflix Movies and TV Shows dataset (Kaggle): https://github.com/amirtds/kaggle-netflix-tv-shows-and-movies
