-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 15:20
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
-- Base de données : `gestion_ventes`
--

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

CREATE TABLE `article` (
  `id_art` int(11) NOT NULL,
  `designation` varchar(100) NOT NULL,
  `prix_unit` decimal(10,2) DEFAULT NULL,
  `qte_stock` int(11) DEFAULT NULL,
  `categorie` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`id_art`, `designation`, `prix_unit`, `qte_stock`, `categorie`) VALUES
(1, 'Ordinateur', 1500000.00, 20, NULL),
(2, 'Clavier', 30000.00, 50, NULL),
(3, 'Souris', 15000.00, 80, NULL),
(4, 'Ecran', 450000.00, 25, NULL),
(5, 'Imprimante', 350000.00, 15, NULL),
(6, 'Telephone', 500000.00, 30, NULL),
(7, 'Tablette', 600000.00, 18, NULL),
(8, 'Casque audio', 40000.00, 45, NULL),
(9, 'Cle USB', 12000.00, 100, NULL),
(10, 'Disque dur', 180000.00, 35, NULL),
(11, 'Routeur', 90000.00, 40, NULL),
(12, 'Webcam', 55000.00, 25, NULL),
(13, 'Microphone', 70000.00, 20, NULL),
(14, 'Haut parleur', 85000.00, 30, NULL),
(15, 'Onduleur', 250000.00, 15, NULL),
(16, 'Cable HDMI', 10000.00, 90, NULL),
(17, 'Chargeur', 20000.00, 70, NULL),
(18, 'Sac ordinateur', 45000.00, 40, NULL),
(19, 'Projecteur', 900000.00, 10, NULL),
(20, 'Scanner', 300000.00, 12, NULL),
(21, 'Carte memoire', 18000.00, 65, NULL),
(22, 'Ventilateur', 65000.00, 35, NULL),
(23, 'Lampe LED', 12000.00, 100, NULL),
(24, 'Multiprise', 15000.00, 75, NULL),
(25, 'Batterie externe', 80000.00, 28, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `id_cl` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `adresse` varchar(150) DEFAULT NULL,
  `code_post` varchar(15) DEFAULT NULL,
  `ville` varchar(100) DEFAULT NULL,
  `tel` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`id_cl`, `nom`, `adresse`, `code_post`, `ville`, `tel`, `email`) VALUES
(1, 'Rakoto Jean', 'Lot 01 Fianarantsoa', '301', 'Fianarantsoa', '0340000001', NULL),
(2, 'Rabe Marie', 'Analamahitsy', '101', 'Antananarivo', '0340000002', NULL),
(3, 'Andria Paul', 'Ankirihiry', '501', 'Toamasina', '0340000003', NULL),
(4, 'Rasoa Julie', 'Amborovy', '401', 'Mahajanga', '0340000004', NULL),
(5, 'Ravao Michel', 'Sanfil', '601', 'Toliara', '0340000005', NULL),
(6, 'Randria Alice', 'Centre ville', '110', 'Antsirabe', '0340000006', NULL),
(7, 'Razanaka Pierre', 'Tanambao', '301', 'Fianarantsoa', '0340000007', NULL),
(8, 'Rasolof Sarah', 'Ivandry', '101', 'Antananarivo', '0340000008', NULL),
(9, 'Rajaon David', 'Centre ville', '306', 'Ambositra', '0340000009', NULL),
(10, 'Rabeja Claire', 'Bazary Be', '501', 'Toamasina', '0340000010', NULL),
(11, 'Rakotoar Marc', 'Anketa', '601', 'Toliara', '0340000011', NULL),
(12, 'Rasoana Emma', 'Antsirabe centre', '110', 'Antsirabe', '0340000012', NULL),
(13, 'Ando Kevin', 'Haute ville', '301', 'Fianarantsoa', '0340000013', NULL),
(14, 'Ravelo Sophie', 'Ambohijatovo', '101', 'Antananarivo', '0340000014', NULL),
(15, 'Razan Thomas', 'Centre ville', '501', 'Toamasina', '0340000015', NULL),
(16, 'Randria Nina', 'Amborovy', '401', 'Mahajanga', '0340000016', NULL),
(17, 'Raja Daniel', 'Centre ville', '601', 'Toliara', '0340000017', NULL),
(18, 'Raso Laura', 'Tanambao', '110', 'Antsirabe', '0340000018', NULL),
(19, 'Rakoto Patrick', 'Anjoma', '301', 'Fianarantsoa', '0340000019', NULL),
(20, 'Rabe Elodie', 'Ambohimanarina', '101', 'Antananarivo', '0340000020', NULL),
(21, 'Andry Louis', 'Ankirihiry', '501', 'Toamasina', '0340000021', NULL),
(22, 'Ravao Pauline', 'Amborovy', '401', 'Mahajanga', '0340000022', NULL),
(23, 'Rasoa Eric', 'Sanfil', '601', 'Toliara', '0340000023', NULL),
(24, 'Rajaon Alice', 'Centre ville', '110', 'Antsirabe', '0340000024', NULL),
(25, 'Ravaka Marc', 'Haute ville', '301', 'Fianarantsoa', '0340000025', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `n_cde` int(11) NOT NULL,
  `id_cl` int(11) DEFAULT NULL,
  `id_vend` int(11) DEFAULT NULL,
  `date_cde` date DEFAULT NULL,
  `statut` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`n_cde`, `id_cl`, `id_vend`, `date_cde`, `statut`) VALUES
(1, 1, 1, '2026-01-01', NULL),
(2, 2, 2, '2026-01-02', NULL),
(3, 3, 3, '2026-01-03', NULL),
(4, 4, 4, '2026-01-04', NULL),
(5, 5, 5, '2026-01-05', NULL),
(6, 6, 6, '2026-01-06', NULL),
(7, 7, 7, '2026-01-07', NULL),
(8, 8, 8, '2026-01-08', NULL),
(9, 9, 9, '2026-01-09', NULL),
(10, 10, 10, '2026-01-10', NULL),
(11, 11, 11, '2026-01-11', NULL),
(12, 12, 12, '2026-01-12', NULL),
(13, 13, 13, '2026-01-13', NULL),
(14, 14, 14, '2026-01-14', NULL),
(15, 15, 15, '2026-01-15', NULL),
(16, 16, 16, '2026-01-16', NULL),
(17, 17, 17, '2026-01-17', NULL),
(18, 18, 18, '2026-01-18', NULL),
(19, 19, 19, '2026-01-19', NULL),
(20, 20, 20, '2026-01-20', NULL),
(21, 21, 21, '2026-01-21', NULL),
(22, 22, 22, '2026-01-22', NULL),
(23, 23, 23, '2026-01-23', NULL),
(24, 24, 24, '2026-01-24', NULL),
(25, 25, 25, '2026-01-25', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `ligne_cde`
--

CREATE TABLE `ligne_cde` (
  `n_cde` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `id_art` int(11) DEFAULT NULL,
  `qte_cde` int(11) DEFAULT NULL,
  `remise` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ligne_cde`
--

INSERT INTO `ligne_cde` (`n_cde`, `n_ligne`, `id_art`, `qte_cde`, `remise`) VALUES
(1, 1, 1, 2, NULL),
(2, 1, 2, 5, NULL),
(3, 1, 3, 3, NULL),
(4, 1, 4, 2, NULL),
(5, 1, 5, 1, NULL),
(6, 1, 6, 4, NULL),
(7, 1, 7, 2, NULL),
(8, 1, 8, 3, NULL),
(9, 1, 9, 10, NULL),
(10, 1, 10, 2, NULL),
(11, 1, 11, 3, NULL),
(12, 1, 12, 2, NULL),
(13, 1, 13, 1, NULL),
(14, 1, 14, 2, NULL),
(15, 1, 15, 1, NULL),
(16, 1, 16, 5, NULL),
(17, 1, 17, 4, NULL),
(18, 1, 18, 2, NULL),
(19, 1, 19, 1, NULL),
(20, 1, 20, 2, NULL),
(21, 1, 21, 6, NULL),
(22, 1, 22, 3, NULL),
(23, 1, 23, 5, NULL),
(24, 1, 24, 4, NULL),
(25, 1, 25, 2, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `vendeur`
--

CREATE TABLE `vendeur` (
  `id_vend` int(11) NOT NULL,
  `nom_vend` varchar(100) NOT NULL,
  `quantite` int(11) DEFAULT NULL,
  `salaire` decimal(12,2) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `vendeur`
--

INSERT INTO `vendeur` (`id_vend`, `nom_vend`, `quantite`, `salaire`, `telephone`) VALUES
(1, 'Vendeur 01', 120, 800000.00, NULL),
(2, 'Vendeur 02', 95, 750000.00, NULL),
(3, 'Vendeur 03', 110, 820000.00, NULL),
(4, 'Vendeur 04', 85, 700000.00, NULL),
(5, 'Vendeur 05', 130, 900000.00, NULL),
(6, 'Vendeur 06', 100, 780000.00, NULL),
(7, 'Vendeur 07', 115, 850000.00, NULL),
(8, 'Vendeur 08', 90, 720000.00, NULL),
(9, 'Vendeur 09', 140, 950000.00, NULL),
(10, 'Vendeur 10', 105, 800000.00, NULL),
(11, 'Vendeur 11', 125, 880000.00, NULL),
(12, 'Vendeur 12', 80, 700000.00, NULL),
(13, 'Vendeur 13', 135, 920000.00, NULL),
(14, 'Vendeur 14', 98, 760000.00, NULL),
(15, 'Vendeur 15', 145, 980000.00, NULL),
(16, 'Vendeur 16', 108, 810000.00, NULL),
(17, 'Vendeur 17', 118, 840000.00, NULL),
(18, 'Vendeur 18', 88, 730000.00, NULL),
(19, 'Vendeur 19', 150, 1000000.00, NULL),
(20, 'Vendeur 20', 102, 790000.00, NULL),
(21, 'Vendeur 21', 128, 890000.00, NULL),
(22, 'Vendeur 22', 92, 740000.00, NULL),
(23, 'Vendeur 23', 138, 930000.00, NULL),
(24, 'Vendeur 24', 112, 830000.00, NULL),
(25, 'Vendeur 25', 155, 1050000.00, NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`id_art`);

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`id_cl`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`n_cde`),
  ADD KEY `id_cl` (`id_cl`),
  ADD KEY `id_vend` (`id_vend`);

--
-- Index pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD PRIMARY KEY (`n_cde`,`n_ligne`),
  ADD KEY `id_art` (`id_art`);

--
-- Index pour la table `vendeur`
--
ALTER TABLE `vendeur`
  ADD PRIMARY KEY (`id_vend`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`id_cl`) REFERENCES `client` (`id_cl`),
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`id_vend`) REFERENCES `vendeur` (`id_vend`);

--
-- Contraintes pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD CONSTRAINT `ligne_cde_ibfk_1` FOREIGN KEY (`n_cde`) REFERENCES `commande` (`n_cde`),
  ADD CONSTRAINT `ligne_cde_ibfk_2` FOREIGN KEY (`id_art`) REFERENCES `article` (`id_art`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
