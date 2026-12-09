-- ==========================================================
-- TP LSQL - DAII L2 (2026-2027) - EMIT Fianarantsoa
-- Exercice 1 : Gestion d'un hôpital
-- ==========================================================

-- Contexte du projet :
-- Projet : gestion d'un service de chirurgie dans un hôpital.
-- On suit les malades, les chirurgiens, l'occupation des lits par les malades
-- et les opérations réalisées (qui opère qui, quand, pour quelle intervention).

-- ----------------------------------------------------------
-- 1) Création de la base de données
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS bd_hopital;
CREATE DATABASE bd_hopital CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_hopital;

-- ----------------------------------------------------------
-- 2) Création des tables
--    (on crée d'abord les tables "parents", puis celles qui les référencent)
-- ----------------------------------------------------------
CREATE TABLE malade (
    code_mal INT NOT NULL,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    adresse VARCHAR(100),
    tel VARCHAR(20),
    CONSTRAINT pk_malade PRIMARY KEY (code_mal)
);

CREATE TABLE chirurg (
    code_ch INT NOT NULL,
    nom VARCHAR(60) NOT NULL,
    specialite VARCHAR(50),
    CONSTRAINT pk_chirurg PRIMARY KEY (code_ch)
);

CREATE TABLE occupe (
    code_mal INT NOT NULL,
    date_deb DATE NOT NULL,
    date_fin DATE,
    num_lit INT NOT NULL,
    CONSTRAINT pk_occupe PRIMARY KEY (code_mal, date_deb),
    CONSTRAINT fk_occupe_malade FOREIGN KEY (code_mal) REFERENCES malade (code_mal)
);

CREATE TABLE opere (
    code_ch INT NOT NULL,
    code_mal INT NOT NULL,
    date_op DATE NOT NULL,
    nature VARCHAR(60) NOT NULL,
    heure TIME,
    CONSTRAINT pk_opere PRIMARY KEY (code_ch, code_mal, date_op),
    CONSTRAINT fk_opere_chirurg FOREIGN KEY (code_ch) REFERENCES chirurg (code_ch),
    CONSTRAINT fk_opere_malade FOREIGN KEY (code_mal) REFERENCES malade (code_mal)
);

-- ----------------------------------------------------------
-- 3) Structure des tables créées
-- ----------------------------------------------------------
DESCRIBE malade;
DESCRIBE chirurg;
DESCRIBE occupe;
DESCRIBE opere;

-- ----------------------------------------------------------
-- 4) Insertion de 25 enregistrements dans chaque table
-- ----------------------------------------------------------

INSERT INTO malade (code_mal, nom, prenom, adresse, tel)
VALUES
    (1, 'Andrianarivo', 'Hery', 'Lot 10 Tanambao, Fianarantsoa', '032 50 614 75'),
    (2, 'Rakotoarisoa', 'Tiana', 'Lot 17 Ankofafa, Fianarantsoa', '032 38 715 89'),
    (3, 'Rasoanaivo', 'Voahangy', 'Lot 24 Isaha, Fianarantsoa', '038 83 660 72'),
    (4, 'Randrianasolo', 'Naina', 'Lot 31 Antaninarenina, Fianarantsoa', '038 40 102 88'),
    (5, 'Ratsimbazafy', 'Tahina', 'Lot 38 Analakely, Fianarantsoa', '032 24 394 22'),
    (6, 'Razafindrakoto', 'Mialy', 'Lot 45 Ambohimena, Fianarantsoa', '038 11 934 97'),
    (7, 'Rakotomalala', 'Anja', 'Lot 52 Andrainjato, Fianarantsoa', '038 96 421 36'),
    (8, 'Andriamanana', 'Ando', 'Lot 59 Soaray, Fianarantsoa', '038 42 456 55'),
    (9, 'Rasolofo', 'Volatiana', 'Lot 66 Ambatolahikosoa, Fianarantsoa', '038 75 753 19'),
    (10, 'Ravelomanana', 'Faly', 'Lot 73 Mahamanina, Fianarantsoa', '034 21 670 78'),
    (11, 'Rajaonarison', 'Lalaina', 'Lot 80 Tanambao, Fianarantsoa', '034 46 568 28'),
    (12, 'Razanamahefa', 'Fidy', 'Lot 87 Ankofafa, Fianarantsoa', '034 13 968 57'),
    (13, 'Randriamampionona', 'Santatra', 'Lot 94 Isaha, Fianarantsoa', '034 69 532 21'),
    (14, 'Rakotonirina', 'Sitraka', 'Lot 11 Antaninarenina, Fianarantsoa', '038 84 667 73'),
    (15, 'Rabemananjara', 'Aina', 'Lot 18 Analakely, Fianarantsoa', '032 64 618 86'),
    (16, 'Andrianjafy', 'Miora', 'Lot 25 Ambohimena, Fianarantsoa', '038 60 637 43'),
    (17, 'Ramanantsoa', 'Nirina', 'Lot 32 Andrainjato, Fianarantsoa', '038 82 590 75'),
    (18, 'Raharison', 'Niry', 'Lot 39 Soaray, Fianarantsoa', '032 83 329 26'),
    (19, 'Rafanomezana', 'Mamy', 'Lot 46 Ambatolahikosoa, Fianarantsoa', '032 76 786 23'),
    (20, 'Randrianarisoa', 'Haja', 'Lot 53 Mahamanina, Fianarantsoa', '038 70 245 71'),
    (21, 'Rakotovao', 'Toky', 'Lot 60 Tanambao, Fianarantsoa', '033 25 741 99'),
    (22, 'Ravelojaona', 'Ony', 'Lot 67 Ankofafa, Fianarantsoa', '038 96 580 79'),
    (23, 'Rasamoelina', 'Fenitra', 'Lot 74 Isaha, Fianarantsoa', '034 81 511 95'),
    (24, 'Razafimahatratra', 'Koloina', 'Lot 81 Antaninarenina, Fianarantsoa', '034 80 918 92'),
    (25, 'Andriantsoa', 'Liva', 'Lot 88 Analakely, Fianarantsoa', '038 61 543 35');

INSERT INTO chirurg (code_ch, nom, specialite)
VALUES
    (1, 'Andrianarivo Hery', 'Cardiologie'),
    (2, 'Andriamanana Santatra', 'Orthopédie'),
    (3, 'Rabemananjara Liva', 'Neurochirurgie'),
    (4, 'Ravelojaona Fidy', 'Chirurgie viscérale'),
    (5, 'Randrianasolo Koloina', 'Urologie'),
    (6, 'Rajaonarison Lalaina', 'Ophtalmologie'),
    (7, 'Raharison Fenitra', 'Gynécologie'),
    (8, 'Andriantsoa Faly', 'Chirurgie pédiatrique'),
    (9, 'Rakotomalala Ony', 'ORL'),
    (10, 'Rakotonirina Volatiana', 'Chirurgie plastique'),
    (11, 'Rakotovao Toky', 'Chirurgie thoracique'),
    (12, 'Rasoanaivo Ando', 'Chirurgie vasculaire'),
    (13, 'Ravelomanana Haja', 'Cardiologie'),
    (14, 'Ramanantsoa Anja', 'Orthopédie'),
    (15, 'Razafimahatratra Mamy', 'Neurochirurgie'),
    (16, 'Razafindrakoto Mialy', 'Chirurgie viscérale'),
    (17, 'Randriamampionona Niry', 'Urologie'),
    (18, 'Randrianarisoa Tahina', 'Ophtalmologie'),
    (19, 'Rakotoarisoa Nirina', 'Gynécologie'),
    (20, 'Rasolofo Naina', 'Chirurgie pédiatrique'),
    (21, 'Andrianjafy Miora', 'ORL'),
    (22, 'Rasamoelina Voahangy', 'Chirurgie plastique'),
    (23, 'Ratsimbazafy Aina', 'Chirurgie thoracique'),
    (24, 'Razanamahefa Tiana', 'Chirurgie vasculaire'),
    (25, 'Rafanomezana Sitraka', 'Cardiologie');

INSERT INTO occupe (code_mal, date_deb, date_fin, num_lit)
VALUES
    (1, '2026-10-08', '2026-10-15', 1),
    (2, '2026-09-20', '2026-10-03', 2),
    (3, '2026-11-06', '2026-11-16', 3),
    (4, '2026-10-04', '2026-10-18', 4),
    (5, '2026-11-05', '2026-11-20', 5),
    (6, '2026-11-11', '2026-11-24', 6),
    (7, '2026-10-11', '2026-10-21', 7),
    (8, '2026-11-28', '2026-12-12', 8),
    (9, '2026-10-28', '2026-11-02', 9),
    (10, '2026-09-09', '2026-09-22', 10),
    (11, '2026-10-18', '2026-10-22', 11),
    (12, '2026-09-19', '2026-09-29', 12),
    (13, '2026-09-01', '2026-09-11', 13),
    (14, '2026-11-18', '2026-12-03', 14),
    (15, '2026-09-16', '2026-09-28', 15),
    (16, '2026-11-25', '2026-12-10', 16),
    (17, '2026-09-20', '2026-09-23', 17),
    (18, '2026-11-28', '2026-12-12', 18),
    (19, '2026-10-31', '2026-11-12', 19),
    (20, '2026-09-11', '2026-09-20', 20),
    (21, '2026-09-18', '2026-10-03', 21),
    (22, '2026-11-04', '2026-11-13', 22),
    (23, '2026-11-06', '2026-11-21', 23),
    (24, '2026-09-02', '2026-09-06', 24),
    (25, '2026-09-07', '2026-09-15', 25);

INSERT INTO opere (code_ch, code_mal, date_op, nature, heure)
VALUES
    (1, 1, '2026-10-09', 'Appendicectomie', '07:00:00'),
    (8, 2, '2026-09-21', 'Hernie inguinale', '16:30:00'),
    (15, 3, '2026-11-07', 'Cholécystectomie', '12:00:00'),
    (22, 4, '2026-10-05', 'Pontage coronarien', '14:30:00'),
    (4, 5, '2026-11-06', 'Prothèse de hanche', '14:30:00'),
    (11, 6, '2026-11-12', 'Césarienne', '07:30:00'),
    (18, 7, '2026-10-12', 'Ablation de la thyroïde', '08:30:00'),
    (25, 8, '2026-11-29', 'Cataracte', '15:30:00'),
    (7, 9, '2026-10-29', 'Amygdalectomie', '13:30:00'),
    (14, 10, '2026-09-10', 'Néphrectomie', '11:30:00'),
    (21, 11, '2026-10-19', 'Réduction de fracture', '10:30:00'),
    (3, 12, '2026-09-20', 'Hystérectomie', '07:00:00'),
    (10, 13, '2026-09-02', 'Appendicectomie', '16:00:00'),
    (17, 14, '2026-11-19', 'Hernie inguinale', '10:00:00'),
    (24, 15, '2026-09-17', 'Cholécystectomie', '07:30:00'),
    (6, 16, '2026-11-26', 'Pontage coronarien', '17:30:00'),
    (13, 17, '2026-09-21', 'Prothèse de hanche', '12:30:00'),
    (20, 18, '2026-11-29', 'Césarienne', '09:00:00'),
    (2, 19, '2026-11-01', 'Ablation de la thyroïde', '09:30:00'),
    (9, 20, '2026-09-12', 'Cataracte', '17:00:00'),
    (16, 21, '2026-09-19', 'Amygdalectomie', '16:30:00'),
    (23, 22, '2026-11-05', 'Néphrectomie', '13:00:00'),
    (5, 23, '2026-11-07', 'Réduction de fracture', '10:30:00'),
    (12, 24, '2026-09-03', 'Hystérectomie', '13:00:00'),
    (19, 25, '2026-09-08', 'Appendicectomie', '17:30:00');

-- ----------------------------------------------------------
-- 5) Affichage des données de toutes les tables
-- ----------------------------------------------------------
SELECT * FROM malade;
SELECT * FROM chirurg;
SELECT * FROM occupe;
SELECT * FROM opere;

-- ----------------------------------------------------------
-- 6) Affichage de quelques colonnes de chaque table
-- ----------------------------------------------------------
SELECT nom, prenom, tel FROM malade;
SELECT nom, specialite FROM chirurg;
SELECT code_mal, num_lit, date_deb FROM occupe;
SELECT nature, date_op, heure FROM opere;

-- ----------------------------------------------------------
-- 7) Modification des tables (ajout ou changement d'une colonne)
-- ----------------------------------------------------------
-- malade : on ajoute la date de naissance
ALTER TABLE malade
    ADD COLUMN date_naissance DATE;
DESCRIBE malade;

-- chirurg : on agrandit la colonne specialite
ALTER TABLE chirurg
    MODIFY specialite VARCHAR(80) NOT NULL;
DESCRIBE chirurg;

-- occupe : on ajoute l'étage du lit
ALTER TABLE occupe
    ADD COLUMN etage INT DEFAULT 1;
DESCRIBE occupe;

-- opere : on ajoute la durée de l'opération (en minutes)
ALTER TABLE opere
    ADD COLUMN duree_minutes INT;
DESCRIBE opere;

