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
-- Base de données : `gestion_universite`
--

-- --------------------------------------------------------

--
-- Structure de la table `affectation`
--

CREATE TABLE `affectation` (
  `nom_et` varchar(100) NOT NULL,
  `groupe` varchar(30) DEFAULT NULL,
  `date_affectation` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `affectation`
--

INSERT INTO `affectation` (`nom_et`, `groupe`, `date_affectation`) VALUES
('Etudiant 01', 'Groupe A', NULL),
('Etudiant 02', 'Groupe B', NULL),
('Etudiant 03', 'Groupe C', NULL),
('Etudiant 04', 'Groupe D', NULL),
('Etudiant 05', 'Groupe E', NULL),
('Etudiant 06', 'Groupe A', NULL),
('Etudiant 07', 'Groupe B', NULL),
('Etudiant 08', 'Groupe C', NULL),
('Etudiant 09', 'Groupe D', NULL),
('Etudiant 10', 'Groupe E', NULL),
('Etudiant 11', 'Groupe A', NULL),
('Etudiant 12', 'Groupe B', NULL),
('Etudiant 13', 'Groupe C', NULL),
('Etudiant 14', 'Groupe D', NULL),
('Etudiant 15', 'Groupe E', NULL),
('Etudiant 16', 'Groupe A', NULL),
('Etudiant 17', 'Groupe B', NULL),
('Etudiant 18', 'Groupe C', NULL),
('Etudiant 19', 'Groupe D', NULL),
('Etudiant 20', 'Groupe E', NULL),
('Etudiant 21', 'Groupe A', NULL),
('Etudiant 22', 'Groupe B', NULL),
('Etudiant 23', 'Groupe C', NULL),
('Etudiant 24', 'Groupe D', NULL),
('Etudiant 25', 'Groupe E', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `emploi_temps`
--

CREATE TABLE `emploi_temps` (
  `nom_ens` varchar(100) NOT NULL,
  `groupe` varchar(30) NOT NULL,
  `matiere` varchar(100) NOT NULL,
  `salle` varchar(30) DEFAULT NULL,
  `jour` varchar(20) NOT NULL,
  `heure` time NOT NULL,
  `activite_pedag` varchar(100) DEFAULT NULL,
  `duree` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `emploi_temps`
--

INSERT INTO `emploi_temps` (`nom_ens`, `groupe`, `matiere`, `salle`, `jour`, `heure`, `activite_pedag`, `duree`) VALUES
('Enseignant 01', 'Groupe A', 'Base de donnees', 'Salle 01', 'Lundi', '08:00:00', 'Cours', NULL),
('Enseignant 02', 'Groupe B', 'Mathematiques', 'Salle 02', 'Mardi', '09:00:00', 'Cours', NULL),
('Enseignant 03', 'Groupe C', 'Francais', 'Salle 03', 'Mercredi', '10:00:00', 'Travaux diriges', NULL),
('Enseignant 04', 'Groupe D', 'Droit civil', 'Salle 04', 'Jeudi', '08:00:00', 'Cours', NULL),
('Enseignant 05', 'Groupe E', 'Economie', 'Salle 05', 'Vendredi', '09:00:00', 'Cours', NULL),
('Enseignant 06', 'Groupe A', 'Biologie', 'Salle 06', 'Lundi', '10:00:00', 'Travaux pratiques', NULL),
('Enseignant 07', 'Groupe B', 'Gestion', 'Salle 07', 'Mardi', '11:00:00', 'Cours', NULL),
('Enseignant 08', 'Groupe C', 'Algebre', 'Salle 08', 'Mercredi', '08:00:00', 'Cours', NULL),
('Enseignant 09', 'Groupe D', 'Mecanique', 'Salle 09', 'Jeudi', '09:00:00', 'Travaux pratiques', NULL),
('Enseignant 10', 'Groupe E', 'Chimie', 'Salle 10', 'Vendredi', '10:00:00', 'Cours', NULL),
('Enseignant 11', 'Groupe A', 'Genetique', 'Salle 11', 'Lundi', '11:00:00', 'Cours', NULL),
('Enseignant 12', 'Groupe B', 'Histoire', 'Salle 12', 'Mardi', '08:00:00', 'Cours', NULL),
('Enseignant 13', 'Groupe C', 'Geographie', 'Salle 13', 'Mercredi', '09:00:00', 'Cours', NULL),
('Enseignant 14', 'Groupe D', 'Philosophie', 'Salle 14', 'Jeudi', '10:00:00', 'Travaux diriges', NULL),
('Enseignant 15', 'Groupe E', 'Sociologie', 'Salle 15', 'Vendredi', '11:00:00', 'Cours', NULL),
('Enseignant 16', 'Groupe A', 'Agriculture', 'Salle 16', 'Lundi', '13:00:00', 'Travaux pratiques', NULL),
('Enseignant 17', 'Groupe B', 'Marketing', 'Salle 17', 'Mardi', '14:00:00', 'Cours', NULL),
('Enseignant 18', 'Groupe C', 'Tourisme', 'Salle 18', 'Mercredi', '13:00:00', 'Cours', NULL),
('Enseignant 19', 'Groupe D', 'Communication', 'Salle 19', 'Jeudi', '14:00:00', 'Cours', NULL),
('Enseignant 20', 'Groupe E', 'Pedagogie', 'Salle 20', 'Vendredi', '13:00:00', 'Travaux diriges', NULL),
('Enseignant 21', 'Groupe A', 'Programmation', 'Salle 21', 'Lundi', '14:00:00', 'Travaux pratiques', NULL),
('Enseignant 22', 'Groupe B', 'Architecture', 'Salle 22', 'Mardi', '15:00:00', 'Cours', NULL),
('Enseignant 23', 'Groupe C', 'Environnement', 'Salle 23', 'Mercredi', '14:00:00', 'Cours', NULL),
('Enseignant 24', 'Groupe D', 'Statistique', 'Salle 24', 'Jeudi', '15:00:00', 'Cours', NULL),
('Enseignant 25', 'Groupe E', 'Linguistique', 'Salle 25', 'Vendredi', '14:00:00', 'Cours', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `enseignant`
--

CREATE TABLE `enseignant` (
  `nom_ens` varchar(100) NOT NULL,
  `age_ens` int(11) DEFAULT NULL,
  `nom_fac` varchar(100) DEFAULT NULL,
  `grade` varchar(50) DEFAULT NULL,
  `salaire` decimal(12,2) DEFAULT NULL,
  `specialite` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `enseignant`
--

INSERT INTO `enseignant` (`nom_ens`, `age_ens`, `nom_fac`, `grade`, `salaire`, `specialite`) VALUES
('Enseignant 01', 35, 'Faculte Informatique', 'Professeur', 1500000.00, NULL),
('Enseignant 02', 40, 'Faculte Sciences', 'Maitre de conferences', 1300000.00, NULL),
('Enseignant 03', 38, 'Faculte Lettres', 'Assistant', 900000.00, NULL),
('Enseignant 04', 45, 'Faculte Droit', 'Professeur', 1600000.00, NULL),
('Enseignant 05', 42, 'Faculte Economie', 'Maitre de conferences', 1400000.00, NULL),
('Enseignant 06', 37, 'Faculte Medecine', 'Professeur', 1700000.00, NULL),
('Enseignant 07', 39, 'Faculte Gestion', 'Assistant', 950000.00, NULL),
('Enseignant 08', 41, 'Faculte Maths', 'Professeur', 1550000.00, NULL),
('Enseignant 09', 36, 'Faculte Physique', 'Assistant', 1000000.00, NULL),
('Enseignant 10', 44, 'Faculte Chimie', 'Professeur', 1650000.00, NULL),
('Enseignant 11', 43, 'Faculte Biologie', 'Maitre de conferences', 1350000.00, NULL),
('Enseignant 12', 34, 'Faculte Histoire', 'Assistant', 920000.00, NULL),
('Enseignant 13', 40, 'Faculte Geographie', 'Professeur', 1500000.00, NULL),
('Enseignant 14', 38, 'Faculte Philosophie', 'Assistant', 980000.00, NULL),
('Enseignant 15', 46, 'Faculte Sociologie', 'Professeur', 1600000.00, NULL),
('Enseignant 16', 39, 'Faculte Agriculture', 'Maitre de conferences', 1250000.00, NULL),
('Enseignant 17', 41, 'Faculte Commerce', 'Professeur', 1550000.00, NULL),
('Enseignant 18', 35, 'Faculte Tourisme', 'Assistant', 900000.00, NULL),
('Enseignant 19', 42, 'Faculte Communication', 'Professeur', 1450000.00, NULL),
('Enseignant 20', 37, 'Faculte Education', 'Maitre de conferences', 1300000.00, NULL),
('Enseignant 21', 45, 'Faculte Technologie', 'Professeur', 1700000.00, NULL),
('Enseignant 22', 36, 'Faculte Architecture', 'Assistant', 950000.00, NULL),
('Enseignant 23', 43, 'Faculte Environnement', 'Professeur', 1500000.00, NULL),
('Enseignant 24', 40, 'Faculte Statistique', 'Maitre de conferences', 1350000.00, NULL),
('Enseignant 25', 38, 'Faculte Linguistique', 'Assistant', 1000000.00, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `etudiant`
--

CREATE TABLE `etudiant` (
  `nom_etud` varchar(100) NOT NULL,
  `age_etud` int(11) DEFAULT NULL,
  `ville` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `etudiant`
--

INSERT INTO `etudiant` (`nom_etud`, `age_etud`, `ville`, `telephone`) VALUES
('Etudiant 01', 20, 'Fianarantsoa', NULL),
('Etudiant 02', 21, 'Antananarivo', NULL),
('Etudiant 03', 22, 'Toamasina', NULL),
('Etudiant 04', 19, 'Mahajanga', NULL),
('Etudiant 05', 23, 'Toliara', NULL),
('Etudiant 06', 20, 'Antsirabe', NULL),
('Etudiant 07', 21, 'Fianarantsoa', NULL),
('Etudiant 08', 22, 'Antananarivo', NULL),
('Etudiant 09', 24, 'Toamasina', NULL),
('Etudiant 10', 19, 'Mahajanga', NULL),
('Etudiant 11', 20, 'Toliara', NULL),
('Etudiant 12', 21, 'Antsirabe', NULL),
('Etudiant 13', 23, 'Fianarantsoa', NULL),
('Etudiant 14', 22, 'Antananarivo', NULL),
('Etudiant 15', 20, 'Toamasina', NULL),
('Etudiant 16', 21, 'Mahajanga', NULL),
('Etudiant 17', 22, 'Toliara', NULL),
('Etudiant 18', 23, 'Antsirabe', NULL),
('Etudiant 19', 19, 'Fianarantsoa', NULL),
('Etudiant 20', 20, 'Antananarivo', NULL),
('Etudiant 21', 21, 'Toamasina', NULL),
('Etudiant 22', 22, 'Mahajanga', NULL),
('Etudiant 23', 24, 'Toliara', NULL),
('Etudiant 24', 20, 'Antsirabe', NULL),
('Etudiant 25', 23, 'Fianarantsoa', NULL);

-- --------------------------------------------------------

--
-- Structure de la table `faculte`
--

CREATE TABLE `faculte` (
  `nom_fac` varchar(100) NOT NULL,
  `localite` varchar(100) DEFAULT NULL,
  `recteur` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `faculte`
--

INSERT INTO `faculte` (`nom_fac`, `localite`, `recteur`, `telephone`) VALUES
('Faculte Agriculture', 'Mahajanga', 'Dr Randria', NULL),
('Faculte Architecture', 'Mahajanga', 'Dr Rasoa', NULL),
('Faculte Biologie', 'Toliara', 'Dr Rakotoar', NULL),
('Faculte Chimie', 'Mahajanga', 'Dr Rabeja', NULL),
('Faculte Commerce', 'Toliara', 'Dr Raja', NULL),
('Faculte Communication', 'Fianarantsoa', 'Dr Rakoto', NULL),
('Faculte Droit', 'Mahajanga', 'Dr Rasoa', NULL),
('Faculte Economie', 'Toliara', 'Dr Ravao', NULL),
('Faculte Education', 'Antananarivo', 'Dr Rabe', NULL),
('Faculte Environnement', 'Toliara', 'Dr Ravao', NULL),
('Faculte Geographie', 'Fianarantsoa', 'Dr Ando', NULL),
('Faculte Gestion', 'Fianarantsoa', 'Dr Razanaka', NULL),
('Faculte Histoire', 'Antsirabe', 'Dr Rasoana', NULL),
('Faculte Informatique', 'Fianarantsoa', 'Dr Rakoto', NULL),
('Faculte Lettres', 'Toamasina', 'Dr Andria', NULL),
('Faculte Linguistique', 'Fianarantsoa', 'Dr Marc', NULL),
('Faculte Maths', 'Antananarivo', 'Dr Rasolof', NULL),
('Faculte Medecine', 'Antsirabe', 'Dr Randria', NULL),
('Faculte Philosophie', 'Antananarivo', 'Dr Ravelo', NULL),
('Faculte Physique', 'Toamasina', 'Dr Rajaon', NULL),
('Faculte Sciences', 'Antananarivo', 'Dr Rabe', NULL),
('Faculte Sociologie', 'Toamasina', 'Dr Razan', NULL),
('Faculte Statistique', 'Antsirabe', 'Dr Nina', NULL),
('Faculte Technologie', 'Toamasina', 'Dr Andria', NULL),
('Faculte Tourisme', 'Antsirabe', 'Dr Raso', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `affectation`
--
ALTER TABLE `affectation`
  ADD PRIMARY KEY (`nom_et`);

--
-- Index pour la table `emploi_temps`
--
ALTER TABLE `emploi_temps`
  ADD PRIMARY KEY (`nom_ens`,`groupe`,`matiere`,`jour`,`heure`);

--
-- Index pour la table `enseignant`
--
ALTER TABLE `enseignant`
  ADD PRIMARY KEY (`nom_ens`),
  ADD KEY `nom_fac` (`nom_fac`);

--
-- Index pour la table `etudiant`
--
ALTER TABLE `etudiant`
  ADD PRIMARY KEY (`nom_etud`);

--
-- Index pour la table `faculte`
--
ALTER TABLE `faculte`
  ADD PRIMARY KEY (`nom_fac`);

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `affectation`
--
ALTER TABLE `affectation`
  ADD CONSTRAINT `affectation_ibfk_1` FOREIGN KEY (`nom_et`) REFERENCES `etudiant` (`nom_etud`);

--
-- Contraintes pour la table `emploi_temps`
--
ALTER TABLE `emploi_temps`
  ADD CONSTRAINT `emploi_temps_ibfk_1` FOREIGN KEY (`nom_ens`) REFERENCES `enseignant` (`nom_ens`);

--
-- Contraintes pour la table `enseignant`
--
ALTER TABLE `enseignant`
  ADD CONSTRAINT `enseignant_ibfk_1` FOREIGN KEY (`nom_fac`) REFERENCES `faculte` (`nom_fac`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
