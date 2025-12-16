-- Job 4 - Q1 : prix Nobel de 1986
SELECT *
FROM nobel
WHERE yr = 1986;


-- Job 4 - Q2 : prix Nobel de littérature de 1967
SELECT *
FROM nobel
WHERE yr = 1967
  AND subject = 'Literature';


-- Job 4 - Q3 : année et sujet du prix Nobel d'Albert Einstein
SELECT yr, subject
FROM nobel
WHERE winner = 'Albert Einstein';


-- Job 4 - Q4 : détails des lauréats du prix de Littérature de 1980 à 1989 inclus
SELECT yr, subject, winner
FROM nobel
WHERE subject = 'Literature'
  AND yr BETWEEN 1980 AND 1989;


-- Job 4 - Q5 : détails des lauréats du prix de Mathématiques + nombre total
-- a) Détails
SELECT *
FROM nobel
WHERE subject = 'Mathematics';

-- b) Nombre de lauréats de Mathématiques
SELECT COUNT(*) AS nb_math_laureates
FROM nobel
WHERE subject = 'Mathematics';
