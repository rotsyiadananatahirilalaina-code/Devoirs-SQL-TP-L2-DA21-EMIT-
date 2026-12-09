-- ==========================================================
-- TP LSQL - DAII L2 (2026-2027) - EMIT Fianarantsoa
-- Exercice 2 : Gestion des commandes clients
-- ==========================================================

-- Contexte du projet :
-- Projet : gestion commerciale d'une petite entreprise de vente d'articles.
-- Les clients passent des commandes, chaque commande est liée à un fournisseur
-- et contient une ou plusieurs lignes (article + quantité commandée).

-- ----------------------------------------------------------
-- 1) Création de la base de données
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS bd_commandes;
CREATE DATABASE bd_commandes CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_commandes;

-- ----------------------------------------------------------
-- 2) Création des tables
--    (on crée d'abord les tables "parents", puis celles qui les référencent)
-- ----------------------------------------------------------
CREATE TABLE client (
    n_cl INT NOT NULL,
    nom_cl VARCHAR(60) NOT NULL,
    adresse_cl VARCHAR(100),
    CONSTRAINT pk_client PRIMARY KEY (n_cl)
);

CREATE TABLE article (
    n_art INT NOT NULL,
    nom_art VARCHAR(60) NOT NULL,
    prix_achat_art DECIMAL(10,2) NOT NULL,
    prix_vente_art DECIMAL(10,2) NOT NULL,
    poids_art DECIMAL(6,2),
    coul_art VARCHAR(20),
    CONSTRAINT pk_article PRIMARY KEY (n_art)
);

CREATE TABLE fournisseur (
    n_four INT NOT NULL,
    nom_four VARCHAR(60) NOT NULL,
    adresse_four VARCHAR(100),
    CONSTRAINT pk_fournisseur PRIMARY KEY (n_four)
);

CREATE TABLE commande (
    n_cde INT NOT NULL,
    n_cl INT NOT NULL,
    date_cde DATE NOT NULL,
    n_four INT NOT NULL,
    CONSTRAINT pk_commande PRIMARY KEY (n_cde),
    CONSTRAINT fk_commande_client FOREIGN KEY (n_cl) REFERENCES client (n_cl),
    CONSTRAINT fk_commande_fournisseur FOREIGN KEY (n_four) REFERENCES fournisseur (n_four)
);

CREATE TABLE ligne_cde (
    n_cde INT NOT NULL,
    n_ligne INT NOT NULL,
    n_art INT NOT NULL,
    qte_cde INT NOT NULL,
    CONSTRAINT pk_ligne_cde PRIMARY KEY (n_cde, n_ligne),
    CONSTRAINT fk_ligne_cde_commande FOREIGN KEY (n_cde) REFERENCES commande (n_cde),
    CONSTRAINT fk_ligne_cde_article FOREIGN KEY (n_art) REFERENCES article (n_art)
);

-- ----------------------------------------------------------
-- 3) Structure des tables créées
-- ----------------------------------------------------------
DESCRIBE client;
DESCRIBE article;
DESCRIBE fournisseur;
DESCRIBE commande;
DESCRIBE ligne_cde;

-- ----------------------------------------------------------
-- 4) Insertion de 25 enregistrements dans chaque table
-- ----------------------------------------------------------

INSERT INTO client (n_cl, nom_cl, adresse_cl)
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

INSERT INTO article (n_art, nom_art, prix_achat_art, prix_vente_art, poids_art, coul_art)
VALUES
    (1, 'Chaise en bois', 5000, 6200, 0.48, 'Rouge'),
    (2, 'Table basse', 62500, 78100, 4.98, 'Bleu'),
    (3, 'Lampe de bureau', 40500, 50600, 6.81, 'Vert'),
    (4, 'Cahier 200 pages', 17500, 21900, 7.51, 'Noir'),
    (5, 'Stylo à bille', 61500, 76900, 8.62, 'Blanc'),
    (6, 'Sac à dos', 23500, 29400, 2.39, 'Jaune'),
    (7, 'Bouteille isotherme', 68500, 85600, 3.18, 'Marron'),
    (8, 'Ventilateur', 45000, 56200, 6.94, 'Gris'),
    (9, 'Bouilloire', 31500, 39400, 10.21, 'Rouge'),
    (10, 'Casserole', 10500, 13100, 8.26, 'Bleu'),
    (11, 'Nappe en coton', 6000, 7500, 3.01, 'Vert'),
    (12, 'Seau en plastique', 24000, 30000, 0.77, 'Noir'),
    (13, 'Natte en raphia', 71500, 89400, 13.97, 'Blanc'),
    (14, 'Panier en raphia', 8000, 10000, 6.83, 'Jaune'),
    (15, 'Chapeau de paille', 26000, 32500, 7.31, 'Marron'),
    (16, 'Marmite', 4500, 5600, 2.02, 'Gris'),
    (17, 'Assiette en faïence', 69500, 86900, 3.36, 'Rouge'),
    (18, 'Verre à eau', 68000, 85000, 13.43, 'Bleu'),
    (19, 'Couverture', 19500, 24400, 2.49, 'Vert'),
    (20, 'Oreiller', 25500, 31900, 5.91, 'Noir'),
    (21, 'Torche rechargeable', 56000, 70000, 8.04, 'Blanc'),
    (22, 'Parapluie', 12000, 15000, 5.81, 'Jaune'),
    (23, 'Balai', 25500, 31900, 5.23, 'Marron'),
    (24, 'Cadenas', 35500, 44400, 7.01, 'Gris'),
    (25, 'Horloge murale', 55000, 68800, 4.39, 'Rouge');

INSERT INTO fournisseur (n_four, nom_four, adresse_four)
VALUES
    (1, 'Ets Andrianarivo', 'Lot 10 Tanambao, Antsirabe'),
    (2, 'Ets Randrianasolo', 'Lot 31 Antaninarenina, Toamasina'),
    (3, 'Ets Rakotomalala', 'Lot 52 Andrainjato, Mahajanga'),
    (4, 'Ets Ravelomanana', 'Lot 73 Mahamanina, Toliara'),
    (5, 'Ets Randriamampionona', 'Lot 94 Isaha, Antsiranana'),
    (6, 'Ets Andrianjafy', 'Lot 25 Ambohimena, Fianarantsoa'),
    (7, 'Ets Rafanomezana', 'Lot 46 Ambatolahikosoa, Antananarivo'),
    (8, 'Ets Ravelojaona', 'Lot 67 Ankofafa, Antsirabe'),
    (9, 'Ets Andriantsoa', 'Lot 88 Analakely, Toamasina'),
    (10, 'Ets Rasoanaivo', 'Lot 19 Soaray, Mahajanga'),
    (11, 'Ets Razafindrakoto', 'Lot 40 Tanambao, Toliara'),
    (12, 'Ets Rasolofo', 'Lot 61 Antaninarenina, Antsiranana'),
    (13, 'Ets Razanamahefa', 'Lot 82 Andrainjato, Fianarantsoa'),
    (14, 'Ets Rabemananjara', 'Lot 13 Mahamanina, Antananarivo'),
    (15, 'Ets Raharison', 'Lot 34 Isaha, Antsirabe'),
    (16, 'Ets Rakotovao', 'Lot 55 Ambohimena, Toamasina'),
    (17, 'Ets Razafimahatratra', 'Lot 76 Ambatolahikosoa, Mahajanga'),
    (18, 'Ets Rakotoarisoa', 'Lot 97 Ankofafa, Toliara'),
    (19, 'Ets Ratsimbazafy', 'Lot 28 Analakely, Antsiranana'),
    (20, 'Ets Andriamanana', 'Lot 49 Soaray, Fianarantsoa'),
    (21, 'Ets Rajaonarison', 'Lot 70 Tanambao, Antananarivo'),
    (22, 'Ets Rakotonirina', 'Lot 91 Antaninarenina, Antsirabe'),
    (23, 'Ets Ramanantsoa', 'Lot 22 Andrainjato, Toamasina'),
    (24, 'Ets Randrianarisoa', 'Lot 43 Mahamanina, Mahajanga'),
    (25, 'Ets Rasamoelina', 'Lot 64 Isaha, Toliara');

INSERT INTO commande (n_cde, n_cl, date_cde, n_four)
VALUES
    (1, 1, '2026-04-05', 1),
    (2, 8, '2026-06-20', 5),
    (3, 15, '2026-09-27', 9),
    (4, 22, '2026-09-08', 13),
    (5, 4, '2026-08-20', 17),
    (6, 11, '2026-03-07', 21),
    (7, 18, '2026-10-01', 25),
    (8, 25, '2026-09-30', 4),
    (9, 7, '2026-05-25', 8),
    (10, 14, '2026-02-22', 12),
    (11, 21, '2026-04-24', 16),
    (12, 3, '2026-05-03', 20),
    (13, 10, '2026-01-07', 24),
    (14, 17, '2026-02-21', 3),
    (15, 24, '2026-08-25', 7),
    (16, 6, '2026-06-23', 11),
    (17, 13, '2026-08-01', 15),
    (18, 20, '2026-10-11', 19),
    (19, 2, '2026-04-08', 23),
    (20, 9, '2026-01-18', 2),
    (21, 16, '2026-07-04', 6),
    (22, 23, '2026-03-26', 10),
    (23, 5, '2026-07-04', 14),
    (24, 12, '2026-10-19', 18),
    (25, 19, '2026-10-25', 22);

INSERT INTO ligne_cde (n_cde, n_ligne, n_art, qte_cde)
VALUES
    (1, 1, 1, 35),
    (2, 1, 8, 14),
    (3, 1, 15, 8),
    (4, 1, 22, 40),
    (5, 1, 4, 46),
    (6, 1, 11, 18),
    (7, 1, 18, 36),
    (8, 1, 25, 49),
    (9, 1, 7, 37),
    (10, 1, 14, 47),
    (11, 1, 21, 14),
    (12, 1, 3, 37),
    (13, 1, 10, 19),
    (14, 1, 17, 37),
    (15, 1, 24, 18),
    (16, 1, 6, 43),
    (17, 1, 13, 36),
    (18, 1, 20, 9),
    (19, 1, 2, 7),
    (20, 1, 9, 17),
    (21, 1, 16, 7),
    (22, 1, 23, 28),
    (23, 1, 5, 11),
    (24, 1, 12, 7),
    (25, 1, 19, 44);

-- ----------------------------------------------------------
-- 5) Affichage des données de toutes les tables
-- ----------------------------------------------------------
SELECT * FROM client;
SELECT * FROM article;
SELECT * FROM fournisseur;
SELECT * FROM commande;
SELECT * FROM ligne_cde;

-- ----------------------------------------------------------
-- 6) Affichage de quelques colonnes de chaque table
-- ----------------------------------------------------------
SELECT nom_cl, adresse_cl FROM client;
SELECT nom_art, prix_vente_art, coul_art FROM article;
SELECT nom_four, adresse_four FROM fournisseur;
SELECT n_cde, date_cde FROM commande;
SELECT n_cde, n_art, qte_cde FROM ligne_cde;

-- ----------------------------------------------------------
-- 7) Modification des tables (ajout ou changement d'une colonne)
-- ----------------------------------------------------------
-- client : on ajoute l'email du client
ALTER TABLE client
    ADD COLUMN email_cl VARCHAR(80);
DESCRIBE client;

-- article : on élargit la colonne couleur
ALTER TABLE article
    MODIFY coul_art VARCHAR(30);
DESCRIBE article;

-- fournisseur : on ajoute le téléphone du fournisseur
ALTER TABLE fournisseur
    ADD COLUMN tel_four VARCHAR(20);
DESCRIBE fournisseur;

-- commande : on ajoute le statut de la commande
ALTER TABLE commande
    ADD COLUMN statut_cde VARCHAR(20) DEFAULT 'en cours';
DESCRIBE commande;

-- ligne_cde : on ajoute une remise (en %)
ALTER TABLE ligne_cde
    ADD COLUMN remise DECIMAL(4,2) DEFAULT 0;
DESCRIBE ligne_cde;

