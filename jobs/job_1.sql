-- Q1 : population de Germany
SELECT Population
FROM world
WHERE Country = 'Germany';


-- Q2 : nom + population de Sweden, Norway, Denmark
SELECT Country, Population
FROM world
WHERE Country IN ('Sweden', 'Norway', 'Denmark');


-- Q3 : pays dont la superficie est > 200000 et < 300000
SELECT Country, `Area (sq. mi.)`
FROM world
WHERE `Area (sq. mi.)` > 200000
  AND `Area (sq. mi.)` < 300000;
