/*
COVID-19 project: database setup (SQL Server)

1. Run this first batch to create the database.
2. Import the two Excel files from data/raw with the SSMS Import Wizard:
     CovidDeaths.xlsx       -> table dbo.CovidDeaths
     covidvaccination.xlsx  -> table dbo.CovidVaccinations
3. Run the remaining batches.
*/

CREATE DATABASE PortfolioProject;
GO

-- Run from here once both files are imported.
USE PortfolioProject;
GO

-- The source file has daily new cases but no running total, so add one.
ALTER TABLE dbo.CovidDeaths ADD total_cases FLOAT;
GO

WITH RunningTotal AS (
    SELECT
        total_cases,
        SUM(CAST(new_cases AS FLOAT)) OVER (
            PARTITION BY location
            ORDER BY date
            ROWS UNBOUNDED PRECEDING
        ) AS cumulative_cases
    FROM dbo.CovidDeaths
)
UPDATE RunningTotal
SET total_cases = cumulative_cases;
GO
