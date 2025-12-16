-- Q1 : noms de pays commençant par la lettre B
SELECT Country
FROM world
WHERE Country LIKE 'B%';


-- Q2 : noms de pays commençant par "Al"
SELECT Country
FROM world
WHERE Country LIKE 'Al%';


-- Q3 : noms de pays finissant par la lettre y
SELECT Country
FROM world
WHERE Country LIKE '%y';


-- Q4 : noms de pays finissant par "land"
SELECT Country
FROM world
WHERE Country LIKE '%land';


-- Q5 : noms de pays contenant la lettre "w"
SELECT Country
FROM world
WHERE Country LIKE '%w%';


-- Q6 : noms de pays contenant "oo" ou "ee"
SELECT Country
FROM world
WHERE Country LIKE '%oo%'
   OR Country LIKE '%ee%';


-- Q7 : noms de pays contenant au moins trois fois la lettre "a"
SELECT Country
FROM world
WHERE Country LIKE '%a%a%a%';


-- Q8 : noms de pays ayant la lettre "r" comme seconde lettre
SELECT Country
FROM world
WHERE Country LIKE '_r%';
