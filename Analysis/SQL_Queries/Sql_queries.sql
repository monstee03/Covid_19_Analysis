-- Top 5 states with highest cases.
SELECT *
FROM Covid_19_status_cleaned
Order BY "Total Cases" DESC 
LIMIT 5;

-- Top 5 states with highest number of deaths.
SELECT State, "Total Cases", Deaths,"Death Ratio", Population
FROM Covid_19_status_cleaned
Order BY Deaths DESC
LIMIT 5;

--Top 5 states with highest active cases.
SELECT State, Active, "Total Cases", Deaths, Population
FROM Covid_19_status_cleaned
Order by Active DESC
LIMIT 5;

--Total Population and total Deaths
SELECT sum(Population) AS Total_population, sum(Deaths) AS Total_deaths
FROM Covid_19_status_cleaned
ORDER BY Population, Deaths 
Limit 5;

--Death percentage per State
SELECT State, Deaths, "Total Cases", Population, round(Deaths * 100.0 / Population, 2) AS Death_percentage
FROM Covid_19_status_cleaned
LIMIT 5;

--Top 5 States with highest death_percentage.
SELECT State, Deaths, "Total Cases", Population, round(Deaths * 100.0 / Population, 2) AS Death_percentage
FROM Covid_19_status_cleaned
ORDER BY death_percentage DESC
LIMIT 5;











