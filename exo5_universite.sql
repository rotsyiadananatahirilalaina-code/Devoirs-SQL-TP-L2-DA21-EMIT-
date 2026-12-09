-- ==========================================================
-- TP LSQL - DAII L2 (2026-2027) - EMIT Fianarantsoa
-- Exercice 5 : Gestion d'une université
-- ==========================================================

-- Contexte du projet :
-- Projet : gestion d'une université.
-- On gère les facultés, les enseignants qui y sont rattachés, les étudiants,
-- leur affectation à un groupe et l'emploi du temps des enseignants.

-- ----------------------------------------------------------
-- 1) Création de la base de données
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS bd_universite;
CREATE DATABASE bd_universite CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_universite;

-- ----------------------------------------------------------
-- 2) Création des tables
--    (on crée d'abord les tables "parents", puis celles qui les référencent)
-- ----------------------------------------------------------
CREATE TABLE faculte (
    nom_fac VARCHAR(50) NOT NULL,
    localite VARCHAR(50),
    recteur VARCHAR(80),
    CONSTRAINT pk_faculte PRIMARY KEY (nom_fac)
);

CREATE TABLE etudiant (
    nom_etud VARCHAR(80) NOT NULL,
    age_etud INT,
    ville VARCHAR(50),
    CONSTRAINT pk_etudiant PRIMARY KEY (nom_etud)
);

CREATE TABLE enseignant (
    nom_ens VARCHAR(80) NOT NULL,
    age_ens INT,
    nom_fac VARCHAR(50) NOT NULL,
    grade VARCHAR(30),
    salaire DECIMAL(12,2),
    CONSTRAINT pk_enseignant PRIMARY KEY (nom_ens),
    CONSTRAINT fk_enseignant_faculte FOREIGN KEY (nom_fac) REFERENCES faculte (nom_fac)
);

CREATE TABLE affectation (
    nom_et VARCHAR(80) NOT NULL,
    groupe VARCHAR(10) NOT NULL,
    CONSTRAINT pk_affectation PRIMARY KEY (nom_et),
    CONSTRAINT fk_affectation_etudiant FOREIGN KEY (nom_et) REFERENCES etudiant (nom_etud)
);

CREATE TABLE emploi_temps (
    nom_ens VARCHAR(80) NOT NULL,
    groupe VARCHAR(10) NOT NULL,
    matiere VARCHAR(50) NOT NULL,
    salle VARCHAR(20),
    jour VARCHAR(10) NOT NULL,
    heure TIME NOT NULL,
    activite_pedag VARCHAR(20),
    CONSTRAINT pk_emploi_temps PRIMARY KEY (nom_ens, groupe, jour, heure),
    CONSTRAINT fk_emploi_temps_enseignant FOREIGN KEY (nom_ens) REFERENCES enseignant (nom_ens)
);

-- ----------------------------------------------------------
-- 3) Structure des tables créées
-- ----------------------------------------------------------
DESCRIBE faculte;
DESCRIBE etudiant;
DESCRIBE enseignant;
DESCRIBE affectation;
DESCRIBE emploi_temps;

-- ----------------------------------------------------------
-- 4) Insertion de 25 enregistrements dans chaque table
-- ----------------------------------------------------------

INSERT INTO faculte (nom_fac, localite, recteur)
VALUES
    ('Sciences', 'Fianarantsoa', 'Pr Andrianarivo Hery'),
    ('Lettres', 'Antananarivo', 'Pr Razanamahefa Tiana'),
    ('Droit', 'Antsirabe', 'Pr Rasamoelina Voahangy'),
    ('Médecine', 'Toamasina', 'Pr Rasolofo Naina'),
    ('Économie', 'Mahajanga', 'Pr Randrianarisoa Tahina'),
    ('Gestion', 'Toliara', 'Pr Razafindrakoto Mialy'),
    ('Informatique', 'Antsiranana', 'Pr Ramanantsoa Anja'),
    ('Agronomie', 'Fianarantsoa', 'Pr Rasoanaivo Ando'),
    ('Polytechnique', 'Antananarivo', 'Pr Rakotonirina Volatiana'),
    ('Théologie', 'Antsirabe', 'Pr Andriantsoa Faly'),
    ('Sociologie', 'Toamasina', 'Pr Rajaonarison Lalaina'),
    ('Histoire', 'Mahajanga', 'Pr Ravelojaona Fidy'),
    ('Géographie', 'Toliara', 'Pr Andriamanana Santatra'),
    ('Philosophie', 'Antsiranana', 'Pr Rafanomezana Sitraka'),
    ('Chimie', 'Fianarantsoa', 'Pr Ratsimbazafy Aina'),
    ('Physique', 'Antananarivo', 'Pr Andrianjafy Miora'),
    ('Mathématiques', 'Antsirabe', 'Pr Rakotoarisoa Nirina'),
    ('Biologie', 'Toamasina', 'Pr Randriamampionona Niry'),
    ('Pharmacie', 'Mahajanga', 'Pr Razafimahatratra Mamy'),
    ('Odontologie', 'Toliara', 'Pr Ravelomanana Haja'),
    ('Arts', 'Antsiranana', 'Pr Rakotovao Toky'),
    ('Langues', 'Fianarantsoa', 'Pr Rakotomalala Ony'),
    ('Éducation', 'Antananarivo', 'Pr Raharison Fenitra'),
    ('Communication', 'Antsirabe', 'Pr Randrianasolo Koloina'),
    ('Tourisme', 'Toamasina', 'Pr Rabemananjara Liva');

INSERT INTO etudiant (nom_etud, age_etud, ville)
VALUES
    ('Andrianarivo Hery', 20, 'Fianarantsoa'),
    ('Rakotoarisoa Niry', 23, 'Ambalavao'),
    ('Rasoanaivo Faly', 26, 'Ambohimahasoa'),
    ('Randrianasolo Tiana', 20, 'Alakamisy'),
    ('Ratsimbazafy Mamy', 20, 'Ambositra'),
    ('Razafindrakoto Lalaina', 18, 'Ihosy'),
    ('Rakotomalala Voahangy', 19, 'Antsirabe'),
    ('Andriamanana Haja', 26, 'Fianarantsoa'),
    ('Rasolofo Fidy', 18, 'Ambalavao'),
    ('Ravelomanana Naina', 23, 'Ambohimahasoa'),
    ('Rajaonarison Toky', 19, 'Alakamisy'),
    ('Razanamahefa Santatra', 23, 'Ambositra'),
    ('Randriamampionona Tahina', 22, 'Ihosy'),
    ('Rakotonirina Ony', 21, 'Antsirabe'),
    ('Rabemananjara Sitraka', 26, 'Fianarantsoa'),
    ('Andrianjafy Mialy', 20, 'Ambalavao'),
    ('Ramanantsoa Fenitra', 21, 'Ambohimahasoa'),
    ('Raharison Aina', 20, 'Alakamisy'),
    ('Rafanomezana Anja', 19, 'Ambositra'),
    ('Randrianarisoa Koloina', 23, 'Ihosy'),
    ('Rakotovao Miora', 25, 'Antsirabe'),
    ('Ravelojaona Ando', 19, 'Fianarantsoa'),
    ('Rasamoelina Liva', 19, 'Ambalavao'),
    ('Razafimahatratra Nirina', 24, 'Ambohimahasoa'),
    ('Andriantsoa Volatiana', 22, 'Alakamisy');

INSERT INTO enseignant (nom_ens, age_ens, nom_fac, grade, salaire)
VALUES
    ('Andrianarivo Hery', 47, 'Sciences', 'Assistant', 670000),
    ('Randrianasolo Haja', 50, 'Lettres', 'Chargé de cours', 1200000),
    ('Rakotomalala Sitraka', 59, 'Droit', 'Maître de conférences', 1650000),
    ('Ravelomanana Ando', 63, 'Médecine', 'Professeur', 2960000),
    ('Randriamampionona Tiana', 43, 'Économie', 'Professeur titulaire', 3450000),
    ('Andrianjafy Toky', 57, 'Gestion', 'Assistant', 970000),
    ('Rafanomezana Aina', 50, 'Informatique', 'Chargé de cours', 950000),
    ('Ravelojaona Volatiana', 32, 'Agronomie', 'Maître de conférences', 1610000),
    ('Andriantsoa Voahangy', 59, 'Polytechnique', 'Professeur', 2690000),
    ('Rasoanaivo Ony', 44, 'Théologie', 'Professeur titulaire', 3280000),
    ('Razafindrakoto Miora', 38, 'Sociologie', 'Assistant', 800000),
    ('Rasolofo Faly', 55, 'Histoire', 'Chargé de cours', 1220000),
    ('Razanamahefa Naina', 63, 'Géographie', 'Maître de conférences', 1920000),
    ('Rabemananjara Fenitra', 48, 'Philosophie', 'Professeur', 2930000),
    ('Raharison Nirina', 53, 'Chimie', 'Professeur titulaire', 3400000),
    ('Rakotovao Lalaina', 39, 'Physique', 'Assistant', 720000),
    ('Razafimahatratra Tahina', 57, 'Mathématiques', 'Chargé de cours', 1040000),
    ('Rakotoarisoa Koloina', 50, 'Biologie', 'Maître de conférences', 1940000),
    ('Ratsimbazafy Niry', 54, 'Pharmacie', 'Professeur', 2780000),
    ('Andriamanana Fidy', 41, 'Odontologie', 'Professeur titulaire', 3190000),
    ('Rajaonarison Mialy', 56, 'Arts', 'Assistant', 960000),
    ('Rakotonirina Liva', 36, 'Langues', 'Chargé de cours', 1170000),
    ('Ramanantsoa Mamy', 45, 'Éducation', 'Maître de conférences', 1920000),
    ('Randrianarisoa Santatra', 35, 'Communication', 'Professeur', 2700000),
    ('Rasamoelina Anja', 45, 'Tourisme', 'Professeur titulaire', 3560000);

INSERT INTO affectation (nom_et, groupe)
VALUES
    ('Andrianarivo Hery', 'G1'),
    ('Rakotoarisoa Niry', 'G2'),
    ('Rasoanaivo Faly', 'G3'),
    ('Randrianasolo Tiana', 'G4'),
    ('Ratsimbazafy Mamy', 'G5'),
    ('Razafindrakoto Lalaina', 'G1'),
    ('Rakotomalala Voahangy', 'G2'),
    ('Andriamanana Haja', 'G3'),
    ('Rasolofo Fidy', 'G4'),
    ('Ravelomanana Naina', 'G5'),
    ('Rajaonarison Toky', 'G1'),
    ('Razanamahefa Santatra', 'G2'),
    ('Randriamampionona Tahina', 'G3'),
    ('Rakotonirina Ony', 'G4'),
    ('Rabemananjara Sitraka', 'G5'),
    ('Andrianjafy Mialy', 'G1'),
    ('Ramanantsoa Fenitra', 'G2'),
    ('Raharison Aina', 'G3'),
    ('Rafanomezana Anja', 'G4'),
    ('Randrianarisoa Koloina', 'G5'),
    ('Rakotovao Miora', 'G1'),
    ('Ravelojaona Ando', 'G2'),
    ('Rasamoelina Liva', 'G3'),
    ('Razafimahatratra Nirina', 'G4'),
    ('Andriantsoa Volatiana', 'G5');

INSERT INTO emploi_temps (nom_ens, groupe, matiere, salle, jour, heure, activite_pedag)
VALUES
    ('Andrianarivo Hery', 'G1', 'Algorithmique', 'Salle 101', 'Lundi', '08:00:00', 'Cours'),
    ('Randrianasolo Haja', 'G2', 'Base de données', 'Salle 102', 'Mardi', '10:00:00', 'TD'),
    ('Rakotomalala Sitraka', 'G3', 'Réseaux', 'Salle 103', 'Mercredi', '14:00:00', 'TP'),
    ('Ravelomanana Ando', 'G4', 'Mathématiques', 'Salle 104', 'Jeudi', '16:00:00', 'Cours'),
    ('Randriamampionona Tiana', 'G5', 'Anglais', 'Salle 105', 'Vendredi', '08:00:00', 'TD'),
    ('Andrianjafy Toky', 'G1', 'Droit civil', 'Salle 106', 'Samedi', '10:00:00', 'TP'),
    ('Rafanomezana Aina', 'G2', 'Comptabilité', 'Salle 107', 'Lundi', '14:00:00', 'Cours'),
    ('Ravelojaona Volatiana', 'G3', 'Physique', 'Salle 108', 'Mardi', '16:00:00', 'TD'),
    ('Andriantsoa Voahangy', 'G4', 'Chimie', 'Salle 109', 'Mercredi', '08:00:00', 'TP'),
    ('Rasoanaivo Ony', 'G5', 'Statistiques', 'Salle 110', 'Jeudi', '10:00:00', 'Cours'),
    ('Razafindrakoto Miora', 'G1', 'Économie', 'Salle 111', 'Vendredi', '14:00:00', 'TD'),
    ('Rasolofo Faly', 'G2', 'Gestion de projet', 'Salle 112', 'Samedi', '16:00:00', 'TP'),
    ('Razanamahefa Naina', 'G3', 'Algorithmique', 'Salle 101', 'Lundi', '08:00:00', 'Cours'),
    ('Rabemananjara Fenitra', 'G4', 'Base de données', 'Salle 102', 'Mardi', '10:00:00', 'TD'),
    ('Raharison Nirina', 'G5', 'Réseaux', 'Salle 103', 'Mercredi', '14:00:00', 'TP'),
    ('Rakotovao Lalaina', 'G1', 'Mathématiques', 'Salle 104', 'Jeudi', '16:00:00', 'Cours'),
    ('Razafimahatratra Tahina', 'G2', 'Anglais', 'Salle 105', 'Vendredi', '08:00:00', 'TD'),
    ('Rakotoarisoa Koloina', 'G3', 'Droit civil', 'Salle 106', 'Samedi', '10:00:00', 'TP'),
    ('Ratsimbazafy Niry', 'G4', 'Comptabilité', 'Salle 107', 'Lundi', '14:00:00', 'Cours'),
    ('Andriamanana Fidy', 'G5', 'Physique', 'Salle 108', 'Mardi', '16:00:00', 'TD'),
    ('Rajaonarison Mialy', 'G1', 'Chimie', 'Salle 109', 'Mercredi', '08:00:00', 'TP'),
    ('Rakotonirina Liva', 'G2', 'Statistiques', 'Salle 110', 'Jeudi', '10:00:00', 'Cours'),
    ('Ramanantsoa Mamy', 'G3', 'Économie', 'Salle 111', 'Vendredi', '14:00:00', 'TD'),
    ('Randrianarisoa Santatra', 'G4', 'Gestion de projet', 'Salle 112', 'Samedi', '16:00:00', 'TP'),
    ('Rasamoelina Anja', 'G5', 'Algorithmique', 'Salle 101', 'Lundi', '08:00:00', 'Cours');

-- ----------------------------------------------------------
-- 5) Affichage des données de toutes les tables
-- ----------------------------------------------------------
SELECT * FROM faculte;
SELECT * FROM etudiant;
SELECT * FROM enseignant;
SELECT * FROM affectation;
SELECT * FROM emploi_temps;

-- ----------------------------------------------------------
-- 6) Affichage de quelques colonnes de chaque table
-- ----------------------------------------------------------
SELECT nom_fac, localite FROM faculte;
SELECT nom_etud, ville FROM etudiant;
SELECT nom_ens, grade, salaire FROM enseignant;
SELECT nom_et, groupe FROM affectation;
SELECT matiere, salle, jour, heure FROM emploi_temps;

-- ----------------------------------------------------------
-- 7) Modification des tables (ajout ou changement d'une colonne)
-- ----------------------------------------------------------
-- faculte : on ajoute l'année de création
ALTER TABLE faculte
    ADD COLUMN annee_creation INT;
DESCRIBE faculte;

-- etudiant : on ajoute l'email de l'étudiant
ALTER TABLE etudiant
    ADD COLUMN email_etud VARCHAR(80);
DESCRIBE etudiant;

-- enseignant : on élargit la colonne grade
ALTER TABLE enseignant
    MODIFY grade VARCHAR(40);
DESCRIBE enseignant;

-- affectation : on ajoute l'année universitaire
ALTER TABLE affectation
    ADD COLUMN annee_univ VARCHAR(9) DEFAULT '2026-2027';
DESCRIBE affectation;

-- emploi_temps : on ajoute la durée de la séance (heures)
ALTER TABLE emploi_temps
    ADD COLUMN duree_heures DECIMAL(3,1) DEFAULT 2.0;
DESCRIBE emploi_temps;

