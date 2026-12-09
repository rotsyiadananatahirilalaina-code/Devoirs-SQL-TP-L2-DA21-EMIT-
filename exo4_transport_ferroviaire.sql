-- ==========================================================
-- TP LSQL - DAII L2 (2026-2027) - EMIT Fianarantsoa
-- Exercice 4 : Transport ferroviaire de marchandises
-- ==========================================================

-- Contexte du projet :
-- Projet : gestion du transport de marchandises par train.
-- Les clients envoient des marchandises par wagon d'une gare à une autre ;
-- les wagons sont rattachés à des trains qui circulent sur des lignes composées de gares.

-- ----------------------------------------------------------
-- 1) Création de la base de données
-- ----------------------------------------------------------
DROP DATABASE IF EXISTS bd_transport_ferroviaire;
CREATE DATABASE bd_transport_ferroviaire CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_transport_ferroviaire;

-- ----------------------------------------------------------
-- 2) Création des tables
--    (on crée d'abord les tables "parents", puis celles qui les référencent)
-- ----------------------------------------------------------
CREATE TABLE wagon (
    n_wagon INT NOT NULL,
    type_wagon VARCHAR(30) NOT NULL,
    poids_vide DECIMAL(6,2),
    capacite DECIMAL(6,2),
    etat VARCHAR(20),
    gare VARCHAR(40),
    CONSTRAINT pk_wagon PRIMARY KEY (n_wagon)
);

CREATE TABLE train (
    n_train INT NOT NULL,
    n_wagon INT NOT NULL,
    CONSTRAINT pk_train PRIMARY KEY (n_train, n_wagon),
    CONSTRAINT fk_train_wagon FOREIGN KEY (n_wagon) REFERENCES wagon (n_wagon)
);

CREATE TABLE ligne (
    n_ligne INT NOT NULL,
    rang INT NOT NULL,
    gare VARCHAR(40) NOT NULL,
    CONSTRAINT pk_ligne PRIMARY KEY (n_ligne, rang)
);

CREATE TABLE reseau (
    gare_origine VARCHAR(40) NOT NULL,
    gare_destination VARCHAR(40) NOT NULL,
    gare_suivante VARCHAR(40) NOT NULL,
    n_ligne INT NOT NULL,
    CONSTRAINT pk_reseau PRIMARY KEY (gare_origine, gare_destination, n_ligne)
);

CREATE TABLE trafic (
    n_train INT NOT NULL,
    n_ligne INT NOT NULL,
    jour VARCHAR(10) NOT NULL,
    CONSTRAINT pk_trafic PRIMARY KEY (n_train, n_ligne, jour)
);

CREATE TABLE transport (
    client VARCHAR(60) NOT NULL,
    gare_origine VARCHAR(40) NOT NULL,
    gare_destination VARCHAR(40) NOT NULL,
    n_wagon INT NOT NULL,
    type_marchandise VARCHAR(40),
    poids_marchandise DECIMAL(8,2),
    date_chargement DATE NOT NULL,
    CONSTRAINT pk_transport PRIMARY KEY (client, n_wagon, date_chargement),
    CONSTRAINT fk_transport_wagon FOREIGN KEY (n_wagon) REFERENCES wagon (n_wagon)
);

-- ----------------------------------------------------------
-- 3) Structure des tables créées
-- ----------------------------------------------------------
DESCRIBE wagon;
DESCRIBE train;
DESCRIBE ligne;
DESCRIBE reseau;
DESCRIBE trafic;
DESCRIBE transport;

-- ----------------------------------------------------------
-- 4) Insertion de 25 enregistrements dans chaque table
-- ----------------------------------------------------------

INSERT INTO wagon (n_wagon, type_wagon, poids_vide, capacite, etat, gare)
VALUES
    (1, 'Citerne', 17.83, 34.24, 'Bon', 'Antananarivo'),
    (2, 'Couvert', 14.53, 29.57, 'Moyen', 'Antsirabe'),
    (3, 'Plat', 15.16, 28.78, 'En réparation', 'Ambohimahasoa'),
    (4, 'Frigorifique', 10.13, 41.72, 'Neuf', 'Sahambavy'),
    (5, 'Tombereau', 19.25, 57.39, 'Bon', 'Manampatrana'),
    (6, 'Citerne', 19.62, 35.87, 'Moyen', 'Moramanga'),
    (7, 'Couvert', 12.33, 25.91, 'En réparation', 'Brickaville'),
    (8, 'Plat', 8.4, 31.07, 'Neuf', 'Ambatondrazaka'),
    (9, 'Frigorifique', 16.14, 30.55, 'Bon', 'Ambatolampy'),
    (10, 'Tombereau', 13.35, 57.77, 'Moyen', 'Ambositra'),
    (11, 'Citerne', 18.09, 53.58, 'En réparation', 'Fianarantsoa'),
    (12, 'Couvert', 17.4, 46.01, 'Neuf', 'Tolongoina'),
    (13, 'Plat', 24.34, 40.56, 'Bon', 'Manakara'),
    (14, 'Frigorifique', 12.51, 45.32, 'Moyen', 'Andasibe'),
    (15, 'Tombereau', 20.83, 32.7, 'En réparation', 'Toamasina'),
    (16, 'Citerne', 19.18, 20.46, 'Neuf', 'Antananarivo'),
    (17, 'Couvert', 24.63, 38.82, 'Bon', 'Antsirabe'),
    (18, 'Plat', 24.49, 47.17, 'Moyen', 'Ambohimahasoa'),
    (19, 'Frigorifique', 22.66, 57.09, 'En réparation', 'Sahambavy'),
    (20, 'Tombereau', 23.4, 35.96, 'Neuf', 'Manampatrana'),
    (21, 'Citerne', 24.59, 58.04, 'Bon', 'Moramanga'),
    (22, 'Couvert', 11.95, 53.16, 'Moyen', 'Brickaville'),
    (23, 'Plat', 13.84, 28.04, 'En réparation', 'Ambatondrazaka'),
    (24, 'Frigorifique', 14.1, 45.48, 'Neuf', 'Ambatolampy'),
    (25, 'Tombereau', 17.33, 38.96, 'Bon', 'Ambositra');

INSERT INTO train (n_train, n_wagon)
VALUES
    (101, 1),
    (101, 2),
    (101, 3),
    (101, 4),
    (101, 5),
    (102, 6),
    (102, 7),
    (102, 8),
    (102, 9),
    (102, 10),
    (103, 11),
    (103, 12),
    (103, 13),
    (103, 14),
    (103, 15),
    (104, 16),
    (104, 17),
    (104, 18),
    (104, 19),
    (104, 20),
    (105, 21),
    (105, 22),
    (105, 23),
    (105, 24),
    (105, 25);

INSERT INTO ligne (n_ligne, rang, gare)
VALUES
    (1, 1, 'Antananarivo'),
    (1, 2, 'Ambatolampy'),
    (1, 3, 'Antsirabe'),
    (1, 4, 'Ambositra'),
    (1, 5, 'Ambohimahasoa'),
    (2, 1, 'Ambositra'),
    (2, 2, 'Ambohimahasoa'),
    (2, 3, 'Fianarantsoa'),
    (2, 4, 'Sahambavy'),
    (2, 5, 'Tolongoina'),
    (3, 1, 'Sahambavy'),
    (3, 2, 'Tolongoina'),
    (3, 3, 'Manampatrana'),
    (3, 4, 'Manakara'),
    (3, 5, 'Moramanga'),
    (4, 1, 'Manakara'),
    (4, 2, 'Moramanga'),
    (4, 3, 'Andasibe'),
    (4, 4, 'Brickaville'),
    (4, 5, 'Toamasina'),
    (5, 1, 'Brickaville'),
    (5, 2, 'Toamasina'),
    (5, 3, 'Ambatondrazaka'),
    (5, 4, 'Antananarivo'),
    (5, 5, 'Ambatolampy');

INSERT INTO reseau (gare_origine, gare_destination, gare_suivante, n_ligne)
VALUES
    ('Antananarivo', 'Ambohimahasoa', 'Ambatolampy', 1),
    ('Ambatolampy', 'Ambohimahasoa', 'Antsirabe', 1),
    ('Antsirabe', 'Ambohimahasoa', 'Ambositra', 1),
    ('Ambositra', 'Ambohimahasoa', 'Ambohimahasoa', 1),
    ('Antananarivo', 'Antsirabe', 'Ambatolampy', 1),
    ('Ambositra', 'Tolongoina', 'Ambohimahasoa', 2),
    ('Ambohimahasoa', 'Tolongoina', 'Fianarantsoa', 2),
    ('Fianarantsoa', 'Tolongoina', 'Sahambavy', 2),
    ('Sahambavy', 'Tolongoina', 'Tolongoina', 2),
    ('Ambositra', 'Fianarantsoa', 'Ambohimahasoa', 2),
    ('Sahambavy', 'Moramanga', 'Tolongoina', 3),
    ('Tolongoina', 'Moramanga', 'Manampatrana', 3),
    ('Manampatrana', 'Moramanga', 'Manakara', 3),
    ('Manakara', 'Moramanga', 'Moramanga', 3),
    ('Sahambavy', 'Manampatrana', 'Tolongoina', 3),
    ('Manakara', 'Toamasina', 'Moramanga', 4),
    ('Moramanga', 'Toamasina', 'Andasibe', 4),
    ('Andasibe', 'Toamasina', 'Brickaville', 4),
    ('Brickaville', 'Toamasina', 'Toamasina', 4),
    ('Manakara', 'Andasibe', 'Moramanga', 4),
    ('Brickaville', 'Ambatolampy', 'Toamasina', 5),
    ('Toamasina', 'Ambatolampy', 'Ambatondrazaka', 5),
    ('Ambatondrazaka', 'Ambatolampy', 'Antananarivo', 5),
    ('Antananarivo', 'Ambatolampy', 'Ambatolampy', 5),
    ('Brickaville', 'Ambatondrazaka', 'Toamasina', 5);

INSERT INTO trafic (n_train, n_ligne, jour)
VALUES
    (101, 1, 'Lundi'),
    (102, 1, 'Mardi'),
    (103, 1, 'Mercredi'),
    (104, 1, 'Jeudi'),
    (105, 1, 'Vendredi'),
    (101, 2, 'Samedi'),
    (102, 2, 'Dimanche'),
    (103, 2, 'Lundi'),
    (104, 2, 'Mardi'),
    (105, 2, 'Mercredi'),
    (101, 3, 'Jeudi'),
    (102, 3, 'Vendredi'),
    (103, 3, 'Samedi'),
    (104, 3, 'Dimanche'),
    (105, 3, 'Lundi'),
    (101, 4, 'Mardi'),
    (102, 4, 'Mercredi'),
    (103, 4, 'Jeudi'),
    (104, 4, 'Vendredi'),
    (105, 4, 'Samedi'),
    (101, 5, 'Dimanche'),
    (102, 5, 'Lundi'),
    (103, 5, 'Mardi'),
    (104, 5, 'Mercredi'),
    (105, 5, 'Jeudi');

INSERT INTO transport (client, gare_origine, gare_destination, n_wagon, type_marchandise, poids_marchandise, date_chargement)
VALUES
    ('Ets Andrianarivo', 'Antananarivo', 'Fianarantsoa', 1, 'Riz', 32.6, '2026-08-07'),
    ('Ets Rakotoarisoa', 'Ambatolampy', 'Manakara', 2, 'Café', 11.58, '2026-09-27'),
    ('Ets Rasoanaivo', 'Antsirabe', 'Toamasina', 3, 'Litchi', 10.38, '2026-03-03'),
    ('Ets Randrianasolo', 'Ambositra', 'Antsirabe', 4, 'Vanille', 38.27, '2026-11-23'),
    ('Ets Ratsimbazafy', 'Ambohimahasoa', 'Sahambavy', 5, 'Ciment', 29.58, '2026-03-20'),
    ('Ets Razafindrakoto', 'Fianarantsoa', 'Moramanga', 6, 'Carburant', 27.37, '2026-04-13'),
    ('Ets Rakotomalala', 'Sahambavy', 'Ambatondrazaka', 7, 'Bois', 15.47, '2026-07-14'),
    ('Ets Andriamanana', 'Tolongoina', 'Ambositra', 8, 'Sucre', 9.83, '2026-04-21'),
    ('Ets Rasolofo', 'Manampatrana', 'Tolongoina', 9, 'Girofle', 39.96, '2026-03-10'),
    ('Ets Ravelomanana', 'Manakara', 'Andasibe', 10, 'Engrais', 23.67, '2026-08-05'),
    ('Ets Rajaonarison', 'Moramanga', 'Antananarivo', 11, 'Riz', 25.04, '2026-09-18'),
    ('Ets Razanamahefa', 'Andasibe', 'Ambohimahasoa', 12, 'Café', 18.32, '2026-11-20'),
    ('Ets Randriamampionona', 'Brickaville', 'Manampatrana', 13, 'Litchi', 33.42, '2026-05-20'),
    ('Ets Rakotonirina', 'Toamasina', 'Brickaville', 14, 'Vanille', 38.78, '2026-04-23'),
    ('Ets Rabemananjara', 'Ambatondrazaka', 'Ambatolampy', 15, 'Ciment', 7.99, '2026-09-16'),
    ('Ets Andrianjafy', 'Antananarivo', 'Fianarantsoa', 16, 'Carburant', 16.68, '2026-07-12'),
    ('Ets Ramanantsoa', 'Ambatolampy', 'Manakara', 17, 'Bois', 15.86, '2026-06-06'),
    ('Ets Raharison', 'Antsirabe', 'Toamasina', 18, 'Sucre', 10.68, '2026-07-28'),
    ('Ets Rafanomezana', 'Ambositra', 'Antsirabe', 19, 'Girofle', 15.34, '2026-07-25'),
    ('Ets Randrianarisoa', 'Ambohimahasoa', 'Sahambavy', 20, 'Engrais', 17.5, '2026-09-15'),
    ('Ets Rakotovao', 'Fianarantsoa', 'Moramanga', 21, 'Riz', 11.6, '2026-03-05'),
    ('Ets Ravelojaona', 'Sahambavy', 'Ambatondrazaka', 22, 'Café', 34.66, '2026-11-01'),
    ('Ets Rasamoelina', 'Tolongoina', 'Ambositra', 23, 'Litchi', 37.87, '2026-08-30'),
    ('Ets Razafimahatratra', 'Manampatrana', 'Tolongoina', 24, 'Vanille', 33.42, '2026-05-27'),
    ('Ets Andriantsoa', 'Manakara', 'Andasibe', 25, 'Ciment', 30.27, '2026-03-16');

-- ----------------------------------------------------------
-- 5) Affichage des données de toutes les tables
-- ----------------------------------------------------------
SELECT * FROM wagon;
SELECT * FROM train;
SELECT * FROM ligne;
SELECT * FROM reseau;
SELECT * FROM trafic;
SELECT * FROM transport;

-- ----------------------------------------------------------
-- 6) Affichage de quelques colonnes de chaque table
-- ----------------------------------------------------------
SELECT n_wagon, type_wagon, etat FROM wagon;
SELECT n_train, n_wagon FROM train;
SELECT n_ligne, rang, gare FROM ligne;
SELECT gare_origine, gare_destination, n_ligne FROM reseau;
SELECT n_train, n_ligne, jour FROM trafic;
SELECT client, type_marchandise, poids_marchandise FROM transport;

-- ----------------------------------------------------------
-- 7) Modification des tables (ajout ou changement d'une colonne)
-- ----------------------------------------------------------
-- wagon : on ajoute la date de dernière révision
ALTER TABLE wagon
    ADD COLUMN date_revision DATE;
-- wagon : on élargit la colonne etat
ALTER TABLE wagon
    MODIFY etat VARCHAR(30);
DESCRIBE wagon;

-- train : on précise le type de train
ALTER TABLE train
    ADD COLUMN type_train VARCHAR(30) DEFAULT 'marchandises';
DESCRIBE train;

-- ligne : on ajoute la distance depuis le départ (km)
ALTER TABLE ligne
    ADD COLUMN distance_km INT DEFAULT 0;
DESCRIBE ligne;

-- reseau : on ajoute la durée du trajet (minutes)
ALTER TABLE reseau
    ADD COLUMN duree_minutes INT;
DESCRIBE reseau;

-- trafic : on ajoute l'heure de départ
ALTER TABLE trafic
    ADD COLUMN heure_depart TIME;
DESCRIBE trafic;

-- transport : on ajoute le tarif du transport (Ar)
ALTER TABLE transport
    ADD COLUMN tarif DECIMAL(12,2);
DESCRIBE transport;

