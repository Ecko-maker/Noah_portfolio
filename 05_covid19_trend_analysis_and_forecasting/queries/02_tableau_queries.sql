/*
Queries behind the four Tableau dashboard views (SQL Server)

Views 3 and 4 use new_cases, so they show the size of the worst single day,
not the total share of people infected. For that, see query 3 in
01_data_exploration.sql.
*/

USE PortfolioProject;
GO

-- 1. Global numbers
SELECT
    SUM(CAST(new_cases AS FLOAT)) AS total_cases,
    SUM(CAST(new_deaths AS FLOAT)) AS total_deaths,
    SUM(CAST(new_deaths AS FLOAT)) / NULLIF(SUM(CAST(new_cases AS FLOAT)), 0) * 100 AS death_percentage
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL;

-- 2. Total deaths per continent
-- Uses the continent total rows. The EU is left out because it is part of Europe.
SELECT
    location,
    SUM(CAST(new_deaths AS INT)) AS total_deaths
FROM dbo.CovidDeaths
WHERE continent IS NULL
    AND location NOT IN ('World', 'European Union', 'International')
GROUP BY location
ORDER BY total_deaths DESC;

-- 3. Highest single-day cases as a share of population, by country (map)
SELECT
    location,
    population,
    MAX(CAST(new_cases AS FLOAT)) AS highest_daily_cases,
    MAX(CAST(new_cases AS FLOAT)) / NULLIF(population, 0) AS highest_daily_share
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL
GROUP BY location, population
ORDER BY highest_daily_share DESC;

-- 4. Daily cases as a percentage of population, over time (line chart)
SELECT
    location,
    population,
    date,
    CAST(new_cases AS FLOAT) / NULLIF(population, 0) * 100 AS percent_population_infected_that_day
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL
ORDER BY location, date;
