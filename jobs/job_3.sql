-- Job 3 - Q1 : afficher toutes les colonnes de la table students
SELECT *
FROM students;


-- Job 3 - Q2 : élèves âgés de strictement plus de 20 ans
SELECT *
FROM students
WHERE age > 20;


-- Job 3 - Q3a : classement des élèves selon leur note (grade) dans l'ordre croissant
SELECT *
FROM students
ORDER BY grade ASC;


-- Job 3 - Q3b : classement des élèves selon leur note (grade) dans l'ordre décroissant
SELECT *
FROM students
ORDER BY grade DESC;
