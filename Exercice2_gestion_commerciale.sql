-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 15:16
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
-- Base de données : `gestion_commerciale`
--

-- --------------------------------------------------------

--
-- Structure de la table `article`
--

CREATE TABLE `article` (
  `n_art` int(11) NOT NULL,
  `nom_art` varchar(100) NOT NULL,
  `prix_achat_art` decimal(10,2) DEFAULT NULL,
  `prix_vente_art` decimal(10,2) DEFAULT NULL,
  `poids_art` decimal(8,2) DEFAULT NULL,
  `coul_art` varchar(30) DEFAULT NULL,
  `description_art` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `article`
--

INSERT INTO `article` (`n_art`, `nom_art`, `prix_achat_art`, `prix_vente_art`, `poids_art`, `coul_art`, `description_art`) VALUES
(1, 'Ordinateur', 1500000.00, 1800000.00, 2.50, 'Noir', NULL),
(2, 'Clavier', 30000.00, 45000.00, 0.50, 'Noir', NULL),
(3, 'Souris', 15000.00, 25000.00, 0.20, 'Blanc', NULL),
(4, 'Ecran', 450000.00, 550000.00, 4.00, 'Noir', NULL),
(5, 'Imprimante', 350000.00, 420000.00, 5.00, 'Blanc', NULL),
(6, 'Telephone', 500000.00, 650000.00, 0.30, 'Noir', NULL),
(7, 'Tablette', 600000.00, 750000.00, 0.60, 'Gris', NULL),
(8, 'Casque audio', 40000.00, 60000.00, 0.40, 'Rouge', NULL),
(9, 'Cle USB', 12000.00, 20000.00, 0.05, 'Bleu', NULL),
(10, 'Disque dur', 180000.00, 230000.00, 0.30, 'Noir', NULL),
(11, 'Routeur', 90000.00, 120000.00, 0.50, 'Blanc', NULL),
(12, 'Webcam', 55000.00, 75000.00, 0.20, 'Noir', NULL),
(13, 'Microphone', 70000.00, 95000.00, 0.60, 'Gris', NULL),
(14, 'Haut parleur', 85000.00, 110000.00, 1.20, 'Noir', NULL),
(15, 'Onduleur', 250000.00, 320000.00, 3.50, 'Noir', NULL),
(16, 'Cable HDMI', 10000.00, 18000.00, 0.15, 'Noir', NULL),
(17, 'Chargeur', 20000.00, 35000.00, 0.20, 'Blanc', NULL),
(18, 'Sac ordinateur', 45000.00, 65000.00, 0.80, 'Noir', NULL),
(19, 'Projecteur', 900000.00, 1100000.00, 3.00, 'Blanc', NULL),
(20, 'Scanner', 300000.00, 380000.00, 4.50, 'Gris', NULL),
(21, 'Carte memoire', 18000.00, 28000.00, 0.02, 'Noir', NULL),
(22, 'Ventilateur', 65000.00, 85000.00, 2.00, 'Blanc', NULL),
(23, 'Lampe LED', 12000.00, 22000.00, 0.30, 'Blanc', NULL),
(24, 'Multiprise', 15000.00, 25000.00, 0.40, 'Noir', NULL),
(25, 'Batterie externe', 80000.00, 105000.00, 0.50, 'Bleu', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `client`
--

CREATE TABLE `client` (
  `n_cl` int(11) NOT NULL,
  `nom_cl` varchar(100) NOT NULL,
  `adresse_cl` varchar(150) DEFAULT NULL,
  `tel_cl` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `client`
--

INSERT INTO `client` (`n_cl`, `nom_cl`, `adresse_cl`, `tel_cl`) VALUES
(1, 'Rakoto Jean', 'Fianarantsoa', NULL),
(2, 'Rabe Marie', 'Antananarivo', NULL),
(3, 'Andria Paul', 'Toamasina', NULL),
(4, 'Rasoa Julie', 'Mahajanga', NULL),
(5, 'Ravao Michel', 'Toliara', NULL),
(6, 'Randria Alice', 'Antsirabe', NULL),
(7, 'Razanaka Pierre', 'Fianarantsoa', NULL),
(8, 'Rasolof Sarah', 'Antananarivo', NULL),
(9, 'Rajaon David', 'Ambositra', NULL),
(10, 'Rabeja Claire', 'Toamasina', NULL),
(11, 'Rakotoar Marc', 'Fianarantsoa', NULL),
(12, 'Rasoana Emma', 'Antananarivo', NULL),
(13, 'Ando Kevin', 'Toliara', NULL),
(14, 'Ravelo Sophie', 'Mahajanga', NULL),
(15, 'Razan Thomas', 'Antsirabe', NULL),
(16, 'Randria Nina', 'Fianarantsoa', NULL),
(17, 'Raja Daniel', 'Antananarivo', NULL),
(18, 'Raso Laura', 'Toamasina', NULL),
(19, 'Rakoto Patrick', 'Ambositra', NULL),
(20, 'Rabe Elodie', 'Toliara', NULL),
(21, 'Andry Louis', 'Fianarantsoa', NULL),
(22, 'Ravao Pauline', 'Antsirabe', NULL),
(23, 'Rasoa Eric', 'Antananarivo', NULL),
(24, 'Rajaon Alice', 'Mahajanga', NULL),
(25, 'Ravaka Marc', 'Toamasina', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `commande`
--

CREATE TABLE `commande` (
  `n_cde` int(11) NOT NULL,
  `n_cl` int(11) DEFAULT NULL,
  `date_cde` date DEFAULT NULL,
  `n_four` int(11) DEFAULT NULL,
  `statut_cde` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `commande`
--

INSERT INTO `commande` (`n_cde`, `n_cl`, `date_cde`, `n_four`, `statut_cde`) VALUES
(1, 1, '2026-01-01', 1, NULL),
(2, 2, '2026-01-02', 2, NULL),
(3, 3, '2026-01-03', 3, NULL),
(4, 4, '2026-01-04', 4, NULL),
(5, 5, '2026-01-05', 5, NULL),
(6, 6, '2026-01-06', 6, NULL),
(7, 7, '2026-01-07', 7, NULL),
(8, 8, '2026-01-08', 8, NULL),
(9, 9, '2026-01-09', 9, NULL),
(10, 10, '2026-01-10', 10, NULL),
(11, 11, '2026-01-11', 11, NULL),
(12, 12, '2026-01-12', 12, NULL),
(13, 13, '2026-01-13', 13, NULL),
(14, 14, '2026-01-14', 14, NULL),
(15, 15, '2026-01-15', 15, NULL),
(16, 16, '2026-01-16', 16, NULL),
(17, 17, '2026-01-17', 17, NULL),
(18, 18, '2026-01-18', 18, NULL),
(19, 19, '2026-01-19', 19, NULL),
(20, 20, '2026-01-20', 20, NULL),
(21, 21, '2026-01-21', 21, NULL),
(22, 22, '2026-01-22', 22, NULL),
(23, 23, '2026-01-23', 23, NULL),
(24, 24, '2026-01-24', 24, NULL),
(25, 25, '2026-01-25', 25, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `fournisseur`
--

CREATE TABLE `fournisseur` (
  `n_four` int(11) NOT NULL,
  `nom_four` varchar(100) NOT NULL,
  `adresse_four` varchar(150) DEFAULT NULL,
  `tel_four` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `fournisseur`
--

INSERT INTO `fournisseur` (`n_four`, `nom_four`, `adresse_four`, `tel_four`) VALUES
(1, 'Fournisseur Alpha', 'Antananarivo', NULL),
(2, 'Fournisseur Beta', 'Toamasina', NULL),
(3, 'Fournisseur Gamma', 'Fianarantsoa', NULL),
(4, 'Fournisseur Delta', 'Mahajanga', NULL),
(5, 'Fournisseur Epsilon', 'Toliara', NULL),
(6, 'Societe Mada Plus', 'Antsirabe', NULL),
(7, 'Commerce Central', 'Antananarivo', NULL),
(8, 'Distrib Express', 'Toamasina', NULL),
(9, 'Grossiste Sud', 'Toliara', NULL),
(10, 'Grossiste Nord', 'Antsiranana', NULL),
(11, 'Mada Distribution', 'Fianarantsoa', NULL),
(12, 'Pro Equipement', 'Antananarivo', NULL),
(13, 'Techno Mada', 'Toamasina', NULL),
(14, 'Import Export Mada', 'Mahajanga', NULL),
(15, 'Sakafo Plus', 'Antsirabe', NULL),
(16, 'Electro Service', 'Antananarivo', NULL),
(17, 'Mada Textile', 'Fianarantsoa', NULL),
(18, 'Batipro', 'Toliara', NULL),
(19, 'Fournitures Pro', 'Toamasina', NULL),
(20, 'Univers Commerce', 'Antananarivo', NULL),
(21, 'Societe Horizon', 'Mahajanga', NULL),
(22, 'Mada Fournitures', 'Antsirabe', NULL),
(23, 'Distribution Rapide', 'Fianarantsoa', NULL),
(24, 'Entreprise Soleil', 'Toliara', NULL),
(25, 'Commerce Moderne', 'Antananarivo', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `ligne_cde`
--

CREATE TABLE `ligne_cde` (
  `n_cde` int(11) NOT NULL,
  `n_ligne` int(11) NOT NULL,
  `n_art` int(11) DEFAULT NULL,
  `qte_cde` int(11) DEFAULT NULL,
  `remise` decimal(5,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `ligne_cde`
--

INSERT INTO `ligne_cde` (`n_cde`, `n_ligne`, `n_art`, `qte_cde`, `remise`) VALUES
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

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`n_art`);

--
-- Index pour la table `client`
--
ALTER TABLE `client`
  ADD PRIMARY KEY (`n_cl`);

--
-- Index pour la table `commande`
--
ALTER TABLE `commande`
  ADD PRIMARY KEY (`n_cde`),
  ADD KEY `n_cl` (`n_cl`),
  ADD KEY `n_four` (`n_four`);

--
-- Index pour la table `fournisseur`
--
ALTER TABLE `fournisseur`
  ADD PRIMARY KEY (`n_four`);

--
-- Index pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD PRIMARY KEY (`n_cde`,`n_ligne`),
  ADD KEY `n_art` (`n_art`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `commande`
--
ALTER TABLE `commande`
  ADD CONSTRAINT `commande_ibfk_1` FOREIGN KEY (`n_cl`) REFERENCES `client` (`n_cl`),
  ADD CONSTRAINT `commande_ibfk_2` FOREIGN KEY (`n_four`) REFERENCES `fournisseur` (`n_four`);

--
-- Contraintes pour la table `ligne_cde`
--
ALTER TABLE `ligne_cde`
  ADD CONSTRAINT `ligne_cde_ibfk_1` FOREIGN KEY (`n_cde`) REFERENCES `commande` (`n_cde`),
  ADD CONSTRAINT `ligne_cde_ibfk_2` FOREIGN KEY (`n_art`) REFERENCES `article` (`n_art`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
