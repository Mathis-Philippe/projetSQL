# Projet SQL - Gestion d'un Organisme de Formation

Bonjour !

L'objectif de ce travail était de concevoir de A à Z une base de données relationnelle avec PostgreSQL pour aider un organisme de formation à suivre ses étudiants, ses modules et ses intervenants.

Voici comment j'ai fait ce projet.

## Mes choix de conception

Pour modéliser la base, je suis parti sur une méthode MERISE. Mon but était d'avoir une structure propre, sans doublons d'informations.

* **Les tables principales :** J'ai séparé les entités logiques en 4 tables (`Etudiant`, `Formation`, `Module`, `Intervenant`). J'ai utilisé `SERIAL` pour que les identifiants se créent tout seuls.
* **Les tables de liaison :** Comme un étudiant peut faire plusieurs formations, et qu'une formation accueille plein d'étudiants, j'ai créé des tables de liaison (`Inscription` et `Evaluation`) avec des clés primaires composées. Ça m'assure qu'un étudiant ne peut pas s'inscrire deux fois par erreur à la même formation.
* **La sécurité des données :** J'ai mis des contraintes `ON DELETE CASCADE` un peu partout. Si on supprime un étudiant, ses notes et ses inscriptions disparaissent avec lui pour garder la base propre.

## Comment tester mon projet ?

Si vous voulez faire tourner la base sur votre machine, c'est très simple :

1. Créez une base de données vide nommée `projet_formation` dans votre outil (pgAdmin, DBeaver, etc.).
2. Lancez le fichier `01_creation_tables.sql` pour construire la structure.
3. Lancez le fichier `02_insertion_donnees.sql` pour la remplir. (J'ai fait exprès d'ajouter des cas particuliers, comme une formation sans étudiants ou des modules sans profs, pour bien tester les requêtes !).
4. Vous pouvez ensuite jouer avec les requêtes des fichiers `03_requetes_exploitation.sql` et `04_requetes_analyse.sql`.

## La logique de mes requêtes

Pour la partie analyse, je me suis beaucoup appuyé sur les jointures. 
J'ai utilisé des `INNER JOIN` classiques quand j'avais besoin de croiser des données pleines (ex: un étudiant et ses notes). Par contre, j'ai utilisé des `LEFT JOIN` stratégiques pour trouver ce qui "manquait". Par exemple, pour trouver les formations vides, je lie les formations aux inscriptions, et je cherche là où l'étudiant `IS NULL`.

J'ai aussi utilisé pas mal de fonctions d'agrégation (`AVG` pour les moyennes, `COUNT` pour compter les effectifs) et même un `CASE WHEN` pour classer automatiquement le niveau des étudiants selon leurs notes.

## Ma réflexion sur la Sécurité, la Sauvegarde et le NoSQL

Pour aller un peu plus loin que le simple code SQL, voici comment je vois l'évolution de cette base :

**1. Sécurité et gestion des droits**
Il ne faut pas que tout le monde ait accès à tout. Dans mon fichier `05_securite.sql`, j'ai créé des profils types :
* La direction a le droit de tout lire et modifier.
* Les intervenants n'ont le droit que de lire les listes d'étudiants et de modifier la table `Evaluation` pour mettre leurs notes.

**2. Stratégie de sauvegarde**
Pas de script complexe ici, le plus sûr et le plus standard reste d'utiliser l'utilitaire natif `pg_dump` de PostgreSQL. L'idée serait de programmer une tâche automatique sur le serveur (via un cron job) pour exporter la base tous les soirs dans un fichier `.sql`. En cas de crash, un simple `psql` permet de tout restaurer.

**3. L'intégration NoSQL** 
Pour gérer cela, j'ai intégré une base NoSQL orientée document (MongoDB). Vous trouverez dans le fichier `06_integration_nosql.js` la création concrète des collections pour les évaluations libres et les logs. J'y utilise des documents JSON très flexibles, en gardant simplement un attribut (`id_etudiant_sql`) pour faire le pont avec ma base PostgreSQL principale !