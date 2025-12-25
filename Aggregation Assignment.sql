-- Question 1 : Count how many cities are there in each country?

SELECT 
    country.Name AS Country_Name, 
    COUNT(city.ID) AS Number_of_Cities
FROM 
    country
JOIN 
    city ON country.Code = city.CountryCode
GROUP BY 
    country.Name
ORDER BY 
    Number_of_Cities DESC;
    
-- Question 2 : Display all continents having more than 30 countries.
    SELECT 
    Continent, 
    COUNT(*) AS Country_Count
FROM 
    country
GROUP BY 
    Continent
HAVING 
    COUNT(*) > 30
ORDER BY 
    Country_Count DESC;
    
-- Question 3 : List regions whose total population exceeds 200 million.

    SELECT 
    Region, 
    SUM(Population) AS Total_Population
FROM 
    country
GROUP BY 
    Region
HAVING 
    SUM(Population) > 200000000
ORDER BY 
    Total_Population DESC;

-- Question 4 : Find the top 5 continents by average GNP per country.
SELECT 
    Continent, 
    AVG(GNP) AS Average_GNP
FROM 
    country
GROUP BY 
    Continent
ORDER BY 
    Average_GNP DESC
LIMIT 5;

-- Question 5 : Find the total number of official languages spoken in each continent.
SELECT 
    c.Continent, 
    COUNT(cl.Language) AS Official_Language_Count
FROM 
    country c
JOIN 
    countrylanguage cl ON c.Code = cl.CountryCode
WHERE 
    cl.IsOfficial = 'T'
GROUP BY 
    c.Continent
ORDER BY 
    Official_Language_Count DESC;

-- Question 6 : Find the maximum and minimum GNP for each continent.
    SELECT 
    Continent, 
    MAX(GNP) AS Maximum_GNP, 
    MIN(GNP) AS Minimum_GNP
FROM 
    country
GROUP BY 
    Continent
ORDER BY 
    Maximum_GNP DESC;
    
-- Question 7 : Find the country with the highest average city population.
SELECT 
    country.Name, 
    AVG(city.Population) AS Average_City_Population
FROM 
    country
JOIN 
    city ON country.Code = city.CountryCode
GROUP BY 
    country.Name
ORDER BY 
    Average_City_Population DESC
LIMIT 1;

-- Question 8 : List continents where the average city population is greater than 200,000.
SELECT 
    country.Continent, 
    AVG(city.Population) AS Average_City_Population
FROM 
    country
JOIN 
    city ON country.Code = city.CountryCode
GROUP BY 
    country.Continent
HAVING 
    AVG(city.Population) > 200000
ORDER BY 
    Average_City_Population DESC;

-- Question 9 : Find the total population and average life expectancy for each continent, ordered by average life 
-- expectancy descending.
SELECT 
    Continent, 
    SUM(Population) AS Total_Population, 
    AVG(LifeExpectancy) AS Average_Life_Expectancy
FROM 
    country
GROUP BY 
    Continent
ORDER BY 
    Average_Life_Expectancy DESC;

-- Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where 
-- the total population is over 200 million
SELECT 
    Continent, 
    SUM(Population) AS Total_Population, 
    AVG(LifeExpectancy) AS Average_Life_Expectancy
FROM 
    country
GROUP BY 
    Continent
HAVING 
    SUM(Population) > 200000000
ORDER BY 
    Average_Life_Expectancy DESC
LIMIT 3;

    