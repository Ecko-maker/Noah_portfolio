/*
COVID-19 data exploration (SQL Server)
Period: January 2020 to April 2021

Techniques: joins, CTEs, temp tables, window functions, aggregates, views, type conversion

Rows where continent is NULL are totals for continents, the EU or the world.
They are filtered out when comparing countries, to avoid double counting.
*/

USE PortfolioProject;
GO

-- 1. Starting data
SELECT location, date, total_cases, new_cases, total_deaths, population
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL
ORDER BY location, date;

-- 2. Share of confirmed cases that were fatal, United States
SELECT
    location,
    date,
    total_cases,
    total_deaths,
    CAST(total_deaths AS FLOAT) / NULLIF(total_cases, 0) * 100 AS death_percentage
FROM dbo.CovidDeaths
WHERE location = 'United States'
ORDER BY date;

-- 3. Countries with the highest share of people infected
SELECT
    location,
    population,
    MAX(total_cases) AS total_cases,
    MAX(total_cases) / NULLIF(population, 0) * 100 AS percent_population_infected
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL
GROUP BY location, population
ORDER BY percent_population_infected DESC;

-- 4. Ten countries with the most deaths
SELECT TOP (10)
    location,
    MAX(CAST(total_deaths AS INT)) AS total_deaths
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL
GROUP BY location
ORDER BY total_deaths DESC;

-- 5. Deaths by continent
-- Sums daily deaths. MAX(total_deaths) would return only the largest country in each continent.
SELECT
    continent,
    SUM(CAST(new_deaths AS INT)) AS total_deaths
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL
GROUP BY continent
ORDER BY total_deaths DESC;

-- 6. Global totals
SELECT
    SUM(CAST(new_cases AS FLOAT)) AS total_cases,
    SUM(CAST(new_deaths AS FLOAT)) AS total_deaths,
    SUM(CAST(new_deaths AS FLOAT)) / NULLIF(SUM(CAST(new_cases AS FLOAT)), 0) * 100 AS death_percentage
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL;

-- 7. Global totals by day
SELECT
    date,
    SUM(CAST(new_cases AS FLOAT)) AS new_cases,
    SUM(CAST(new_deaths AS FLOAT)) AS new_deaths
FROM dbo.CovidDeaths
WHERE continent IS NOT NULL
GROUP BY date
ORDER BY date;

-- 8. Vaccine doses given, as a running total per country (CTE and window function)
-- This counts doses, not people. Two-dose vaccines count twice, so it can pass 100.
WITH PopVsVac AS (
    SELECT
        dea.continent,
        dea.location,
        dea.date,
        dea.population,
        vac.new_vaccinations,
        SUM(CAST(vac.new_vaccinations AS BIGINT)) OVER (
            PARTITION BY dea.location
            ORDER BY dea.date
        ) AS rolling_doses
    FROM dbo.CovidDeaths AS dea
    JOIN dbo.CovidVaccinations AS vac
        ON dea.location = vac.location
        AND dea.date = vac.date
    WHERE dea.continent IS NOT NULL
)
SELECT
    *,
    rolling_doses * 100.0 / NULLIF(population, 0) AS doses_per_100_people
FROM PopVsVac
ORDER BY location, date;

-- 9. The same result with a temp table
DROP TABLE IF EXISTS #DosesGiven;

CREATE TABLE #DosesGiven (
    continent NVARCHAR(255),
    location NVARCHAR(255),
    date DATETIME,
    population FLOAT,
    new_vaccinations BIGINT,
    rolling_doses BIGINT
);

INSERT INTO #DosesGiven
SELECT
    dea.continent,
    dea.location,
    dea.date,
    dea.population,
    CAST(vac.new_vaccinations AS BIGINT),
    SUM(CAST(vac.new_vaccinations AS BIGINT)) OVER (
        PARTITION BY dea.location
        ORDER BY dea.date
    )
FROM dbo.CovidDeaths AS dea
JOIN dbo.CovidVaccinations AS vac
    ON dea.location = vac.location
    AND dea.date = vac.date
WHERE dea.continent IS NOT NULL;

SELECT
    *,
    rolling_doses * 100.0 / NULLIF(population, 0) AS doses_per_100_people
FROM #DosesGiven
ORDER BY location, date;
GO

-- 10. Save the running total as a view for reporting
CREATE OR ALTER VIEW dbo.VaccineDosesGiven AS
SELECT
    dea.continent,
    dea.location,
    dea.date,
    dea.population,
    vac.new_vaccinations,
    SUM(CAST(vac.new_vaccinations AS BIGINT)) OVER (
        PARTITION BY dea.location
        ORDER BY dea.date
    ) AS rolling_doses
FROM dbo.CovidDeaths AS dea
JOIN dbo.CovidVaccinations AS vac
    ON dea.location = vac.location
    AND dea.date = vac.date
WHERE dea.continent IS NOT NULL;
GO
