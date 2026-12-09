-- ==========================================================
-- TP LSQL - DAII L2 (2026-2027) - EMIT Fianarantsoa
-- Exercice 3 : Consommation de boissons
-- ==========================================================

-- Contexte du projet :
-- Projet : suivi de la consommation de boissons.
-- On enregistre les boissons (origine, date de fabrication, concentration d'alcool),
-- les buveurs, et les quantités de chaque boisson bues par chaque buveur.

-- ----------------------------------------------------------
-- 1) Création de la base de données
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS bd_boissons;
CREATE DATABASE bd_boissons CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_boissons;

-- ----------------------------------------------------------
-- 2) Création des tables
--    (on crée d'abord les tables "parents", puis celles qui les référencent)
-- ----------------------------------------------------------
CREATE TABLE boisson (
    n_bois INT NOT NULL,
    origine VARCHAR(40) NOT NULL,
    date_fab DATE,
    concentration DECIMAL(4,1) NOT NULL DEFAULT 0,
    CONSTRAINT pk_boisson PRIMARY KEY (n_bois)
);

CREATE TABLE buveur (
    n_buv INT NOT NULL,
    nom VARCHAR(60) NOT NULL,
    adresse VARCHAR(100),
    CONSTRAINT pk_buveur PRIMARY KEY (n_buv)
);

CREATE TABLE bus (
    n_buv INT NOT NULL,
    n_bois INT NOT NULL,
    quantite INT NOT NULL,
    CONSTRAINT pk_bus PRIMARY KEY (n_buv, n_bois),
    CONSTRAINT fk_bus_buveur FOREIGN KEY (n_buv) REFERENCES buveur (n_buv),
    CONSTRAINT fk_bus_boisson FOREIGN KEY (n_bois) REFERENCES boisson (n_bois)
);

-- ----------------------------------------------------------
-- 3) Structure des tables créées
-- ----------------------------------------------------------
DESCRIBE boisson;
DESCRIBE buveur;
DESCRIBE bus;

-- ----------------------------------------------------------
-- 4) Insertion de 25 enregistrements dans chaque table
-- ----------------------------------------------------------

INSERT INTO boisson (n_bois, origine, date_fab, concentration)
VALUES
    (1, 'Madagascar', '2024-05-03', 12),
    (2, 'France', '2025-01-14', 2.5),
    (3, 'Afrique du Sud', '2025-10-04', 6.5),
    (4, 'Maurice', '2024-05-10', 6.5),
    (5, 'Italie', '2025-10-06', 4.5),
    (6, 'Espagne', '2025-06-18', 6.5),
    (7, 'Portugal', '2024-05-08', 0),
    (8, 'Réunion', '2026-04-23', 6.5),
    (9, 'Allemagne', '2026-04-28', 0),
    (10, 'Belgique', '2024-04-27', 2.5),
    (11, 'Madagascar', '2025-04-26', 0),
    (12, 'France', '2025-09-26', 2.5),
    (13, 'Afrique du Sud', '2024-07-11', 40),
    (14, 'Maurice', '2025-12-18', 12),
    (15, 'Italie', '2026-07-22', 0),
    (16, 'Espagne', '2026-04-07', 12),
    (17, 'Portugal', '2025-03-17', 14),
    (18, 'Réunion', '2026-05-22', 2.5),
    (19, 'Allemagne', '2026-02-05', 40),
    (20, 'Belgique', '2025-05-30', 13.5),
    (21, 'Madagascar', '2025-08-20', 12),
    (22, 'France', '2024-04-28', 13.5),
    (23, 'Afrique du Sud', '2024-02-18', 6.5),
    (24, 'Maurice', '2025-11-07', 6.5),
    (25, 'Italie', '2024-09-07', 6.5);

INSERT INTO buveur (n_buv, nom, adresse)
VALUES
    (1, 'Andrianarivo Hery', 'Lot 10 Tanambao, Fianarantsoa'),
    (2, 'Randrianasolo Haja', 'Lot 17 Ankofafa, Antananarivo'),
    (3, 'Rakotomalala Sitraka', 'Lot 24 Isaha, Antsirabe'),
    (4, 'Ravelomanana Ando', 'Lot 31 Antaninarenina, Toamasina'),
    (5, 'Randriamampionona Tiana', 'Lot 38 Analakely, Mahajanga'),
    (6, 'Andrianjafy Toky', 'Lot 45 Ambohimena, Toliara'),
    (7, 'Rafanomezana Aina', 'Lot 52 Andrainjato, Antsiranana'),
    (8, 'Ravelojaona Volatiana', 'Lot 59 Soaray, Fianarantsoa'),
    (9, 'Andriantsoa Voahangy', 'Lot 66 Ambatolahikosoa, Antananarivo'),
    (10, 'Rasoanaivo Ony', 'Lot 73 Mahamanina, Antsirabe'),
    (11, 'Razafindrakoto Miora', 'Lot 80 Tanambao, Toamasina'),
    (12, 'Rasolofo Faly', 'Lot 87 Ankofafa, Mahajanga'),
    (13, 'Razanamahefa Naina', 'Lot 94 Isaha, Toliara'),
    (14, 'Rabemananjara Fenitra', 'Lot 11 Antaninarenina, Antsiranana'),
    (15, 'Raharison Nirina', 'Lot 18 Analakely, Fianarantsoa'),
    (16, 'Rakotovao Lalaina', 'Lot 25 Ambohimena, Antananarivo'),
    (17, 'Razafimahatratra Tahina', 'Lot 32 Andrainjato, Antsirabe'),
    (18, 'Rakotoarisoa Koloina', 'Lot 39 Soaray, Toamasina'),
    (19, 'Ratsimbazafy Niry', 'Lot 46 Ambatolahikosoa, Mahajanga'),
    (20, 'Andriamanana Fidy', 'Lot 53 Mahamanina, Toliara'),
    (21, 'Rajaonarison Mialy', 'Lot 60 Tanambao, Antsiranana'),
    (22, 'Rakotonirina Liva', 'Lot 67 Ankofafa, Fianarantsoa'),
    (23, 'Ramanantsoa Mamy', 'Lot 74 Isaha, Antananarivo'),
    (24, 'Randrianarisoa Santatra', 'Lot 81 Antaninarenina, Antsirabe'),
    (25, 'Rasamoelina Anja', 'Lot 88 Analakely, Toamasina');

INSERT INTO bus (n_buv, n_bois, quantite)
VALUES
    (1, 1, 7),
    (2, 5, 6),
    (3, 9, 10),
    (4, 13, 1),
    (5, 17, 9),
    (6, 21, 6),
    (7, 25, 4),
    (8, 4, 9),
    (9, 8, 1),
    (10, 12, 12),
    (11, 16, 2),
    (12, 20, 3),
    (13, 24, 10),
    (14, 3, 2),
    (15, 7, 2),
    (16, 11, 1),
    (17, 15, 3),
    (18, 19, 9),
    (19, 23, 6),
    (20, 2, 10),
    (21, 6, 11),
    (22, 10, 11),
    (23, 14, 5),
    (24, 18, 1),
    (25, 22, 7);

-- ----------------------------------------------------------
-- 5) Affichage des données de toutes les tables
-- ----------------------------------------------------------
SELECT * FROM boisson;
SELECT * FROM buveur;
SELECT * FROM bus;

-- ----------------------------------------------------------
-- 6) Affichage de quelques colonnes de chaque table
-- ----------------------------------------------------------
SELECT origine, concentration FROM boisson;
SELECT nom, adresse FROM buveur;
SELECT n_buv, n_bois, quantite FROM bus;

-- ----------------------------------------------------------
-- 7) Modification des tables (ajout ou changement d'une colonne)
-- ----------------------------------------------------------
-- boisson : on ajoute le nom commercial
ALTER TABLE boisson
    ADD COLUMN nom_boisson VARCHAR(50);
DESCRIBE boisson;

-- buveur : on ajoute le téléphone
ALTER TABLE buveur
    ADD COLUMN tel VARCHAR(20);
DESCRIBE buveur;

-- bus : on ajoute la date de consommation
ALTER TABLE bus
    ADD COLUMN date_conso DATE;
DESCRIBE bus;

