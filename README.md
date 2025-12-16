# Hello veille – Données, SGBD et SQL

## 1. Introduction – La donnée partout

Dans le monde numérique actuel, presque tout ce que nous faisons produit de la donnée : un like sur un réseau social, un paiement par carte, une photo envoyée, une position GPS enregistrée, etc. On peut imaginer ces données comme des milliards de petits grains de sable qui, mis ensemble, permettent de construire de grands châteaux : les systèmes d’information des entreprises ou des services publics. Comme le pétrole brut, ces données doivent être collectées, rangées et “raffinées” pour devenir une information utile pour décider, piloter une activité ou entraîner des modèles d’intelligence artificielle.

---

## 2. A. Qu’est-ce qu’une donnée ? Sous quelles formes ?

Une donnée est un fait brut, non interprété, qui décrit un élément du monde réel : un chiffre, un mot, une date, une coordonnée GPS, une image, un son, etc. Par exemple, « 22 », « rouge », « 13/12/2025 », « Paris » sont des données qui, seules, ne racontent pas encore toute l’histoire mais servent de briques de base. On peut comparer une donnée à un mot isolé : ce n’est que lorsque l’on assemble plusieurs mots dans une phrase que l’on obtient une information complète et compréhensible.

Les données peuvent prendre plusieurs formes. Les données **structurées** sont rangées dans des tableaux bien définis, comme un fichier Excel avec des colonnes “Nom”, “Prénom”, “Âge”. Les données **semi‑structurées** ont une organisation flexible, par exemple un document JSON ou un e‑mail avec des champs mais aussi du texte libre. Les données **non structurées** ne suivent pas de structure rigide : photos, vidéos, fichiers audio, documents scannés, etc. Une base de données moderne doit souvent gérer ces différents types à la fois.

---

## 3. B. Qualité des données : quand les “ingrédients” comptent

Avoir beaucoup de données ne suffit pas : encore faut‑il que ces données soient de bonne qualité. On peut comparer les données aux ingrédients d’une recette de cuisine : si la farine est périmée ou si le sucre est confondu avec du sel, le gâteau sera raté, même si la recette est bonne. De la même façon, une décision basée sur des données erronées, incomplètes ou anciennes risque d’être mauvaise, même si les outils d’analyse sont performants.

Plusieurs critères permettent de mesurer la qualité des données :  
- **Exactitude** : la donnée reflète‑t‑elle correctement la réalité ? Par exemple, le nom est‑il bien orthographié, le montant est‑il correct, l’adresse existe‑t‑elle vraiment.  
- **Complétude** : ne manque‑t‑il pas des informations importantes ? Un formulaire client avec le nom mais sans adresse ni contact est incomplet.  
- **Cohérence** : les données ne se contredisent pas entre elles, par exemple une date de naissance cohérente avec l’âge affiché.  
- **Actualité (fraîcheur)** : les données sont‑elles à jour ? Un ancien numéro de téléphone ou une ancienne adresse e‑mail peuvent rendre une base inutile.  
- **Unicité** : chaque entité réelle ne doit apparaître qu’une seule fois, comme éviter d’avoir le même client dupliqué plusieurs fois dans un carnet d’adresses.  

Investir dans la qualité des données (nettoyage, déduplication, mise à jour) est essentiel pour que les systèmes de gestion de bases de données apportent une vraie valeur aux organisations. 

---

## 4. C. Data Lake, Data Warehouse et Lakehouse

### 4.1 Data Lake : le “grand lac de données brutes”

Un **Data Lake** est un espace de stockage où l’on verse les données “telles quelles”, dans leur format d’origine et sans forcément les ranger immédiatement. On peut le comparer à un grand lac dans lequel se jettent de nombreuses rivières : bases de données, fichiers logs, images, capteurs, réseaux sociaux, etc. L’eau peut être claire ou boueuse, froide ou chaude : de même, le Data Lake contient des données structurées, semi‑structurées et non structurées, provenant de sources très variées.

Ce type de stockage est particulièrement utile pour les data scientists et les analystes qui ont besoin d’explorer de grands volumes de données, de tester des modèles de Machine Learning ou de conserver l’historique complet sans filtrage préalable. L’inconvénient est qu’un Data Lake mal gouverné peut se transformer en “Data Swamp” (marécage de données) difficile à exploiter.

### 4.2 Data Warehouse : l’entrepôt bien rangé

Un **Data Warehouse** (entrepôt de données) est un système où les données sont nettoyées, transformées et organisées dans des tables structurées, pensées pour l’analyse et le reporting. On peut le comparer à un grand entrepôt avec des rayons et des boîtes étiquetées : chaque produit (donnée) est rangé à sa place, avec une étiquette claire, ce qui facilite l’accès rapide à l’information.

Les Data Warehouses sont très utilisés pour créer des tableaux de bord (par exemple les ventes par mois ou la performance par région) et pour aider les décideurs à avoir une vision consolidée de l’entreprise. Ils appliquent souvent des règles strictes de qualité, d’historisation et de sécurité, au prix d’une flexibilité un peu moindre que dans un Data Lake.

### 4.3 Lakehouse : le meilleur des deux mondes

Le concept de **Lakehouse** combine les avantages du Data Lake et du Data Warehouse dans une même plateforme. On peut l’imaginer comme un lac au bord duquel on a construit un entrepôt avec un quai bien organisé : les données brutes arrivent dans le lac, mais certaines zones sont structurées et optimisées pour l’analyse, comme dans un entrepôt de données.

Concrètement, un Lakehouse permet de stocker des données de tous types au format “Data Lake”, tout en fournissant une couche de tables organisées, de schémas et de performances suffisantes pour le reporting et le SQL analytique. Cela évite parfois de dupliquer les données entre un lac et un entrepôt séparés, et simplifie l’architecture globale.
---

## 5. D. Systèmes de gestion de bases de données (SGBD)

Un **Système de Gestion de Bases de Données (SGBD)** est un logiciel qui sert d’intermédiaire entre les programmes et les données stockées.On peut comparer un SGBD à un **bibliothécaire** dans une grande bibliothèque : la base de données est la bibliothèque (les étagères et les livres), et le SGBD est la personne (ou le logiciel) qui sait où chaque livre est rangé, qui enregistre les prêts, qui ajoute de nouveaux livres et qui en retire.  

Concrètement, un SGBD permet de **créer** les structures (tables), **ajouter** des données (INSERT), **les lire** (SELECT), **les modifier** (UPDATE) ou **les supprimer** (DELETE), tout en garantissant la sécurité, la cohérence et les performances, même quand plusieurs utilisateurs accèdent en même temps à la base. Parmi les SGBD relationnels les plus connus, on trouve MySQL, PostgreSQL, Oracle, SQL Server ou SQLite. Certains SGBD gèrent aussi des bases non relationnelles, comme MongoDB pour les documents, illustrant la diversité des besoins selon les applications.

---

## 6. E. Base relationnelle vs base non relationnelle

### 6.1 Base de données relationnelle

Une **base de données relationnelle** organise les données dans des tables (lignes/colonnes) reliées entre elles par des clés.On peut la voir comme un ensemble de feuilles Excel reliées par une même colonne : par exemple, une table `Clients` et une table `Commandes` reliées par un identifiant client. Ce modèle est très adapté quand la structure est bien définie et qu’il faut garantir l’intégrité des liens (par exemple pour la gestion de factures, de réservations, de stocks, etc.).  

Les SGBD relationnels (MySQL, PostgreSQL, SQL Server, Oracle, SQLite…) utilisent le langage SQL pour interroger et manipuler ces tables. Ils sont très utilisés dans les applications de gestion (sites e‑commerce, systèmes bancaires, ERP, CRM, etc.), où la cohérence des données est cruciale.

### 6.2 Base de données non relationnelle (NoSQL)

Une **base de données non relationnelle** (souvent appelée NoSQL) ne suit pas le modèle strict des tables reliées par des clés étrangères. Elle peut stocker les données sous forme de documents JSON, de paires clé‑valeur, de colonnes larges ou de graphes. On peut la comparer à un **gros classeur de pochettes** où chaque fiche peut avoir des champs différents, ce qui donne beaucoup de flexibilité.  

Ce type de base est utile quand la structure des données change souvent, quand on doit gérer de très gros volumes ou de très fortes charges (réseaux sociaux, logs, IoT, systèmes de recommandation, etc.). Des exemples sont MongoDB (documents), Cassandra (colonnes), Redis (clé‑valeur), Neo4j (graphes). La contrepartie est que les contraintes de cohérence sont parfois plus souples que dans le monde relationnel.

---

## 7. F. Clé primaire et clé étrangère

Dans une base relationnelle, les **clés** servent à identifier et relier les lignes des tables, un peu comme des numéros sur les boîtes d’un entrepôt.

Une **clé primaire** (Primary Key) est un identifiant unique pour chaque ligne d’une table : elle ne peut pas être vide et deux lignes ne peuvent pas avoir la même valeur. On peut la comparer à un **numéro de carte d’identité** ou à un **numéro de dossier patient** : grâce à lui, on peut retrouver précisément une personne dans la base. Par exemple, `student_id` dans une table `students` ou `id_client` dans une table `clients`.

Une **clé étrangère** (Foreign Key) est une colonne qui fait référence à la clé primaire d’une autre table. C’est le lien entre deux tables, comme un **numéro de client écrit sur une facture** pour savoir à qui elle appartient. Par exemple, dans une table `commandes`, la colonne `id_client` est une clé étrangère pointant vers `clients.id_client`. Les clés étrangères permettent de garantir que les relations restent cohérentes : on ne peut pas créer une commande pour un client qui n’existe pas.

---

## 8. G. Propriétés ACID

Les propriétés **ACID** décrivent les garanties qu’un SGBD offre pour les **transactions**, c’est‑à‑dire des groupes d’opérations à exécuter comme un tout (par exemple un virement bancaire : débiter un compte et en créditer un autre).  On peut voir ces propriétés comme un **contrat de fiabilité** entre la base et l’application.

- **Atomicité** : “tout ou rien”. Soit toutes les opérations de la transaction réussissent, soit aucune n’est appliquée. Par exemple, un virement ne doit jamais débiter un compte sans créditer l’autre.  
- **Cohérence** : la transaction fait passer la base d’un état valide à un autre état valide, en respectant toutes les règles (contraintes de clés, règles métiers, etc.).  
- **Isolation** : plusieurs transactions peuvent s’exécuter en parallèle sans se perturber. C’est comme si chaque client avait un guichet bancaire séparé, même s’ils sont servis en même temps.  
- **Durabilité** : une fois la transaction validée (committed), les changements sont définitivement enregistrés, même en cas de panne ou de coupure de courant.  

Grâce à ACID, les bases relationnelles peuvent gérer en toute sécurité des opérations critiques comme les paiements, les réservations ou la gestion de stocks.

---

## 9. H. Méthodes Merise et UML

Avant de construire une base de données ou une application, il est utile de **dessiner** le système : quelles données, quels acteurs, quels traitements, quels liens. C’est le rôle de méthodes comme **Merise** et de langages de modélisation comme **UML**. On peut les comparer aux **plans d’architecte** d’une maison : on ne commence pas à construire sans avoir des schémas.

### 9.1 Merise

**Merise** est une méthode de conception de systèmes d’information, très utilisée en France. Elle propose de décomposer la réflexion en plusieurs niveaux :  
- Niveau **conceptuel** : par exemple le **MCD** (Modèle Conceptuel de Données), où l’on identifie les entités (Client, Commande, Produit) et les relations entre elles.  
- Niveau **logique** : transformation en tables, clés primaires, clés étrangères (MLD : Modèle Logique de Données).  
- Niveau **physique** : implémentation concrète dans un SGBD donné (types de colonnes, index, etc.).  

On peut comparer cela à un architecte qui fait d’abord un plan général des pièces, puis un plan détaillé avec les matériaux, puis un plan d’exécution pour le chantier.

### 9.2 UML

**UML** (Unified Modeling Language) est un langage de modélisation orienté objet, utilisé pour représenter la structure et le comportement d’un système logiciel. On peut le voir comme un **story-board** de film, avec différents types de diagrammes pour raconter le système sous plusieurs angles :  
- Diagrammes de **cas d’utilisation** : quels acteurs (utilisateurs, systèmes) et quelles fonctionnalités.  
- Diagrammes de **classes** : quelles “classes” (objets) et quelles relations (héritage, composition…).  
- Diagrammes de **séquence** : dans quel ordre les messages sont échangés entre les objets.  

UML est très utilisé en conception logicielle pour faciliter la communication entre développeurs, architectes et parties prenantes non techniques.

---

## 10. I. Le langage SQL, commandes et jointures

Le **SQL** (Structured Query Language) est le langage standard pour interagir avec une base de données relationnelle. C’est un peu la **langue commune** utilisée pour parler au SGBD : on l’utilise pour créer les tables, ajouter des données, les lire, les modifier ou les supprimer.

### 10.1 Commandes SQL les plus courantes

- `SELECT` : lire des données (ex : `SELECT * FROM students` pour afficher tous les élèves).  
- `INSERT` : ajouter une nouvelle ligne (ex : `INSERT INTO students (first_name, age) VALUES ('Alice', 22)` ).  
- `UPDATE` : modifier des données existantes (ex : changer la note d’un élève).  
- `DELETE` : supprimer une ou plusieurs lignes.  
- `CREATE` / `ALTER` / `DROP` : créer, modifier ou supprimer des tables et des bases.  

Ces commandes permettent de construire tout un “dialogue” avec la base : poser des questions (requêtes), faire des mises à jour, gérer la structure.

### 10.2 Les jointures (JOIN)

Les **jointures** servent à combiner plusieurs tables en une seule vue logique, en reliant les lignes grâce à des colonnes communes (souvent des clés). On peut les comparer au fait de **relier deux tableaux Excel** par une colonne partagée, par exemple un identifiant de client.

- **INNER JOIN** : ne garde que les lignes qui ont une correspondance dans les deux tables (intersection).  
- **LEFT JOIN** : garde toutes les lignes de la table de gauche, et les données correspondantes de la table de droite quand elles existent (sinon, valeurs nulles).  
- **RIGHT JOIN** : symétrique de LEFT JOIN (plus rare en pratique, selon le SGBD).  
- **FULL OUTER JOIN** : garde tout des deux côtés, quand c’est disponible.  

Grâce aux jointures, on peut, par exemple, afficher pour chaque commande le nom du client, ou pour chaque employé le nom de son département, sans dupliquer les informations dans une seule table.
---

## 11. Lexique simplifié (pour débutants)

- **Donnée** : fait brut qui décrit quelque chose (un chiffre, un mot, une date, une position GPS, une image, etc.). 
- **Information** : ensemble de données organisées qui répond à une question (ex : “Alice a 22 ans et habite Marseille”).  
- **Base de données** : endroit organisé (logique) où l’on stocke des données pour pouvoir les retrouver facilement, comme une bibliothèque pour les livres.
- **SGBD (Système de Gestion de Bases de Données)** : logiciel qui gère une base de données (création des tables, ajout, lecture, modification, suppression des données). 
- **Table** : structure en lignes et colonnes dans une base de données, comparable à un tableau Excel.  
- **Enregistrement / Ligne** : une “fiche” complète dans une table (ex : un client, un élève, une commande).  
- **Champ / Colonne** : un type d’information dans une table (ex : “nom”, “prénom”, “âge”).  
- **Clé primaire (Primary Key)** : identifiant unique d’une ligne dans une table (ex : `id_client`).
- **Clé étrangère (Foreign Key)** : colonne qui fait référence à la clé primaire d’une autre table, pour créer un lien (ex : `id_client` dans la table `commandes`).
- **Relation** : lien logique entre deux tables basé sur des clés (ex : un client a plusieurs commandes).  
- **Transaction** : groupe d’opérations exécutées comme un tout (tout réussir ou tout annuler, comme un virement bancaire). 
- **ACID** : ensemble de propriétés qui garantissent la fiabilité des transactions (Atomicité, Cohérence, Isolation, Durabilité). 
- **Data Lake** : grand “lac” de données brutes où l’on verse des données de tous types sans les structurer immédiatement.  
- **Data Warehouse** : “entrepôt de données” structuré et nettoyé, optimisé pour l’analyse et les tableaux de bord.  
- **Lakehouse** : architecture combinant Data Lake et Data Warehouse dans une même plateforme.  
- **SQL (Structured Query Language)** : langage utilisé pour communiquer avec une base de données relationnelle (lire, ajouter, modifier, supprimer des données, créer des tables). 
- **Requête** : instruction SQL qui pose une question à la base ou lui demande une action (ex : `SELECT * FROM world`).  
- **Jointure (JOIN)** : opération SQL qui permet de combiner plusieurs tables en fonction d’une colonne commune (souvent une clé).  
- **Base relationnelle** : base qui organise les données en tables reliées entre elles par des clés primaires / étrangères.
- **Base non relationnelle (NoSQL)** : base qui ne suit pas strictement le modèle des tables, souvent plus flexible (documents JSON, graphes, clé‑valeur, etc.).
- **Merise** : méthode de conception de systèmes d’information, structurée en modèles conceptuel, logique et physique.
- **UML (Unified Modeling Language)** : langage de modélisation graphique pour représenter la structure et le fonctionnement d’un système logiciel.  
