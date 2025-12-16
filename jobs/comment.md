## Job 1 :
On part du même modèle que dans l’énoncé (table world avec name, population, area, etc.).​

On utilise WHERE name = ... ou WHERE name IN (...) pour filtrer sur certains pays.​

Pour la superficie, on filtre sur l’attribut numérique area avec les opérateurs > et < combinés par AND.​

## Job 2 :
LIKE 'B%' : commence par B, % = n’importe quelle suite de caractères.

LIKE '%y' : se termine par y.

LIKE '%w%' : contient w quelque part dans le nom.

LIKE '%oo%' OR '%ee%' : contient “oo” ou “ee”.

LIKE '%a%a%a%' : au moins trois “a” dans le nom (on force le motif “a … a … a”).

LIKE '_r%' : _ = exactement un caractère, donc la deuxième lettre est r.​

## Job 3 :

SELECT * : récupère toutes les colonnes de la table.​

WHERE age > 20 : filtre les lignes pour ne garder que celles où l’âge est strictement supérieur à 20.​

ORDER BY grade ASC/DESC : trie les lignes sur la colonne grade, en ordre croissant (ASC) ou décroissant (DESC).​

## Job 4 :

WHERE yr = 1986 filtre les lignes selon l’année.​

AND subject = 'Literature' combine deux conditions : même année + même sujet.​

BETWEEN 1980 AND 1989 inclut les bornes 1980 et 1989.​

COUNT(*) compte le nombre de lignes correspondant au filtre (ici, les lignes de Mathématiques).​

## Job 5 :

On utilise des sous‑requêtes dans le WHERE pour récupérer la population ou le PIB d’un pays de référence (Russia, Italy, UK, Germany).​

Q4 : le pourcentage = population_pays / population_Allemagne * 100, et ROUND permet d’arrondir.​

Q5 : on cherche, pour chaque continent, la ligne dont la area est égale au MAX(area) de ce continent.​

Q6 : si le MAX(population) d’un continent est ≤ 25 000 000, alors tous ses pays respectent la condition.​

## Job 6 :

Q1 utilise SUM(Population) pour additionner la population de tous les pays et obtenir une seule valeur : la population mondiale.​

Q2 ajoute GROUP BY Region pour calculer une somme par région : le résultat a une ligne par région avec sa population totale.​

Q3 calcule un PIB total de région en multipliant la Population par le GDP ($ per capita) pour chaque pays, puis en sommant par région.​

Q4 filtre uniquement les lignes où Region contient AFRICA pour additionner le PIB de ces pays et approcher le PIB total de l’Afrique.​

Q5 utilise COUNT(*) pour compter combien de lignes respectent la condition Area (sq. mi.) >= 1000000, donc combien de pays très grands en surface.​

Q6 limite la requête à trois pays (IN (...)) et additionne leur Population pour obtenir la population totale des pays baltes.​

Q7 regroupe par Region et compte le nombre de lignes dans chaque groupe, ce qui donne le nombre de pays par région.​

Q8 ajoute une clause HAVING pour garder uniquement les régions dont la somme de Population est supérieure ou égale à 100 000 000, ce qui permet de repérer les régions très peuplées.​

## Job 7 :

On utilise trois tables : game (infos des matches), goal (buts) et eteam (équipes et coachs), exactement comme dans l’énoncé.​

Q1 : Une équipe (eteam) peut participer à plusieurs matches (game) en tant que team1 ou team2 : cardinalité 1 (équipe) à 0..* (matches).​

Un match (game) peut avoir plusieurs buts (goal), mais chaque but appartient à un seul match : game 1..1 → 0..* goal.​

Un but (goal) est marqué par une seule équipe (eteam), mais une équipe peut marquer plusieurs buts : eteam 1..1 → 0..* goal.​

Q2 et Q3 travaillent sur une seule table (goal ou game), avec un simple WHERE pour filtrer par équipe (teamid = 'GER') ou par identifiant de match (id = 1012).​

Dès qu’on a besoin des infos de match et des buts, on fait une jointure JOIN game ON game.id = goal.matchid, en reliant la clé id de game à matchid de goal.​

Pour lier les buts à des informations d’équipe (coach, nom complet), on joint goal et eteam sur goal.teamid = eteam.id.​

Les filtres WHERE goal.teamid = 'GER', WHERE goal.player LIKE 'Mario%', WHERE goal.gtime <= 10, WHERE game.stadium = 'National Stadium, Warsaw' sélectionnent les lignes correspondant à la consigne.​

Les agrégations (COUNT(*)) combinées à GROUP BY teamid ou GROUP BY game.stadium permettent de compter le nombre de buts par équipe ou par stade.​

Dans Q12, on joint game et goal, on filtre les buts de la France (teamid = 'FRA'), puis on regroupe par match (id, mdate) pour obtenir, pour chaque match, le nombre de buts marqués par la France.​

## Job 8 :

Q1 crée la base SomeCompany seulement si elle n’existe pas (IF NOT EXISTS), puis USE SomeCompany sélectionne cette base comme contexte.​

Q2 et Q3 créent les tables Employees et Departments avec des types simples et des clés primaires (PRIMARY KEY). Les ALTER TABLE ajoutent des clés étrangères pour relier les deux tables, ce qui matérialise les liens logiques (un employé appartient à un département, un département a un manager).​

Q4 insère plusieurs lignes d’un coup dans Employees avec INSERT INTO ... VALUES (...), (...), ....​

Q5 lit les colonnes utiles (first_name, last_name, position) pour tous les employés.

Q6 utilise UPDATE avec un WHERE sur employee_id pour changer le poste d’un employé précis.

Q7 supprime un employé avec DELETE filtré par employee_id.

Q8 fait une jointure entre Employees et Departments pour afficher, pour chaque employé, le nom du département et la localisation (location).

Q9 filtre par nom de département (department_name = 'IT', etc.) pour obtenir les membres de chaque équipe.

Q10 trie les départements par ordre alphabétique (ORDER BY department_name ASC) et joint Departments à Employees via department_head pour afficher le manager de chaque département.

Q11 ajoute un département “Marketing” puis affecte un employé à ce nouveau département via UPDATE.

Q12 crée la table Projects, y insère quelques projets et calcule une mesure simple de productivité : le nombre de projets par département via COUNT(project_id) et GROUP BY department_name.​

## Job 9 :

Les fonctions d’agrégation AVG, MIN, MAX permettent de résumer des colonnes numériques (par ex. mortalité infantile) pour avoir une vue globale : moyenne mondiale, extrêmes.​

Les ORDER BY ... DESC LIMIT 10 servent à lister les “top” pays (top mortalité infantile, top literacy, etc.).​

Les GROUP BY Region permettent de calculer des moyennes par région (migration nette, taux d’alphabétisation, PIB moyen, birthrate/deathrate moyens) pour comparer les grandes zones du monde.​

Les clauses WHERE avec plusieurs conditions (ex : mortalité infantile < 10 ET GDP > 20000) permettent de cibler des profils particuliers de pays (riches avec bonne santé, pays à forte natalité et forte mortalité infantile, etc.).​

L’analyse d’Arable (%), Crops (%), Other (%) par région donne une idée de l’utilisation moyenne des terres (proportion de terres cultivables, cultures, autres usages).