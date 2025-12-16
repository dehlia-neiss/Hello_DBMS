-- Job 8 - Q1 : créer la base de données SomeCompany (si elle n'existe pas déjà)
CREATE DATABASE IF NOT EXISTS SomeCompany;

-- utiliser cette base
USE SomeCompany;


-- Job 8 - Q2 : créer la table Employees
CREATE TABLE IF NOT EXISTS Employees (
    employee_id   INT PRIMARY KEY,
    first_name    VARCHAR(50),
    last_name     VARCHAR(50),
    birthdate     DATE,
    position      VARCHAR(100),
    department_id INT
);


-- Job 8 - Q3 : créer la table Departments
CREATE TABLE IF NOT EXISTS Departments (
    department_id   INT PRIMARY KEY,
    department_name VARCHAR(100),
    department_head INT,           -- référence vers Employees.employee_id
    location        VARCHAR(100)
);


-- (optionnel mais propre) : ajouter les clés étrangères après coup
ALTER TABLE Employees
ADD CONSTRAINT fk_employees_department
FOREIGN KEY (department_id) REFERENCES Departments(department_id);

ALTER TABLE Departments
ADD CONSTRAINT fk_departments_head
FOREIGN KEY (department_head) REFERENCES Employees(employee_id);


-- Job 8 - Q4 : insérer 6 à 9 nouveaux employés
INSERT INTO Employees (employee_id, first_name, last_name, birthdate, position, department_id) VALUES
(1,  'John',   'Doe',    '1990-05-15', 'Software Engineer', 1),
(2,  'Jane',   'Smith',  '1985-08-20', 'Project Manager',   2),
(3,  'Mike',   'Johnson','1992-03-10', 'Data Analyst',      1),
(4,  'Emily',  'Brown',  '1988-12-03', 'UX Designer',       1),
(5,  'Alex',   'Williams','1995-06-28','Software Developer',1),
(6,  'Sarah',  'Miller', '1987-09-18', 'HR Specialist',     3),
(7,  'Ethan',  'Clark',  '1991-02-14', 'Database Admin',    1),
(8,  'Olivia', 'Garcia', '1984-07-22', 'Marketing Manager', 2),
(9,  'Emilia', 'Clark',  '1986-01-12', 'HR Manager',        3);


-- insérer les départements (avec les managers/heads)
INSERT INTO Departments (department_id, department_name, department_head, location) VALUES
(1, 'IT',                1, 'Headquarters'),
(2, 'Project Management',2, 'Branch Office West'),
(3, 'Human Resources',   6, 'Branch Office East');


-- Job 8 - Q5 : récupérer le nom et le poste de tous les employés
SELECT first_name, last_name, position
FROM Employees;


-- Job 8 - Q6 : mettre à jour le poste d'un employé
UPDATE Employees
SET position = 'Senior Software Engineer'
WHERE employee_id = 1;


-- Job 8 - Q7 : supprimer un employé
DELETE FROM Employees
WHERE employee_id = 9;


-- Job 8 - Q8 : nom, département et bureau (location) de chaque employé
SELECT e.first_name,
       e.last_name,
       d.department_name,
       d.location
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id;


-- Job 8 - Q9 : filtrer les membres de l'équipe IT, puis Project Management, puis Human Resources

-- membres de l'équipe IT
SELECT e.first_name, e.last_name, e.position
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
WHERE d.department_name = 'IT';

-- membres de Project Management
SELECT e.first_name, e.last_name, e.position
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Project Management';

-- membres de Human Resources
SELECT e.first_name, e.last_name, e.position
FROM Employees e
JOIN Departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Human Resources';


-- Job 8 - Q10 : départements dans l'ordre alphabétique, avec leurs managers
SELECT d.department_name,
       e.first_name AS manager_first_name,
       e.last_name  AS manager_last_name
FROM Departments d
LEFT JOIN Employees e ON d.department_head = e.employee_id
ORDER BY d.department_name ASC;


-- Job 8 - Q11 : ajouter un nouveau département (Marketing) + employés de ce département

INSERT INTO Departments (department_id, department_name, department_head, location) VALUES
(4, 'Marketing', 8, 'Headquarters');

-- mettre à jour Olivia pour qu'elle soit bien dans Marketing (si nécessaire)
UPDATE Employees
SET department_id = 4
WHERE employee_id = 8;


-- Job 8 - Q12 : créer la table Projects et faire quelques requêtes d'analyse

CREATE TABLE IF NOT EXISTS Projects (
    project_id    INT PRIMARY KEY,
    project_name  VARCHAR(100),
    start_date    DATE,
    end_date      DATE,
    department_id INT,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- insérer quelques projets
INSERT INTO Projects (project_id, project_name, start_date, end_date, department_id) VALUES
(1, 'Core System Migration', '2024-01-01', '2024-06-30', 1),  -- IT
(2, 'New Product Launch',    '2024-03-01', '2024-09-30', 4),  -- Marketing
(3, 'HR Onboarding Revamp',  '2024-02-15', '2024-05-31', 3),  -- HR
(4, 'PMO Tool Rollout',      '2024-04-01', '2024-12-31', 2);  -- Project Management

-- Analyse simple de la "productivité" : nombre de projets par département
SELECT d.department_name,
       COUNT(p.project_id) AS nb_projects
FROM Departments d
LEFT JOIN Projects p ON d.department_id = p.department_id
GROUP BY d.department_name;
