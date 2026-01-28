-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : mer. 28 jan. 2026 à 16:44
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `controle_acces_rfid`
--

-- --------------------------------------------------------

--
-- Structure de la table `led_config`
--

CREATE TABLE `led_config` (
  `id` int(11) NOT NULL,
  `couleur` varchar(7) DEFAULT '#FFFFFF',
  `intensite` int(11) DEFAULT 50,
  `date_derniere_maj` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `led_config`
--

INSERT INTO `led_config` (`id`, `couleur`, `intensite`, `date_derniere_maj`) VALUES
(1, '#FFFFFF', 50, '2025-06-24 07:19:03');

-- --------------------------------------------------------

--
-- Structure de la table `logs_acces`
--

CREATE TABLE `logs_acces` (
  `id` int(11) NOT NULL,
  `rfid_uid` varchar(50) DEFAULT NULL,
  `type_acces` enum('entree','sortie','admin_action','pin_login') NOT NULL,
  `horodatage` timestamp NOT NULL DEFAULT current_timestamp(),
  `details` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `logs_acces`
--

INSERT INTO `logs_acces` (`id`, `rfid_uid`, `type_acces`, `horodatage`, `details`) VALUES
(3, 'SORTIE', 'sortie', '2025-06-24 17:18:52', 'bouton'),
(4, 'SORTIE', 'sortie', '2025-06-24 17:28:09', 'bouton'),
(5, 'SORTIE', 'sortie', '2025-06-24 17:52:16', 'bouton'),
(6, 'SORTIE', 'sortie', '2025-06-24 17:52:38', 'bouton'),
(7, 'SORTIE', 'sortie', '2025-06-24 18:17:48', 'bouton'),
(8, 'SORTIE', 'sortie', '2025-06-24 18:18:51', 'bouton'),
(9, 'SORTIE', 'sortie', '2025-06-24 18:29:39', 'bouton'),
(10, 'SORTIE', 'sortie', '2025-06-24 20:34:22', 'bouton'),
(11, 'SORTIE', 'sortie', '2025-06-24 20:43:03', 'bouton'),
(12, 'SORTIE', 'sortie', '2025-06-24 20:43:19', 'bouton'),
(13, 'SORTIE', 'sortie', '2025-06-24 20:47:42', 'bouton'),
(14, 'SORTIE', 'sortie', '2025-06-24 20:50:25', 'bouton'),
(15, 'SORTIE', 'sortie', '2025-06-24 20:50:54', 'bouton'),
(16, 'SORTIE', 'sortie', '2025-06-24 20:52:41', 'bouton'),
(17, 'SORTIE', 'sortie', '2025-06-24 20:55:17', 'bouton'),
(22, 'SORTIE', 'sortie', '2025-06-24 20:59:10', 'bouton'),
(23, 'SORTIE', 'sortie', '2025-06-24 21:02:30', 'bouton'),
(24, 'SORTIE', 'sortie', '2025-06-24 21:09:14', 'bouton'),
(25, 'SORTIE', 'sortie', '2025-06-24 21:15:59', 'bouton'),
(26, 'SORTIE', 'sortie', '2025-06-24 21:16:15', 'bouton'),
(27, 'SORTIE', 'sortie', '2025-06-24 21:26:16', 'bouton'),
(28, 'SORTIE', 'sortie', '2025-06-24 21:26:45', 'bouton'),
(32, 'SORTIE', 'sortie', '2025-06-24 21:32:27', 'bouton'),
(39, 'SORTIE', 'sortie', '2025-06-24 21:36:50', 'bouton'),
(40, 'SORTIE', 'sortie', '2025-06-24 21:41:46', 'bouton'),
(41, 'SORTIE', 'sortie', '2025-06-24 21:44:27', 'bouton'),
(42, 'SORTIE', 'sortie', '2025-06-24 21:44:56', 'bouton'),
(43, 'SORTIE', 'sortie', '2025-06-24 21:45:34', 'bouton'),
(44, 'SORTIE', 'sortie', '2025-06-24 22:39:39', 'bouton'),
(45, 'SORTIE', 'sortie', '2025-06-24 22:39:40', 'bouton'),
(46, 'SORTIE', 'sortie', '2025-06-24 22:40:56', 'bouton'),
(47, 'SORTIE', 'sortie', '2025-06-24 22:44:56', 'bouton'),
(48, 'SORTIE', 'sortie', '2025-06-24 22:49:36', 'bouton'),
(49, 'SORTIE', 'sortie', '2025-06-24 22:52:02', 'bouton'),
(50, 'SORTIE', 'sortie', '2025-06-24 22:52:56', 'bouton'),
(51, 'SORTIE', 'sortie', '2025-06-24 22:53:19', 'bouton'),
(52, 'SORTIE', 'sortie', '2025-06-24 22:53:41', 'bouton'),
(53, 'SORTIE', 'sortie', '2025-06-24 22:55:00', 'bouton'),
(54, 'SORTIE', 'sortie', '2025-06-24 22:56:09', 'bouton'),
(55, 'SORTIE', 'sortie', '2025-06-24 23:16:47', 'bouton'),
(56, 'SORTIE', 'sortie', '2025-06-24 23:19:19', 'bouton'),
(57, 'SORTIE', 'sortie', '2025-06-24 23:25:25', 'bouton'),
(58, 'SORTIE', 'sortie', '2025-06-24 23:32:23', 'bouton'),
(59, 'SORTIE', 'sortie', '2025-06-24 23:34:27', 'bouton'),
(60, 'SORTIE', 'sortie', '2025-06-24 23:35:12', 'bouton'),
(61, 'SORTIE', 'sortie', '2025-06-24 23:36:41', 'bouton'),
(62, 'SORTIE', 'sortie', '2025-06-24 23:40:19', 'bouton'),
(63, 'SORTIE', 'sortie', '2025-06-24 23:41:19', 'bouton'),
(64, 'SORTIE', 'sortie', '2025-06-24 23:42:02', 'bouton'),
(65, 'SORTIE', 'sortie', '2025-06-24 23:43:29', 'bouton'),
(66, 'SORTIE', 'sortie', '2025-06-24 23:45:41', 'bouton'),
(67, 'SORTIE', 'sortie', '2025-06-24 23:47:59', 'bouton'),
(68, 'SORTIE', 'sortie', '2025-06-24 23:49:05', 'bouton'),
(69, 'SORTIE', 'sortie', '2025-06-24 23:49:05', 'bouton'),
(70, 'SORTIE', 'sortie', '2025-06-24 23:49:31', 'bouton'),
(71, 'SORTIE', 'sortie', '2025-06-24 23:53:31', 'bouton'),
(72, 'SORTIE', 'sortie', '2025-06-24 23:58:45', 'bouton'),
(73, 'SORTIE', 'sortie', '2025-06-25 00:00:58', 'bouton'),
(74, 'SORTIE', 'sortie', '2025-06-25 00:02:56', 'bouton'),
(75, 'SORTIE', 'sortie', '2025-06-25 00:04:30', 'bouton'),
(76, 'SORTIE', 'sortie', '2025-06-25 00:11:20', 'bouton'),
(77, 'SORTIE', 'sortie', '2025-06-25 00:11:50', 'bouton'),
(78, 'SORTIE', 'sortie', '2025-06-25 00:20:51', 'bouton'),
(79, 'SORTIE', 'sortie', '2025-06-25 00:24:45', 'bouton'),
(80, 'SORTIE', 'sortie', '2025-06-25 00:31:49', 'bouton'),
(81, 'SORTIE', 'sortie', '2025-06-25 00:34:11', 'bouton'),
(82, 'SORTIE', 'sortie', '2025-06-25 00:34:56', 'bouton'),
(83, 'SORTIE', 'sortie', '2025-06-25 00:35:31', 'bouton'),
(84, 'SORTIE', 'sortie', '2025-06-25 00:37:56', 'bouton'),
(85, 'SORTIE', 'sortie', '2025-06-25 00:39:32', 'bouton'),
(86, 'SORTIE', 'sortie', '2025-06-25 00:39:57', 'bouton'),
(87, 'SORTIE', 'sortie', '2025-06-25 00:40:22', 'bouton'),
(88, 'SORTIE', 'sortie', '2025-06-25 00:40:41', 'bouton'),
(89, 'SORTIE', 'sortie', '2025-06-25 00:41:21', 'bouton'),
(90, 'SORTIE', 'sortie', '2025-06-25 00:42:25', 'bouton'),
(91, 'SORTIE', 'sortie', '2025-06-25 00:50:02', 'bouton'),
(92, 'SORTIE', 'sortie', '2025-06-25 00:52:02', 'bouton'),
(93, 'SORTIE', 'sortie', '2025-06-25 00:55:03', 'bouton'),
(94, 'SORTIE', 'sortie', '2025-06-25 00:57:47', 'bouton'),
(95, 'SORTIE', 'sortie', '2025-06-25 01:00:38', 'bouton'),
(96, 'SORTIE', 'sortie', '2025-06-25 01:06:29', 'bouton'),
(97, 'SORTIE', 'sortie', '2025-06-25 01:08:41', 'bouton'),
(98, 'SORTIE', 'sortie', '2025-06-25 01:19:18', 'bouton'),
(99, 'SORTIE', 'sortie', '2025-06-25 01:22:27', 'bouton'),
(100, 'SORTIE', 'sortie', '2025-06-25 01:22:48', 'bouton'),
(101, 'SORTIE', 'sortie', '2025-06-25 01:25:48', 'bouton'),
(102, 'SORTIE', 'sortie', '2025-06-25 01:35:01', 'bouton'),
(103, 'SORTIE', 'sortie', '2025-06-25 05:48:38', 'bouton'),
(104, 'SORTIE', 'sortie', '2025-06-25 06:04:15', 'bouton'),
(105, 'SORTIE', 'sortie', '2025-06-25 06:11:03', 'bouton'),
(106, 'SORTIE', 'sortie', '2025-06-25 06:15:59', 'bouton'),
(107, 'SORTIE', 'sortie', '2025-06-25 06:19:11', 'bouton'),
(108, 'SORTIE', 'sortie', '2025-06-25 06:22:24', 'bouton'),
(109, 'SORTIE', 'sortie', '2025-06-25 06:26:41', 'bouton'),
(110, 'SORTIE', 'sortie', '2025-06-25 06:30:13', 'bouton'),
(111, 'SORTIE', 'sortie', '2025-06-25 06:35:07', 'bouton'),
(112, 'SORTIE', 'sortie', '2025-06-25 06:45:35', 'bouton'),
(113, 'ADMIN', '', '2025-06-25 06:50:10', 'pin'),
(114, 'ADMIN', 'entree', '2025-06-25 06:50:19', 'pin'),
(115, 'ADMIN', 'entree', '2025-06-25 06:51:02', 'pin'),
(116, 'SORTIE', 'sortie', '2025-06-25 08:32:32', 'bouton');

-- --------------------------------------------------------

--
-- Structure de la table `logs_admin`
--

CREATE TABLE `logs_admin` (
  `id` int(11) NOT NULL,
  `action_type` varchar(100) NOT NULL,
  `details` text DEFAULT NULL,
  `horodatage` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `rfid_uid` varchar(50) DEFAULT NULL,
  `prenom` varchar(100) DEFAULT NULL,
  `nom` varchar(100) DEFAULT NULL,
  `is_admin` tinyint(1) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `utilisateurs`
--

INSERT INTO `utilisateurs` (`id`, `rfid_uid`, `prenom`, `nom`, `is_admin`, `is_active`, `date_creation`) VALUES
(1, 'SORTIE', 'Sortie', 'Manuelle', 0, 1, '2025-06-24 16:29:48'),
(2, 'ADMIN', 'Admin', 'PIN', 1, 1, '2025-06-24 17:27:40'),
(3, '*4DAD3385A1E44B5926F01FF3E19F749227FEF2FA', '', '', 0, 1, '2025-06-24 21:27:01'),
(4, '*01DD2025325B19ADE14D743712111882E4F48EE6', '', '', 0, 1, '2025-06-24 21:35:53'),
(5, '*264A14C59BE6D5BCA85CCD22F9A3F34C84DD0F16', 'Bilel', 'HENNI', 1, 1, '2025-06-24 23:20:19'),
(9, '*D5C9FA9E825F2970E965DB4D2BC5A2F46E1888B1', 'EF', 'Youss', 0, 1, '2025-06-25 06:50:23'),
(11, '*11847779AE75023A7D6ECE32533DB22F555ED90A', '', '', 0, 1, '2025-06-25 06:53:10');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `led_config`
--
ALTER TABLE `led_config`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `logs_acces`
--
ALTER TABLE `logs_acces`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rfid_uid` (`rfid_uid`);

--
-- Index pour la table `logs_admin`
--
ALTER TABLE `logs_admin`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rfid_uid` (`rfid_uid`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `led_config`
--
ALTER TABLE `led_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `logs_acces`
--
ALTER TABLE `logs_acces`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=117;

--
-- AUTO_INCREMENT pour la table `logs_admin`
--
ALTER TABLE `logs_admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `logs_acces`
--
ALTER TABLE `logs_acces`
  ADD CONSTRAINT `logs_acces_ibfk_1` FOREIGN KEY (`rfid_uid`) REFERENCES `utilisateurs` (`rfid_uid`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
