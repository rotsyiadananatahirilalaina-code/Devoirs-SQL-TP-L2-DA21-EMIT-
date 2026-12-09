-- ==========================================================
-- TP LSQL - DAII L2 (2026-2027) - EMIT Fianarantsoa
-- Exercice 6 : Gestion des ventes (clients, vendeurs, articles)
-- ==========================================================

-- Contexte du projet :
-- Projet : gestion des ventes d'un magasin de fournitures et de matériel informatique.
-- Chaque commande est passée par un client et traitée par un vendeur,
-- et elle contient des lignes de commande (article + quantité).

-- ----------------------------------------------------------
-- 1) Création de la base de données
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS bd_gestion_ventes;
CREATE DATABASE bd_gestion_ventes CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_gestion_ventes;

-- ----------------------------------------------------------
-- 2) Création des tables
--    (on crée d'abord les tables "parents", puis celles qui les référencent)
-- ----------------------------------------------------------
CREATE TABLE client (
    id_cl INT NOT NULL,
    nom VARCHAR(60) NOT NULL,
    adresse VARCHAR(100),
    code_post VARCHAR(10),
    ville VARCHAR(40),
    tel VARCHAR(20),
    CONSTRAINT pk_client PRIMARY KEY (id_cl)
);

CREATE TABLE article (
    id_art INT NOT NULL,
    designation VARCHAR(60) NOT NULL,
    prix_unit DECIMAL(10,2) NOT NULL,
    qte_stock INT NOT NULL DEFAULT 0,
    CONSTRAINT pk_article PRIMARY KEY (id_art)
);

CREATE TABLE vendeur (
    id_vend INT NOT NULL,
    nom_vend VARCHAR(60) NOT NULL,
    quantite INT DEFAULT 0,
    salaire DECIMAL(12,2),
    CONSTRAINT pk_vendeur PRIMARY KEY (id_vend)
);

CREATE TABLE commande (
    n_cde INT NOT NULL,
    id_cl INT NOT NULL,
    id_vend INT NOT NULL,
    date_cde DATE NOT NULL,
    CONSTRAINT pk_commande PRIMARY KEY (n_cde),
    CONSTRAINT fk_commande_client FOREIGN KEY (id_cl) REFERENCES client (id_cl),
    CONSTRAINT fk_commande_vendeur FOREIGN KEY (id_vend) REFERENCES vendeur (id_vend)
);

CREATE TABLE ligne_cde (
    n_cde INT NOT NULL,
    n_ligne INT NOT NULL,
    id_art INT NOT NULL,
    qte_cde INT NOT NULL,
    CONSTRAINT pk_ligne_cde PRIMARY KEY (n_cde, n_ligne),
    CONSTRAINT fk_ligne_cde_commande FOREIGN KEY (n_cde) REFERENCES commande (n_cde),
    CONSTRAINT fk_ligne_cde_article FOREIGN KEY (id_art) REFERENCES article (id_art)
);

-- ----------------------------------------------------------
-- 3) Structure des tables créées
-- ----------------------------------------------------------
DESCRIBE client;
DESCRIBE article;
DESCRIBE vendeur;
DESCRIBE commande;
DESCRIBE ligne_cde;

-- ----------------------------------------------------------
-- 4) Insertion de 25 enregistrements dans chaque table
-- ----------------------------------------------------------

INSERT INTO client (id_cl, nom, adresse, code_post, ville, tel)
VALUES
    (1, 'Andrianarivo Hery', 'Lot 10 Tanambao', '301', 'Fianarantsoa', '034 28 658 90'),
    (2, 'Randrianasolo Haja', 'Lot 17 Ankofafa', '101', 'Antananarivo', '034 39 439 28'),
    (3, 'Rakotomalala Sitraka', 'Lot 24 Isaha', '110', 'Antsirabe', '032 44 400 83'),
    (4, 'Ravelomanana Ando', 'Lot 31 Antaninarenina', '501', 'Toamasina', '038 91 510 61'),
    (5, 'Randriamampionona Tiana', 'Lot 38 Analakely', '401', 'Mahajanga', '032 80 833 52'),
    (6, 'Andrianjafy Toky', 'Lot 45 Ambohimena', '601', 'Toliara', '038 53 197 96'),
    (7, 'Rafanomezana Aina', 'Lot 52 Andrainjato', '201', 'Antsiranana', '038 96 967 91'),
    (8, 'Ravelojaona Volatiana', 'Lot 59 Soaray', '301', 'Fianarantsoa', '033 64 460 92'),
    (9, 'Andriantsoa Voahangy', 'Lot 66 Ambatolahikosoa', '101', 'Antananarivo', '034 17 509 32'),
    (10, 'Rasoanaivo Ony', 'Lot 73 Mahamanina', '110', 'Antsirabe', '032 44 672 99'),
    (11, 'Razafindrakoto Miora', 'Lot 80 Tanambao', '501', 'Toamasina', '034 26 442 84'),
    (12, 'Rasolofo Faly', 'Lot 87 Ankofafa', '401', 'Mahajanga', '038 70 971 71'),
    (13, 'Razanamahefa Naina', 'Lot 94 Isaha', '601', 'Toliara', '034 11 138 38'),
    (14, 'Rabemananjara Fenitra', 'Lot 11 Antaninarenina', '201', 'Antsiranana', '032 94 972 44'),
    (15, 'Raharison Nirina', 'Lot 18 Analakely', '301', 'Fianarantsoa', '034 12 898 36'),
    (16, 'Rakotovao Lalaina', 'Lot 25 Ambohimena', '101', 'Antananarivo', '038 75 383 89'),
    (17, 'Razafimahatratra Tahina', 'Lot 32 Andrainjato', '110', 'Antsirabe', '034 20 669 98'),
    (18, 'Rakotoarisoa Koloina', 'Lot 39 Soaray', '501', 'Toamasina', '033 78 887 11'),
    (19, 'Ratsimbazafy Niry', 'Lot 46 Ambatolahikosoa', '401', 'Mahajanga', '032 29 437 38'),
    (20, 'Andriamanana Fidy', 'Lot 53 Mahamanina', '601', 'Toliara', '038 36 720 96'),
    (21, 'Rajaonarison Mialy', 'Lot 60 Tanambao', '201', 'Antsiranana', '033 49 186 82'),
    (22, 'Rakotonirina Liva', 'Lot 67 Ankofafa', '301', 'Fianarantsoa', '038 76 797 85'),
    (23, 'Ramanantsoa Mamy', 'Lot 74 Isaha', '101', 'Antananarivo', '033 23 128 44'),
    (24, 'Randrianarisoa Santatra', 'Lot 81 Antaninarenina', '110', 'Antsirabe', '038 15 289 80'),
    (25, 'Rasamoelina Anja', 'Lot 88 Analakely', '501', 'Toamasina', '033 70 773 94');

INSERT INTO article (id_art, designation, prix_unit, qte_stock)
VALUES
    (1, 'Clavier USB', 176000, 43),
    (2, 'Souris sans fil', 179000, 40),
    (3, 'Écran 22 pouces', 312000, 61),
    (4, 'Imprimante laser', 132000, 62),
    (5, 'Cartouche d''encre', 169000, 107),
    (6, 'Ramette papier A4', 130000, 4),
    (7, 'Classeur', 331000, 62),
    (8, 'Agrafeuse', 70000, 2),
    (9, 'Calculatrice', 248000, 103),
    (10, 'Clé USB 32 Go', 189000, 32),
    (11, 'Disque dur externe', 388000, 59),
    (12, 'Casque audio', 103000, 47),
    (13, 'Webcam', 142000, 65),
    (14, 'Routeur Wi-Fi', 376000, 51),
    (15, 'Câble HDMI', 157000, 27),
    (16, 'Multiprise', 299000, 6),
    (17, 'Chaise de bureau', 212000, 110),
    (18, 'Bureau', 35000, 92),
    (19, 'Lampe LED', 371000, 82),
    (20, 'Tableau blanc', 340000, 65),
    (21, 'Marqueur', 351000, 68),
    (22, 'Chemise cartonnée', 394000, 109),
    (23, 'Onduleur', 154000, 61),
    (24, 'Tapis de souris', 317000, 11),
    (25, 'Support pour portable', 262000, 66);

INSERT INTO vendeur (id_vend, nom_vend, quantite, salaire)
VALUES
    (1, 'Andrianarivo Hery', 315, 815000),
    (2, 'Andriamanana Tiana', 260, 805000),
    (3, 'Rabemananjara Voahangy', 348, 830000),
    (4, 'Ravelojaona Naina', 194, 630000),
    (5, 'Randrianasolo Tahina', 49, 1115000),
    (6, 'Rajaonarison Mialy', 452, 1420000),
    (7, 'Raharison Anja', 99, 1370000),
    (8, 'Andriantsoa Ando', 141, 1075000),
    (9, 'Rakotomalala Volatiana', 276, 890000),
    (10, 'Rakotonirina Faly', 332, 535000),
    (11, 'Rakotovao Lalaina', 483, 1175000),
    (12, 'Rasoanaivo Fidy', 119, 435000),
    (13, 'Ravelomanana Santatra', 247, 705000),
    (14, 'Ramanantsoa Sitraka', 117, 945000),
    (15, 'Razafimahatratra Aina', 270, 1495000),
    (16, 'Razafindrakoto Miora', 279, 560000),
    (17, 'Randriamampionona Nirina', 273, 670000),
    (18, 'Randrianarisoa Niry', 415, 1500000),
    (19, 'Rakotoarisoa Mamy', 148, 1390000),
    (20, 'Rasolofo Haja', 457, 1315000),
    (21, 'Andrianjafy Toky', 260, 570000),
    (22, 'Rasamoelina Ony', 296, 1265000),
    (23, 'Ratsimbazafy Fenitra', 440, 1495000),
    (24, 'Razanamahefa Koloina', 176, 865000),
    (25, 'Rafanomezana Liva', 343, 900000);

INSERT INTO commande (n_cde, id_cl, id_vend, date_cde)
VALUES
    (1, 1, 1, '2026-10-04'),
    (2, 8, 5, '2026-11-16'),
    (3, 15, 9, '2026-10-08'),
    (4, 22, 13, '2026-04-11'),
    (5, 4, 17, '2026-03-23'),
    (6, 11, 21, '2026-11-11'),
    (7, 18, 25, '2026-10-14'),
    (8, 25, 4, '2026-03-24'),
    (9, 7, 8, '2026-03-19'),
    (10, 14, 12, '2026-03-13'),
    (11, 21, 16, '2026-10-25'),
    (12, 3, 20, '2026-02-05'),
    (13, 10, 24, '2026-01-22'),
    (14, 17, 3, '2026-05-28'),
    (15, 24, 7, '2026-06-07'),
    (16, 6, 11, '2026-04-06'),
    (17, 13, 15, '2026-03-17'),
    (18, 20, 19, '2026-05-21'),
    (19, 2, 23, '2026-10-08'),
    (20, 9, 2, '2026-07-06'),
    (21, 16, 6, '2026-03-11'),
    (22, 23, 10, '2026-08-27'),
    (23, 5, 14, '2026-04-01'),
    (24, 12, 18, '2026-04-10'),
    (25, 19, 22, '2026-02-01');

INSERT INTO ligne_cde (n_cde, n_ligne, id_art, qte_cde)
VALUES
    (1, 1, 1, 6),
    (2, 1, 10, 5),
    (3, 1, 19, 14),
    (4, 1, 3, 20),
    (5, 1, 12, 16),
    (6, 1, 21, 18),
    (7, 1, 5, 1),
    (8, 1, 14, 10),
    (9, 1, 23, 8),
    (10, 1, 7, 17),
    (11, 1, 16, 12),
    (12, 1, 25, 18),
    (13, 1, 9, 3),
    (14, 1, 18, 15),
    (15, 1, 2, 14),
    (16, 1, 11, 5),
    (17, 1, 20, 11),
    (18, 1, 4, 5),
    (19, 1, 13, 17),
    (20, 1, 22, 2),
    (21, 1, 6, 16),
    (22, 1, 15, 1),
    (23, 1, 24, 2),
    (24, 1, 8, 4),
    (25, 1, 17, 12);

-- ----------------------------------------------------------
-- 5) Affichage des données de toutes les tables
-- ----------------------------------------------------------
SELECT * FROM client;
SELECT * FROM article;
SELECT * FROM vendeur;
SELECT * FROM commande;
SELECT * FROM ligne_cde;

-- ----------------------------------------------------------
-- 6) Affichage de quelques colonnes de chaque table
-- ----------------------------------------------------------
SELECT nom, ville, tel FROM client;
SELECT designation, prix_unit FROM article;
SELECT nom_vend, salaire FROM vendeur;
SELECT n_cde, id_cl, date_cde FROM commande;
SELECT n_cde, id_art, qte_cde FROM ligne_cde;

-- ----------------------------------------------------------
-- 7) Modification des tables (ajout ou changement d'une colonne)
-- ----------------------------------------------------------
-- client : on ajoute l'email du client
ALTER TABLE client
    ADD COLUMN email VARCHAR(80);
DESCRIBE client;

-- article : on agrandit la désignation
ALTER TABLE article
    MODIFY designation VARCHAR(100) NOT NULL;
DESCRIBE article;

-- vendeur : on ajoute la date d'embauche
ALTER TABLE vendeur
    ADD COLUMN date_embauche DATE;
DESCRIBE vendeur;

-- commande : on ajoute le mode de paiement
ALTER TABLE commande
    ADD COLUMN mode_paiement VARCHAR(20) DEFAULT 'espèces';
DESCRIBE commande;

-- ligne_cde : on ajoute une remise (en %)
ALTER TABLE ligne_cde
    ADD COLUMN remise DECIMAL(4,2) DEFAULT 0;
DESCRIBE ligne_cde;

