# Hello veille – Plan détaillé & lexique

## 1. Introduction – La donnée partout

Objectif : expliquer que la donnée est partout et qu’elle alimente les systèmes informatiques modernes.

Idées de métaphores :
- Comparer la donnée à des **grains de sable** qui, mis ensemble, permettent de construire un **château** (les systèmes d’information).
- Comparer la donnée au **pétrole brut** qui doit être **raffiné** pour devenir de l’information utile. [file:1]

---

## 2. A. Qu’est-ce qu’une donnée ?

Métaphores :
- Une donnée = une **case sur une fiche papier** ou un **post-it** : « Prénom : Alice », « Âge : 22 ».
- Une donnée seule est comme un **mot isolé** ; une information, c’est la **phrase complète**. [file:1]

Points à couvrir :
- Définition simple : un fait brut, non interprété (ex : « 22 », « rouge », « 13/12/2025 »). [file:1]  
- Formes possibles :
  - Texte (un nom), nombre (un prix), date, image, son, géolocalisation, etc.
  - Structurée (tableau Excel), semi-structurée (JSON, e‑mail), non structurée (photo, vidéo).

---

## 3. B. Qualité des données

Métaphore principale :
- La donnée comme **ingrédient en cuisine** : si l’ingrédient est périmé ou mal étiqueté, le plat final sera mauvais.

Critères à expliquer (avec images du quotidien) :
- **Exactitude** : « est-ce vrai ? » → ex : orthographe correcte du nom sur une carte d’identité.
- **Complétude** : « rien ne manque ? » → formulaire plein vs cases vides.
- **Cohérence** : les infos ne se contredisent pas (âge cohérent avec la date de naissance).
- **Actualité** (fraîcheur) : numéro de téléphone encore valide.
- **Unicité** : pas de doublons, comme éviter d’avoir la même personne deux fois dans un carnet d’adresses.

---

## 4. C. Data Lake, Data Warehouse, Lakehouse

Métaphore centrale : **eau et entrepôt**. [file:1]

### Data Lake

- Métaphore : un **grand lac** où l’on verse toute l’eau telle quelle (eaux propres, boueuses, froide, chaude).
- Données brutes, de tous formats, peu ou pas structurées.
- Utilisé pour l’exploration, le machine learning, par les data scientists.

### Data Warehouse

- Métaphore : un **entrepôt bien rangé** avec des **rayons** et des **boîtes étiquetées**.
- Données structurées, nettoyées, prêtes pour le reporting.
- Utilisé pour les tableaux de bord, les décisions de gestion. [file:1]

### Lakehouse

- Métaphore : **un lac avec un quai et des rayonnages** intégrés.
- Combine stockage brut de type Data Lake et zones structurées de type Data Warehouse sur la même plateforme.

Idées de schémas à dessiner :
- Schéma 1 : un lac avec des rivières (sources de données) qui arrivent.
- Schéma 2 : un entrepôt avec des étagères (tables, sujets métiers).
- Schéma 3 : un lac + entrepôt sur la même image pour illustrer le Lakehouse.

---

## 5. D. Systèmes de gestion de bases de données (SGBD)

Métaphore principale : **le bibliothécaire + la bibliothèque**. [file:1]

- Une base de données = la **bibliothèque** (les livres sont les données).
- Le SGBD = le **logiciel-bibliothécaire** qui :
  - Range les livres (INSERT).
  - Retrouve un livre (SELECT).
  - Met à jour un livre (UPDATE).
  - Retire un livre (DELETE).

Points à présenter :
- Définition d’un SGBD.
- Exemples de SGBD : MySQL, PostgreSQL, Oracle, SQL Server, SQLite, MongoDB, etc. [file:1]
- Intérêts : sécurité, performance, gestion de plusieurs utilisateurs en même temps.

---

## 6. E. Base relationnelle vs base non relationnelle

Métaphore : **carnet d’adresses relationnel vs boîte à documents variés**.

### Base de données relationnelle

- Tables liées par des relations, comme plusieurs **tableaux Excel reliés par une colonne commune**.
- Structure stricte : colonnes définies, types de données, contraintes.
- Exemples d’applications : facturation, gestion d’élèves, back‑office e‑commerce.
- Exemples de SGBD : MySQL, PostgreSQL, SQL Server.

### Base de données non relationnelle (NoSQL)

- Stockage plus flexible : documents (JSON), colonnes, graphes, clé‑valeur.
- Métaphore : **un gros classeur avec des pochettes** où chaque fiche peut avoir des champs différents.
- Utilisation typique : gros volumes, données très variées, forte évolutivité (réseaux sociaux, logs, IoT).
- Exemples : MongoDB (documents), Redis (clé‑valeur), Neo4j (graphes).

---

## 7. F. Clé primaire et clé étrangère

Métaphore : **carte d’identité et numéro sur un colis**.

### Clé primaire (Primary Key)

- Identifiant unique, non nul, pour chaque ligne.
- Métaphore : numéro de carte d’identité, numéro de dossier patient.

### Clé étrangère (Foreign Key)

- Colonne qui “pointe” vers la clé primaire d’une autre table.
- Métaphore : **numéro de client** écrit sur une **facture** pour savoir à qui elle appartient. [file:1]

Schéma d’exemple :
- Table `CLIENT` : `id_client` (PK), `nom`, `adresse`, ...
- Table `COMMANDE` : `id_commande` (PK), `date`, `montant`, `id_client` (FK vers CLIENT.id_client).

---

## 8. G. Propriétés ACID

Métaphore : **contrat pour une transaction bancaire**.

- **Atomicité** : tout ou rien. Un virement ne fait pas “débit sans crédit”.
- **Cohérence** : les règles sont respectées (pas de solde impossible, contraintes toujours vraies).
- **Isolation** : les transactions ne se gênent pas, comme si chaque client avait un guichet dédié.
- **Durabilité** : une fois validée, la transaction est **gravée**, même en cas de coupure de courant.

---

## 9. H. Méthodes Merise et UML

Idée générale : **dessiner avant de construire**, comme un architecte de maison. [file:1]

### Merise

- Méthode historique très utilisée en France, centrée sur les données et les traitements.
- Métaphore : plans d’architecte en plusieurs niveaux :
  - Plan conceptuel (MCD : quelles entités, quelles relations ?).
  - Plan logique (MLD : tables, clés, cardinalités).
  - Plan physique (implémentation dans un SGBD concret).

### UML

- UML : Unified Modeling Language, langage de modélisation orienté objet.
- Métaphore : **story-board d’un film** avec plusieurs types de schémas :
  - Diagramme de cas d’utilisation (qui fait quoi ?).
  - Diagramme de classes (quelles “pièces” du système ?).
  - Diagramme de séquence (dans quel ordre ?).

---

## 10. I. SQL : langage, commandes et jointures

Métaphore : **langue pour parler au SGBD**.

### Définition

- SQL = Structured Query Language.
- Langage standard pour interagir avec les bases de données relationnelles : lire, ajouter, modifier, supprimer, créer des tables. [file:1]

### Commandes principales

- `SELECT` : lire des données (“je lis”).
- `INSERT` : ajouter une nouvelle ligne (“j’ajoute”).
- `UPDATE` : modifier une ligne existante (“je modifie”).
- `DELETE` : supprimer une ligne (“je supprime”).
- `CREATE`, `ALTER`, `DROP` : créer, modifier, supprimer la structure (tables, bases).

### Jointures (JOIN)

Métaphore : **relier deux tableaux Excel par une colonne commune**.

- `INNER JOIN` : garde seulement les lignes qui existent dans les deux tables (intersection).
- `LEFT JOIN` : garde tout de la table de gauche, et les correspondances à droite (ou NULL sinon).
- `RIGHT JOIN` : symétrique de LEFT (garde tout de la table de droite).
- `FULL OUTER JOIN` : garde tout des deux côtés quand c’est disponible.

---

## 11. J. Expliquer à un public non initié

Rappel des contraintes pédagogiques du projet : [file:1]

- Utiliser des métaphores simples et des exemples du quotidien (bibliothèque, cuisine, banque, maison, etc.).
- Ajouter des petits schémas visuels pour chaque grande notion (tables reliées, lac/entrepôt, clés, transactions).
- Éviter le jargon non expliqué : chaque terme technique important doit apparaître dans le **lexique** ci‑dessous.

---

## 12. Lexique simplifié

- **Donnée** : fait brut, comme un chiffre ou un mot, qui décrit quelque chose.
- **Information** : ensemble de données organisées qui répond à une question.
- **Base de données** : endroit organisé où l’on stocke des données (logiciel + fichiers).
- **SGBD** : logiciel qui permet de créer, gérer et interroger une base de données.
- **Table** : tableau de lignes et de colonnes dans une base de données.
- **Enregistrement (ligne)** : une “fiche” complète dans une table, par exemple un client.
- **Champ (colonne)** : un type d’information, par exemple “âge” ou “ville”.
- **Clé primaire** : identifiant unique qui distingue chaque ligne d’une table.
- **Clé étrangère** : colonne qui pointe vers la clé primaire d’une autre table.
- **Relation** : lien entre deux tables basé sur une clé.
- **Data Lake** : grand stockage de données brutes de tous types.
- **Data Warehouse** : entrepôt de données structurées, nettoyées, prêtes pour l’analyse.
- **Lakehouse** : solution qui combine lac de données et entrepôt dans une même plateforme.
- **SQL** : langage utilisé pour parler à une base de données relationnelle.
- **Requête** : question posée à la base de données avec SQL.
- **Jointure (JOIN)** : opération qui permet de relier plusieurs tables via des colonnes communes.
- **Transaction** : groupe d’opérations exécutées comme un tout (tout réussir ou tout annuler).
- **ACID** : ensemble de propriétés qui garantissent des transactions fiables (Atomicité, Cohérence, Isolation, Durabilité).
- **Merise** : méthode pour modéliser les données et traitements d’un système d’information.
- **UML** : langage graphique pour décrire la structure et le comportement des systèmes.
- **NoSQL** : famille de bases de données non relationnelles, plus flexibles, adaptées à de gros volumes.

