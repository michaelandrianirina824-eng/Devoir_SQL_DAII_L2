-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 15:18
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
-- Base de données : `gestion_boisson`
--

-- --------------------------------------------------------

--
-- Structure de la table `boisson`
--

CREATE TABLE `boisson` (
  `n_bois` int(11) NOT NULL,
  `origine` varchar(100) NOT NULL,
  `date_fab` date DEFAULT NULL,
  `concentration` decimal(5,2) DEFAULT NULL,
  `nom_boisson` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `boisson`
--

INSERT INTO `boisson` (`n_bois`, `origine`, `date_fab`, `concentration`, `nom_boisson`) VALUES
(1, 'Madagascar', '2026-01-01', 5.00, NULL),
(2, 'France', '2026-01-02', 0.00, NULL),
(3, 'Italie', '2026-01-03', 12.00, NULL),
(4, 'Allemagne', '2026-01-04', 5.50, NULL),
(5, 'Bresil', '2026-01-05', 0.00, NULL),
(6, 'Madagascar', '2026-01-06', 6.00, NULL),
(7, 'Espagne', '2026-01-07', 11.00, NULL),
(8, 'Japon', '2026-01-08', 0.00, NULL),
(9, 'Etats-Unis', '2026-01-09', 4.50, NULL),
(10, 'Chine', '2026-01-10', 0.00, NULL),
(11, 'Madagascar', '2026-01-11', 7.00, NULL),
(12, 'France', '2026-01-12', 13.00, NULL),
(13, 'Italie', '2026-01-13', 0.00, NULL),
(14, 'Allemagne', '2026-01-14', 5.00, NULL),
(15, 'Bresil', '2026-01-15', 0.00, NULL),
(16, 'Madagascar', '2026-01-16', 8.00, NULL),
(17, 'Espagne', '2026-01-17', 12.50, NULL),
(18, 'Japon', '2026-01-18', 0.00, NULL),
(19, 'Etats-Unis', '2026-01-19', 5.00, NULL),
(20, 'Chine', '2026-01-20', 0.00, NULL),
(21, 'Madagascar', '2026-01-21', 4.00, NULL),
(22, 'France', '2026-01-22', 10.00, NULL),
(23, 'Italie', '2026-01-23', 0.00, NULL),
(24, 'Allemagne', '2026-01-24', 6.00, NULL),
(25, 'Bresil', '2026-01-25', 0.00, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `bus`
--

CREATE TABLE `bus` (
  `n_buv` int(11) NOT NULL,
  `n_bois` int(11) NOT NULL,
  `quantite` int(11) NOT NULL,
  `date_consommation` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `bus`
--

INSERT INTO `bus` (`n_buv`, `n_bois`, `quantite`, `date_consommation`) VALUES
(1, 1, 2, NULL),
(2, 2, 3, NULL),
(3, 3, 1, NULL),
(4, 4, 4, NULL),
(5, 5, 2, NULL),
(6, 6, 3, NULL),
(7, 7, 1, NULL),
(8, 8, 5, NULL),
(9, 9, 2, NULL),
(10, 10, 3, NULL),
(11, 11, 1, NULL),
(12, 12, 4, NULL),
(13, 13, 2, NULL),
(14, 14, 3, NULL),
(15, 15, 1, NULL),
(16, 16, 5, NULL),
(17, 17, 2, NULL),
(18, 18, 3, NULL),
(19, 19, 1, NULL),
(20, 20, 4, NULL),
(21, 21, 2, NULL),
(22, 22, 3, NULL),
(23, 23, 1, NULL),
(24, 24, 5, NULL),
(25, 25, 2, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `buveur`
--

CREATE TABLE `buveur` (
  `n_buv` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `adresse` varchar(150) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `buveur`
--

INSERT INTO `buveur` (`n_buv`, `nom`, `adresse`, `telephone`) VALUES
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

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `boisson`
--
ALTER TABLE `boisson`
  ADD PRIMARY KEY (`n_bois`);

--
-- Index pour la table `bus`
--
ALTER TABLE `bus`
  ADD PRIMARY KEY (`n_buv`,`n_bois`),
  ADD KEY `n_bois` (`n_bois`);

--
-- Index pour la table `buveur`
--
ALTER TABLE `buveur`
  ADD PRIMARY KEY (`n_buv`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `bus`
--
ALTER TABLE `bus`
  ADD CONSTRAINT `bus_ibfk_1` FOREIGN KEY (`n_buv`) REFERENCES `buveur` (`n_buv`),
  ADD CONSTRAINT `bus_ibfk_2` FOREIGN KEY (`n_bois`) REFERENCES `boisson` (`n_bois`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
