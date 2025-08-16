Server [localhost]:
Database [postgres]:
Port [1700]:
Username [postgres]:
Mot de passe pour l'utilisateur postgres :

psql (17.5)
Attention : l'encodage console (437) diffère de l'encodage Windows (1252).
            Les caractères 8 bits peuvent ne pas fonctionner correctement.
            Voir la section « Notes aux utilisateurs de Windows » de la page
            référence de psql pour les détails.
Saisissez « help » pour l'aide.

postgres=# \l
                                                                      Liste des bases de donnΘes
            Nom            | PropriΘtaire | Encodage | Fournisseur de locale |  Collationnement   |    Type caract.    | Locale | RΦgles ICU : |    Droits d'accΦs
---------------------------+--------------+----------+-----------------------+--------------------+--------------------+--------+--------------+-----------------------
 emma                      | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              |
 nom_de_la_base_de_donnees | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              |
 postgres                  | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              |
 suivi_presences           | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              |
 template0                 | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              | =c/postgres          +
                           |              |          |                       |                    |                    |        |              | postgres=CTc/postgres
 template1                 | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              | =c/postgres          +
                           |              |          |                       |                    |                    |        |              | postgres=CTc/postgres
 tur                       | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              |
(7 lignes)


postgres=# DROP DATABASE IF EXISTS emma;
DROP DATABASE
postgres=# DROP DATABASE IF EXISTS nom_de_la_base_de_donnees;
DROP DATABASE
postgres=# DROP DATABASE IF EXISTS suivi_presences;
DROP DATABASE
postgres=# DROP DATABASE IF EXISTS tur;
DROP DATABASE
postgres=# \l
                                                              Liste des bases de donnΘes
    Nom    | PropriΘtaire | Encodage | Fournisseur de locale |  Collationnement   |    Type caract.    | Locale | RΦgles ICU : |    Droits d'accΦs
-----------+--------------+----------+-----------------------+--------------------+--------------------+--------+--------------+-----------------------
 postgres  | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              |
 template0 | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              | =c/postgres          +
           |              |          |                       |                    |                    |        |              | postgres=CTc/postgres
 template1 | postgres     | UTF8     | libc                  | French_France.1252 | French_France.1252 |        |              | =c/postgres          +
           |              |          |                       |                    |                    |        |              | postgres=CTc/postgres
(3 lignes)


postgres=# CREATE DATABASE suivi_presences;
CREATE DATABASE
postgres=# \c suivi_presences;
Vous êtes maintenant connecté à la base de données « suivi_presences » en tant qu'utilisateur « postgres ».
suivi_presences=# CREATE TABLE roles (
suivi_presences(#     id SERIAL PRIMARY KEY,
suivi_presences(#     nom_role VARCHAR(50) NOT NULL UNIQUE
suivi_presences(# );
CREATE TABLE
suivi_presences=# CREATE TABLE cohortes (
suivi_presences(#     id SERIAL PRIMARY KEY,
suivi_presences(#     nom_cohorte VARCHAR(50) NOT NULL UNIQUE
suivi_presences(# );
CREATE TABLE
suivi_presences=# CREATE TABLE formations (
suivi_presences(#     id SERIAL PRIMARY KEY,
suivi_presences(#     nom_formation VARCHAR(100) NOT NULL UNIQUE
suivi_presences(# );
CREATE TABLE
suivi_presences=# CREATE TABLE salles (
suivi_presences(#     id SERIAL PRIMARY KEY,
suivi_presences(#     nom_salle VARCHAR(50) NOT NULL UNIQUE,
suivi_presences(#     capacite INT CHECK (capacite > 0)
suivi_presences(# );
CREATE TABLE
suivi_presences=# CREATE TABLE utilisateurs (
suivi_presences(#     id SERIAL PRIMARY KEY,
suivi_presences(#     nom VARCHAR(50) NOT NULL,
suivi_presences(#     prenom VARCHAR(50) NOT NULL,
suivi_presences(#     email VARCHAR(100) NOT NULL UNIQUE,
suivi_presences(#     id_role INT NOT NULL REFERENCES roles(id) ON DELETE RESTRICT,
suivi_presences(#     id_cohorte INT REFERENCES cohortes(id) ON DELETE SET NULL
suivi_presences(# );
CREATE TABLE
suivi_presences=# CREATE TABLE presences (
suivi_presences(#     id SERIAL PRIMARY KEY,
suivi_presences(#     id_utilisateur INT NOT NULL REFERENCES utilisateurs(id) ON DELETE CASCADE,
suivi_presences(#     date_presence DATE NOT NULL,
suivi_presences(#     statut VARCHAR(20) NOT NULL CHECK (statut IN ('Présent', 'Absent', 'En retard')),
suivi_presences(#     id_salle INT REFERENCES salles(id) ON DELETE SET NULL
suivi_presences(# );
CREATE TABLE
suivi_presences=# CREATE TABLE justifications (
suivi_presences(#     id SERIAL PRIMARY KEY,
suivi_presences(#     id_presence INT NOT NULL REFERENCES presences(id) ON DELETE CASCADE,
suivi_presences(#     motif TEXT NOT NULL,
suivi_presences(#     statut VARCHAR(20) NOT NULL CHECK (statut IN ('Acceptée', 'Refusée', 'En attente'))
suivi_presences(# );
CREATE TABLE
suivi_presences=# INSERT INTO roles (nom_role) VALUES
suivi_presences-# ('Admin'), ('Formateur'), ('Apprenant');
INSERT 0 3
suivi_presences=# INSERT INTO cohortes (nom_cohorte) VALUES
suivi_presences-# ('Cohorte 1'), ('Cohorte 2');
INSERT 0 2
suivi_presences=# INSERT INTO formations (nom_formation) VALUES
suivi_presences-# ('Développement Web'), ('Data Science');
INSERT 0 2
suivi_presences=# INSERT INTO salles (nom_salle, capacite) VALUES
suivi_presences-# ('Salle A', 30),
suivi_presences-# ('Salle B', 25),
suivi_presences-# ('Salle C', 20);
INSERT 0 3
suivi_presences=# INSERT INTO utilisateurs (nom, prenom, email, id_role, id_cohorte) VALUES
suivi_presences-# ('Dupont', 'Jean', 'jean.dupont@mail.com', 3, 1),
suivi_presences-# ('Martin', 'Claire', 'claire.martin@mail.com', 3, 1),
suivi_presences-# ('Durand', 'Paul', 'paul.durand@mail.com', 3, 2),
suivi_presences-# ('Lemoine', 'Sophie', 'sophie.lemoine@mail.com', 2, NULL),
suivi_presences-# ('Admin', 'Root', 'admin@mail.com', 1, NULL);
INSERT 0 5
suivi_presences=# INSERT INTO presences (id_utilisateur, date_presence, statut, id_salle) VALUES
suivi_presences-# (1, '2025-08-10', 'Présent', 1),
suivi_presences-# (2, '2025-08-10', 'En retard', 1),
suivi_presences-# (3, '2025-08-10', 'Absent', 2),
suivi_presences-# (1, '2025-08-11', 'Absent', 1),
suivi_presences-# (2, '2025-08-11', 'Présent', 1),
suivi_presences-# (3, '2025-08-11', 'En retard', 2);
INSERT 0 6
suivi_presences=# INSERT INTO justifications (id_presence, motif, statut) VALUES
suivi_presences-# (4, 'Maladie', 'Acceptée'),
suivi_presences-# (3, 'Problème de transport', 'En attente');
INSERT 0 2
suivi_presences=# SELECT u.nom, u.prenom, r.nom_role, c.nom_cohorte
suivi_presences-# FROM utilisateurs u
suivi_presences-# JOIN roles r ON u.id_role = r.id
suivi_presences-# LEFT JOIN cohortes c ON u.id_cohorte = c.id;
   nom   | prenom | nom_role  | nom_cohorte
---------+--------+-----------+-------------
 Dupont  | Jean   | Apprenant | Cohorte 1
 Martin  | Claire | Apprenant | Cohorte 1
 Durand  | Paul   | Apprenant | Cohorte 2
 Lemoine | Sophie | Formateur |
 Admin   | Root   | Admin     |
(5 lignes)


suivi_presences=# SELECT u.nom, u.prenom, p.date_presence, p.statut
suivi_presences-# FROM presences p
suivi_presences-# JOIN utilisateurs u ON p.id_utilisateur = u.id
suivi_presences-# WHERE u.nom = 'Dupont' AND p.date_presence BETWEEN '2025-08-10' AND '2025-08-15';
  nom   | prenom | date_presence | statut
--------+--------+---------------+---------
 Dupont | Jean   | 2025-08-10    | Présent
 Dupont | Jean   | 2025-08-11    | Absent
(2 lignes)


suivi_presences=# SELECT u.nom, u.prenom, COUNT(*) AS nb_retards
suivi_presences-# FROM presences p
suivi_presences-# JOIN utilisateurs u ON p.id_utilisateur = u.id
suivi_presences-# WHERE p.statut = 'En retard'
suivi_presences-# GROUP BY u.nom, u.prenom;
  nom   | prenom | nb_retards
--------+--------+------------
 Durand | Paul   |          1
 Martin | Claire |          1
(2 lignes)


suivi_presences=# SELECT u.nom, u.prenom, j.motif, j.statut
suivi_presences-# FROM justifications j
suivi_presences-# JOIN presences p ON j.id_presence = p.id
suivi_presences-# JOIN utilisateurs u ON p.id_utilisateur = u.id
suivi_presences-# WHERE p.statut = 'Absent';
  nom   | prenom |         motif         |   statut
--------+--------+-----------------------+------------
 Dupont | Jean   | Maladie               | Acceptée
 Durand | Paul   | Problème de transport | En attente
(2 lignes)


suivi_presences=# SELECT c.nom_cohorte,
suivi_presences-#        ROUND(100.0 * SUM(CASE WHEN p.statut = 'Présent' THEN 1 ELSE 0 END) / COUNT(*), 2) AS taux_presence
suivi_presences-# FROM presences p
suivi_presences-# JOIN utilisateurs u ON p.id_utilisateur = u.id
suivi_presences-# JOIN cohortes c ON u.id_cohorte = c.id
suivi_presences-# GROUP BY c.nom_cohorte;
 nom_cohorte | taux_presence
-------------+---------------
 Cohorte 1   |         50.00
 Cohorte 2   |          0.00
(2 lignes)


suivi_presences=# UPDATE justifications
suivi_presences-# SET statut = 'Refusée'
suivi_presences-# WHERE id = 2;
UPDATE 1
suivi_presences=# UPDATE presences
suivi_presences-# SET statut = 'Présent'
suivi_presences-# WHERE id = 4;
UPDATE 1
suivi_presences=# DELETE FROM justifications
suivi_presences-# WHERE id = 2;
DELETE 1
suivi_presences=#