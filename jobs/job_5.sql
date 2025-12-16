-- Job 5 - Q1 : pays dont la population est supérieure à celle de "Russia"
SELECT name, population
FROM world
WHERE population > (
    SELECT population
    FROM world
    WHERE name = 'Russia'
);


-- Job 5 - Q2 : pays d'Europe dont le PIB par habitant est supérieur à celui de "Italy"
-- on suppose les colonnes : continent (ou region) et gdp_per_capita (ou GNP/population)
SELECT name, gdp_per_capita
FROM world
WHERE continent = 'Europe'
  AND gdp_per_capita > (
      SELECT gdp_per_capita
      FROM world
      WHERE name = 'Italy'
  );


-- Job 5 - Q3 : pays dont la population est > UK mais < Germany
SELECT name, population
FROM world
WHERE population > (
        SELECT population
        FROM world
        WHERE name = 'United Kingdom'
    )
  AND population < (
        SELECT population
        FROM world
        WHERE name = 'Germany'
    );


-- Job 5 - Q4 : population de chaque pays d'Europe en % de la population de l'Allemagne
SELECT
    name,
    ROUND(100.0 * population / (
        SELECT population
        FROM world
        WHERE name = 'Germany'
    )) AS pourcentage
FROM world
WHERE continent = 'Europe';
-- Exemple attendu :
-- Austria ~ 11% si sa population ≈ 11% de celle de l'Allemagne


-- Job 5 - Q5 : plus grand pays de chaque continent (continent, nom, superficie)
SELECT continent, name, area
FROM world w1
WHERE area = (
    SELECT MAX(area)
    FROM world w2
    WHERE w2.continent = w1.continent
);


-- Job 5 - Q6 : continents où tous les pays ont une population <= 25 000 000
SELECT continent
FROM world
GROUP BY continent
HAVING MAX(population) <= 25000000;
