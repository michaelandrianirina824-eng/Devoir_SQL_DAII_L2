-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 15:19
-- Version du serveur : 10.11.19-MariaDB
-- Version de PHP : 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `gestion_transport`
--

-- --------------------------------------------------------

--
-- Structure de la table `ligne`
--

CREATE TABLE `ligne` (
  `n_ligne` int(11) NOT NULL,
  `rang` int(11) NOT NULL,
  `gare` varchar(100) DEFAULT NULL,
  `description_ligne` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ligne`
--

INSERT INTO `ligne` (`n_ligne`, `rang`, `gare`, `description_ligne`) VALUES
(1, 1, 'Antananarivo', NULL),
(1, 2, 'Moramanga', NULL),
(1, 3, 'Toamasina', NULL),
(1, 4, 'Brickaville', NULL),
(1, 5, 'Vatomandry', NULL),
(2, 1, 'Fianarantsoa', NULL),
(2, 2, 'Ambositra', NULL),
(2, 3, 'Antsirabe', NULL),
(2, 4, 'Antananarivo', NULL),
(2, 5, 'Manjakandriana', NULL),
(3, 1, 'Toamasina', NULL),
(3, 2, 'Moramanga', NULL),
(3, 3, 'Antananarivo', NULL),
(3, 4, 'Anjozorobe', NULL),
(3, 5, 'Ambatondrazaka', NULL),
(4, 1, 'Antsirabe', NULL),
(4, 2, 'Betafo', NULL),
(4, 3, 'Antananarivo', NULL),
(4, 4, 'Moramanga', NULL),
(4, 5, 'Toamasina', NULL),
(5, 1, 'Fianarantsoa', NULL),
(5, 2, 'Manakara', NULL),
(5, 3, 'Sahasinaka', NULL),
(5, 4, 'Vohipeno', NULL),
(5, 5, 'Farafangana', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `réseau`
--

CREATE TABLE `réseau` (
  `gare_origine` varchar(100) NOT NULL,
  `gare_destination` varchar(100) NOT NULL,
  `gare_suivante` varchar(100) DEFAULT NULL,
  `n_ligne` int(11) NOT NULL,
  `distance_km` decimal(8,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `réseau`
--

INSERT INTO `réseau` (`gare_origine`, `gare_destination`, `gare_suivante`, `n_ligne`, `distance_km`) VALUES
('Ambatondrazaka', 'Toamasina', 'Moramanga', 3, NULL),
('Ambositra', 'Antsirabe', 'Antsirabe', 2, NULL),
('Anjozorobe', 'Ambatondrazaka', 'Ambatondrazaka', 3, NULL),
('Antananarivo', 'Anjozorobe', 'Anjozorobe', 3, NULL),
('Antananarivo', 'Manjakandriana', 'Manjakandriana', 2, NULL),
('Antananarivo', 'Moramanga', 'Moramanga', 4, NULL),
('Antananarivo', 'Toamasina', 'Moramanga', 1, NULL),
('Antsirabe', 'Antananarivo', 'Antananarivo', 2, NULL),
('Antsirabe', 'Betafo', 'Betafo', 4, NULL),
('Betafo', 'Antananarivo', 'Antananarivo', 4, NULL),
('Brickaville', 'Vatomandry', 'Toamasina', 1, NULL),
('Farafangana', 'Fianarantsoa', 'Manakara', 5, NULL),
('Fianarantsoa', 'Ambositra', 'Ambositra', 2, NULL),
('Fianarantsoa', 'Manakara', 'Manakara', 5, NULL),
('Manakara', 'Sahasinaka', 'Sahasinaka', 5, NULL),
('Manjakandriana', 'Fianarantsoa', 'Antsirabe', 2, NULL),
('Moramanga', 'Antananarivo', 'Antananarivo', 3, NULL),
('Moramanga', 'Toamasina', 'Brickaville', 1, NULL),
('Moramanga', 'Toamasina', 'Toamasina', 4, NULL),
('Sahasinaka', 'Vohipeno', 'Vohipeno', 5, NULL),
('Toamasina', 'Antsirabe', 'Moramanga', 4, NULL),
('Toamasina', 'Brickaville', 'Vatomandry', 1, NULL),
('Toamasina', 'Moramanga', 'Moramanga', 3, NULL),
('Vatomandry', 'Antananarivo', 'Moramanga', 1, NULL),
('Vohipeno', 'Farafangana', 'Farafangana', 5, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `trafic`
--

CREATE TABLE `trafic` (
  `n_train` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `jour` varchar(20) NOT NULL,
  `frequence` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `trafic`
--

INSERT INTO `trafic` (`n_train`, `n_ligne`, `jour`, `frequence`) VALUES
(1, 1, 'Lundi', NULL),
(2, 2, 'Mardi', NULL),
(3, 3, 'Mercredi', NULL),
(4, 4, 'Jeudi', NULL),
(5, 5, 'Vendredi', NULL),
(6, 1, 'Samedi', NULL),
(7, 2, 'Dimanche', NULL),
(8, 3, 'Lundi', NULL),
(9, 4, 'Mardi', NULL),
(10, 5, 'Mercredi', NULL),
(11, 1, 'Jeudi', NULL),
(12, 2, 'Vendredi', NULL),
(13, 3, 'Samedi', NULL),
(14, 4, 'Dimanche', NULL),
(15, 5, 'Lundi', NULL),
(16, 1, 'Mardi', NULL),
(17, 2, 'Mercredi', NULL),
(18, 3, 'Jeudi', NULL),
(19, 4, 'Vendredi', NULL),
(20, 5, 'Samedi', NULL),
(21, 1, 'Dimanche', NULL),
(22, 2, 'Lundi', NULL),
(23, 3, 'Mardi', NULL),
(24, 4, 'Mercredi', NULL),
(25, 5, 'Jeudi', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `train`
--

CREATE TABLE `train` (
  `n_train` int(11) NOT NULL,
  `n_wagon` int(11) DEFAULT NULL,
  `type_train` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `train`
--

INSERT INTO `train` (`n_train`, `n_wagon`, `type_train`) VALUES
(1, 1, NULL),
(2, 2, NULL),
(3, 3, NULL),
(4, 4, NULL),
(5, 5, NULL),
(6, 6, NULL),
(7, 7, NULL),
(8, 8, NULL),
(9, 9, NULL),
(10, 10, NULL),
(11, 11, NULL),
(12, 12, NULL),
(13, 13, NULL),
(14, 14, NULL),
(15, 15, NULL),
(16, 16, NULL),
(17, 17, NULL),
(18, 18, NULL),
(19, 19, NULL),
(20, 20, NULL),
(21, 21, NULL),
(22, 22, NULL),
(23, 23, NULL),
(24, 24, NULL),
(25, 25, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `transport`
--

CREATE TABLE `transport` (
  `client` varchar(100) NOT NULL,
  `gare_origine` varchar(100) DEFAULT NULL,
  `gare_destination` varchar(100) DEFAULT NULL,
  `n_wagon` int(11) NOT NULL,
  `type_marchandise` varchar(100) DEFAULT NULL,
  `poids_marchandise` decimal(10,2) DEFAULT NULL,
  `date_chargement` date NOT NULL,
  `observation` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `transport`
--

INSERT INTO `transport` (`client`, `gare_origine`, `gare_destination`, `n_wagon`, `type_marchandise`, `poids_marchandise`, `date_chargement`, `observation`) VALUES
('Client 01', 'Antananarivo', 'Toamasina', 1, 'Riz', 12000.00, '2026-01-01', NULL),
('Client 02', 'Fianarantsoa', 'Antsirabe', 2, 'Sucre', 15000.00, '2026-01-02', NULL),
('Client 03', 'Toamasina', 'Antananarivo', 3, 'Ciment', 18000.00, '2026-01-03', NULL),
('Client 04', 'Antsirabe', 'Toamasina', 4, 'Carburant', 20000.00, '2026-01-04', NULL),
('Client 05', 'Toliara', 'Antananarivo', 5, 'Mais', 14000.00, '2026-01-05', NULL),
('Client 06', 'Antananarivo', 'Moramanga', 6, 'Coton', 11000.00, '2026-01-06', NULL),
('Client 07', 'Toamasina', 'Fianarantsoa', 7, 'Huile', 16000.00, '2026-01-07', NULL),
('Client 08', 'Mahajanga', 'Antananarivo', 8, 'Bois', 19000.00, '2026-01-08', NULL),
('Client 09', 'Antsirabe', 'Fianarantsoa', 9, 'Farine', 13000.00, '2026-01-09', NULL),
('Client 10', 'Fianarantsoa', 'Toamasina', 10, 'Cacao', 17000.00, '2026-01-10', NULL),
('Client 11', 'Toliara', 'Antsirabe', 11, 'Charbon', 21000.00, '2026-01-11', NULL),
('Client 12', 'Antananarivo', 'Mahajanga', 12, 'Textile', 12500.00, '2026-01-12', NULL),
('Client 13', 'Toamasina', 'Moramanga', 13, 'Cafe', 14500.00, '2026-01-13', NULL),
('Client 14', 'Antsirabe', 'Antananarivo', 14, 'Vanille', 15500.00, '2026-01-14', NULL),
('Client 15', 'Fianarantsoa', 'Manakara', 15, 'Poisson', 13500.00, '2026-01-15', NULL),
('Client 16', 'Mahajanga', 'Toamasina', 16, 'Riz', 16500.00, '2026-01-16', NULL),
('Client 17', 'Toliara', 'Fianarantsoa', 17, 'Sucre', 17500.00, '2026-01-17', NULL),
('Client 18', 'Antananarivo', 'Antsirabe', 18, 'Ciment', 18500.00, '2026-01-18', NULL),
('Client 19', 'Toamasina', 'Toliara', 19, 'Carburant', 19500.00, '2026-01-19', NULL),
('Client 20', 'Antsirabe', 'Mahajanga', 20, 'Mais', 20500.00, '2026-01-20', NULL),
('Client 21', 'Fianarantsoa', 'Antananarivo', 21, 'Coton', 11500.00, '2026-01-21', NULL),
('Client 22', 'Mahajanga', 'Fianarantsoa', 22, 'Huile', 12500.00, '2026-01-22', NULL),
('Client 23', 'Toamasina', 'Antsirabe', 23, 'Bois', 15500.00, '2026-01-23', NULL),
('Client 24', 'Antananarivo', 'Toliara', 24, 'Farine', 16500.00, '2026-01-24', NULL),
('Client 25', 'Fianarantsoa', 'Mahajanga', 25, 'Cafe', 17500.00, '2026-01-25', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `wagon`
--

CREATE TABLE `wagon` (
  `n_wagon` int(11) NOT NULL,
  `type_wagon` varchar(50) DEFAULT NULL,
  `poids_vide` decimal(10,2) DEFAULT NULL,
  `capacite` decimal(10,2) DEFAULT NULL,
  `etat` varchar(30) DEFAULT NULL,
  `gare` varchar(100) DEFAULT NULL,
  `materiau` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `wagon`
--

INSERT INTO `wagon` (`n_wagon`, `type_wagon`, `poids_vide`, `capacite`, `etat`, `gare`, `materiau`) VALUES
(1, 'Marchandises', 12000.00, 50000.00, 'Bon', 'Antananarivo', NULL),
(2, 'Voyageurs', 15000.00, 40000.00, 'Bon', 'Toamasina', NULL),
(3, 'Marchandises', 11000.00, 45000.00, 'Bon', 'Fianarantsoa', NULL),
(4, 'Citerne', 13000.00, 55000.00, 'Bon', 'Antsirabe', NULL),
(5, 'Marchandises', 12500.00, 50000.00, 'Moyen', 'Toliara', NULL),
(6, 'Voyageurs', 14500.00, 42000.00, 'Bon', 'Antananarivo', NULL),
(7, 'Citerne', 14000.00, 60000.00, 'Bon', 'Toamasina', NULL),
(8, 'Marchandises', 11500.00, 48000.00, 'Bon', 'Mahajanga', NULL),
(9, 'Voyageurs', 15500.00, 41000.00, 'Bon', 'Antsirabe', NULL),
(10, 'Marchandises', 12000.00, 52000.00, 'Moyen', 'Fianarantsoa', NULL),
(11, 'Citerne', 13500.00, 58000.00, 'Bon', 'Toliara', NULL),
(12, 'Voyageurs', 15000.00, 43000.00, 'Bon', 'Antananarivo', NULL),
(13, 'Marchandises', 11800.00, 49000.00, 'Bon', 'Toamasina', NULL),
(14, 'Citerne', 14200.00, 57000.00, 'Bon', 'Antsirabe', NULL),
(15, 'Voyageurs', 15200.00, 42000.00, 'Moyen', 'Fianarantsoa', NULL),
(16, 'Marchandises', 12100.00, 51000.00, 'Bon', 'Mahajanga', NULL),
(17, 'Citerne', 13800.00, 59000.00, 'Bon', 'Toliara', NULL),
(18, 'Voyageurs', 14800.00, 44000.00, 'Bon', 'Antananarivo', NULL),
(19, 'Marchandises', 11900.00, 50000.00, 'Bon', 'Toamasina', NULL),
(20, 'Citerne', 14100.00, 56000.00, 'Bon', 'Antsirabe', NULL),
(21, 'Voyageurs', 15300.00, 43000.00, 'Bon', 'Fianarantsoa', NULL),
(22, 'Marchandises', 12200.00, 52000.00, 'Bon', 'Toliara', NULL),
(23, 'Citerne', 13900.00, 58000.00, 'Moyen', 'Mahajanga', NULL),
(24, 'Voyageurs', 14900.00, 45000.00, 'Bon', 'Antananarivo', NULL),
(25, 'Marchandises', 12300.00, 53000.00, 'Bon', 'Toamasina', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `ligne`
--
ALTER TABLE `ligne`
  ADD PRIMARY KEY (`n_ligne`,`rang`);

--
-- Index pour la table `réseau`
--
ALTER TABLE `réseau`
  ADD PRIMARY KEY (`gare_origine`,`gare_destination`,`n_ligne`);

--
-- Index pour la table `trafic`
--
ALTER TABLE `trafic`
  ADD PRIMARY KEY (`n_train`,`n_ligne`,`jour`);

--
-- Index pour la table `train`
--
ALTER TABLE `train`
  ADD PRIMARY KEY (`n_train`),
  ADD KEY `n_wagon` (`n_wagon`);

--
-- Index pour la table `transport`
--
ALTER TABLE `transport`
  ADD PRIMARY KEY (`client`,`n_wagon`,`date_chargement`),
  ADD KEY `n_wagon` (`n_wagon`);

--
-- Index pour la table `wagon`
--
ALTER TABLE `wagon`
  ADD PRIMARY KEY (`n_wagon`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `trafic`
--
ALTER TABLE `trafic`
  ADD CONSTRAINT `trafic_ibfk_1` FOREIGN KEY (`n_train`) REFERENCES `train` (`n_train`);

--
-- Contraintes pour la table `train`
--
ALTER TABLE `train`
  ADD CONSTRAINT `train_ibfk_1` FOREIGN KEY (`n_wagon`) REFERENCES `wagon` (`n_wagon`);

--
-- Contraintes pour la table `transport`
--
ALTER TABLE `transport`
  ADD CONSTRAINT `transport_ibfk_1` FOREIGN KEY (`n_wagon`) REFERENCES `wagon` (`n_wagon`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
