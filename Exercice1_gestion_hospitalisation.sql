-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 09 déc. 2026 à 15:14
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
-- Base de données : `gestion_hospitalisation`
--

-- --------------------------------------------------------

--
-- Structure de la table `chirurg`
--

CREATE TABLE `chirurg` (
  `code_ch` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `specialite` varchar(80) NOT NULL,
  `experience_annees` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `chirurg`
--

INSERT INTO `chirurg` (`code_ch`, `nom`, `specialite`, `experience_annees`) VALUES
(1, 'Rakoto Jean', 'Chirurgie generale', NULL),
(2, 'Rabe Marie', 'Cardiologie', NULL),
(3, 'Andria Paul', 'Neurochirurgie', NULL),
(4, 'Rasoa Luc', 'Orthopedie', NULL),
(5, 'Ravao Anna', 'Chirurgie pediatrique', NULL),
(6, 'Randria Marc', 'Chirurgie generale', NULL),
(7, 'Razanaka Julie', 'Cardiologie', NULL),
(8, 'Rasolof Pierre', 'Neurochirurgie', NULL),
(9, 'Rajaon Claire', 'Orthopedie', NULL),
(10, 'Rabeja David', 'Chirurgie pediatrique', NULL),
(11, 'Rakotoar Sarah', 'Chirurgie generale', NULL),
(12, 'Rasoana Paul', 'Cardiologie', NULL),
(13, 'Ando Kevin', 'Neurochirurgie', NULL),
(14, 'Ravelo Sophie', 'Orthopedie', NULL),
(15, 'Razan Michel', 'Chirurgie pediatrique', NULL),
(16, 'Randria Alice', 'Chirurgie generale', NULL),
(17, 'Raja Thomas', 'Cardiologie', NULL),
(18, 'Raso Nina', 'Neurochirurgie', NULL),
(19, 'Rakoto Daniel', 'Orthopedie', NULL),
(20, 'Rabe Emma', 'Chirurgie pediatrique', NULL),
(21, 'Andry Louis', 'Chirurgie generale', NULL),
(22, 'Ravao Laura', 'Cardiologie', NULL),
(23, 'Rasoa Eric', 'Neurochirurgie', NULL),
(24, 'Rajaon Elodie', 'Orthopedie', NULL),
(25, 'Ravaka Patrick', 'Chirurgie pediatrique', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `malade`
--

CREATE TABLE `malade` (
  `code_mal` int(11) NOT NULL,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `adresse` varchar(100) DEFAULT NULL,
  `tel` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `malade`
--

INSERT INTO `malade` (`code_mal`, `nom`, `prenom`, `adresse`, `tel`, `email`) VALUES
(1, 'Rakoto', 'Jean', 'Fianarantsoa', '0340000001', NULL),
(2, 'Rabe', 'Marie', 'Antananarivo', '0340000002', NULL),
(3, 'Rasoa', 'Paul', 'Toliara', '0340000003', NULL),
(4, 'Andria', 'Luc', 'Mahajanga', '0340000004', NULL),
(5, 'Razanaka', 'Anna', 'Toamasina', '0340000005', NULL),
(6, 'Randria', 'Marc', 'Fianarantsoa', '0340000006', NULL),
(7, 'Ravao', 'Julie', 'Antsirabe', '0340000007', NULL),
(8, 'Rasolof', 'Pierre', 'Antananarivo', '0340000008', NULL),
(9, 'Rajaon', 'Claire', 'Fianarantsoa', '0340000009', NULL),
(10, 'Rabeja', 'David', 'Toliara', '0340000010', NULL),
(11, 'Rakotoar', 'Sarah', 'Ambositra', '0340000011', NULL),
(12, 'Rasoana', 'Pauline', 'Antananarivo', '0340000012', NULL),
(13, 'Ando', 'Kevin', 'Fianarantsoa', '0340000013', NULL),
(14, 'Ravelo', 'Sophie', 'Toamasina', '0340000014', NULL),
(15, 'Razan', 'Michel', 'Mahajanga', '0340000015', NULL),
(16, 'Randria', 'Alice', 'Fianarantsoa', '0340000016', NULL),
(17, 'Raja', 'Thomas', 'Antsirabe', '0340000017', NULL),
(18, 'Raso', 'Nina', 'Toliara', '0340000018', NULL),
(19, 'Rakoto', 'Daniel', 'Antananarivo', '0340000019', NULL),
(20, 'Rabe', 'Emma', 'Fianarantsoa', '0340000020', NULL),
(21, 'Andry', 'Louis', 'Ambositra', '0340000021', NULL),
(22, 'Ravao', 'Laura', 'Toamasina', '0340000022', NULL),
(23, 'Rasoa', 'Eric', 'Antsirabe', '0340000023', NULL),
(24, 'Rajaon', 'Elodie', 'Fianarantsoa', '0340000024', NULL),
(25, 'Ravaka', 'Patrick', 'Antananarivo', '0340000025', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `occupe`
--

CREATE TABLE `occupe` (
  `code_mal` int(11) NOT NULL,
  `date_deb` date NOT NULL,
  `date_fin` date DEFAULT NULL,
  `num_lit` int(11) NOT NULL,
  `type_chambre` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `occupe`
--

INSERT INTO `occupe` (`code_mal`, `date_deb`, `date_fin`, `num_lit`, `type_chambre`) VALUES
(1, '2026-01-01', '2026-01-05', 101, NULL),
(2, '2026-01-02', '2026-01-06', 102, NULL),
(3, '2026-01-03', '2026-01-07', 103, NULL),
(4, '2026-01-04', '2026-01-08', 104, NULL),
(5, '2026-01-05', '2026-01-09', 105, NULL),
(6, '2026-01-06', '2026-01-10', 106, NULL),
(7, '2026-01-07', '2026-01-11', 107, NULL),
(8, '2026-01-08', '2026-01-12', 108, NULL),
(9, '2026-01-09', '2026-01-13', 109, NULL),
(10, '2026-01-10', '2026-01-14', 110, NULL),
(11, '2026-01-11', '2026-01-15', 111, NULL),
(12, '2026-01-12', '2026-01-16', 112, NULL),
(13, '2026-01-13', '2026-01-17', 113, NULL),
(14, '2026-01-14', '2026-01-18', 114, NULL),
(15, '2026-01-15', '2026-01-19', 115, NULL),
(16, '2026-01-16', '2026-01-20', 116, NULL),
(17, '2026-01-17', '2026-01-21', 117, NULL),
(18, '2026-01-18', '2026-01-22', 118, NULL),
(19, '2026-01-19', '2026-01-23', 119, NULL),
(20, '2026-01-20', '2026-01-24', 120, NULL),
(21, '2026-01-21', '2026-01-25', 121, NULL),
(22, '2026-01-22', '2026-01-26', 122, NULL),
(23, '2026-01-23', '2026-01-27', 123, NULL),
(24, '2026-01-24', '2026-01-28', 124, NULL),
(25, '2026-01-25', '2026-01-29', 125, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `opere`
--

CREATE TABLE `opere` (
  `code_ch` int(11) NOT NULL,
  `code_mal` int(11) NOT NULL,
  `date_op` date NOT NULL,
  `nature` varchar(100) DEFAULT NULL,
  `heure` time NOT NULL,
  `observation` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `opere`
--

INSERT INTO `opere` (`code_ch`, `code_mal`, `date_op`, `nature`, `heure`, `observation`) VALUES
(1, 1, '2026-02-01', 'Appendicectomie', '08:00:00', NULL),
(2, 2, '2026-02-02', 'Operation cardiaque', '09:00:00', NULL),
(3, 3, '2026-02-03', 'Operation neurologique', '10:00:00', NULL),
(4, 4, '2026-02-04', 'Fracture du bras', '11:00:00', NULL),
(5, 5, '2026-02-05', 'Operation pediatrique', '08:30:00', NULL),
(6, 6, '2026-02-06', 'Chirurgie abdominale', '09:30:00', NULL),
(7, 7, '2026-02-07', 'Operation cardiaque', '10:30:00', NULL),
(8, 8, '2026-02-08', 'Chirurgie cerebrale', '11:30:00', NULL),
(9, 9, '2026-02-09', 'Operation du genou', '08:00:00', NULL),
(10, 10, '2026-02-10', 'Chirurgie pediatrique', '09:00:00', NULL),
(11, 11, '2026-02-11', 'Appendicectomie', '10:00:00', NULL),
(12, 12, '2026-02-12', 'Operation cardiaque', '11:00:00', NULL),
(13, 13, '2026-02-13', 'Chirurgie neurologique', '08:30:00', NULL),
(14, 14, '2026-02-14', 'Fracture de la jambe', '09:30:00', NULL),
(15, 15, '2026-02-15', 'Operation pediatrique', '10:30:00', NULL),
(16, 16, '2026-02-16', 'Chirurgie abdominale', '11:30:00', NULL),
(17, 17, '2026-02-17', 'Operation cardiaque', '08:00:00', NULL),
(18, 18, '2026-02-18', 'Chirurgie cerebrale', '09:00:00', NULL),
(19, 19, '2026-02-19', 'Operation du genou', '10:00:00', NULL),
(20, 20, '2026-02-20', 'Chirurgie pediatrique', '11:00:00', NULL),
(21, 21, '2026-02-21', 'Appendicectomie', '08:30:00', NULL),
(22, 22, '2026-02-22', 'Operation cardiaque', '09:30:00', NULL),
(23, 23, '2026-02-23', 'Chirurgie neurologique', '10:30:00', NULL),
(24, 24, '2026-02-24', 'Fracture du bras', '11:30:00', NULL),
(25, 25, '2026-02-25', 'Chirurgie pediatrique', '08:00:00', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `chirurg`
--
ALTER TABLE `chirurg`
  ADD PRIMARY KEY (`code_ch`);

--
-- Index pour la table `malade`
--
ALTER TABLE `malade`
  ADD PRIMARY KEY (`code_mal`);

--
-- Index pour la table `occupe`
--
ALTER TABLE `occupe`
  ADD PRIMARY KEY (`code_mal`,`date_deb`);

--
-- Index pour la table `opere`
--
ALTER TABLE `opere`
  ADD PRIMARY KEY (`code_ch`,`code_mal`,`date_op`,`heure`),
  ADD KEY `code_mal` (`code_mal`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `occupe`
--
ALTER TABLE `occupe`
  ADD CONSTRAINT `occupe_ibfk_1` FOREIGN KEY (`code_mal`) REFERENCES `malade` (`code_mal`);

--
-- Contraintes pour la table `opere`
--
ALTER TABLE `opere`
  ADD CONSTRAINT `opere_ibfk_1` FOREIGN KEY (`code_ch`) REFERENCES `chirurg` (`code_ch`),
  ADD CONSTRAINT `opere_ibfk_2` FOREIGN KEY (`code_mal`) REFERENCES `malade` (`code_mal`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
