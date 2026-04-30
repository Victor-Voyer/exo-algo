-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : jeu. 30 avr. 2026 à 11:32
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
-- Base de données : `ecole_du_sport`
--

-- --------------------------------------------------------

--
-- Structure de la table `classes`
--

CREATE TABLE `classes` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `sport` varchar(50) NOT NULL,
  `type` enum('individual','group') NOT NULL DEFAULT 'group',
  `day` enum('monday','tuesday','wednesday','thursday','friday','saturday') NOT NULL,
  `start_time` time NOT NULL,
  `capacity` int(11) NOT NULL DEFAULT 15,
  `price` decimal(6,2) NOT NULL,
  `coach_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `classes`
--

INSERT INTO `classes` (`id`, `name`, `sport`, `type`, `day`, `start_time`, `capacity`, `price`, `coach_id`) VALUES
(1, 'Yoga Beginner', 'Yoga', 'group', 'monday', '09:00:00', 5, 15.00, 1),
(2, 'Yoga Advanced', 'Yoga', 'group', 'wednesday', '09:00:00', 10, 18.00, 1),
(3, 'Yoga Relaxation', 'Yoga', 'group', 'friday', '18:00:00', 15, 15.00, 1),
(4, 'English Boxing', 'Boxing', 'group', 'tuesday', '19:00:00', 10, 20.00, 2),
(5, 'Kickboxing', 'Boxing', 'group', 'thursday', '19:00:00', 10, 20.00, 2),
(6, 'Self Defense', 'Boxing', 'individual', 'saturday', '10:00:00', 2, 35.00, 2),
(7, 'Adult Swimming', 'Swimming', 'group', 'monday', '12:00:00', 20, 22.00, 3),
(8, 'Advanced Swimming', 'Swimming', 'group', 'wednesday', '12:00:00', 15, 22.00, 3),
(9, 'Morning CrossFit', 'CrossFit', 'group', 'tuesday', '07:00:00', 12, 25.00, 4),
(10, 'Evening CrossFit', 'CrossFit', 'group', 'thursday', '19:30:00', 12, 25.00, 4),
(11, 'Circuit Training', 'Fitness', 'group', 'friday', '12:00:00', 15, 18.00, 4),
(12, 'Personal Coaching', 'Fitness', 'individual', 'saturday', '09:00:00', 2, 50.00, 4),
(13, 'Latin Dance', 'Dance', 'group', 'wednesday', '19:00:00', 16, 16.00, 5),
(14, 'Contemporary Dance', 'Dance', 'group', 'friday', '19:00:00', 14, 16.00, 5);

-- --------------------------------------------------------

--
-- Structure de la table `coaches`
--

CREATE TABLE `coaches` (
  `id` int(11) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `specialty` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `hired_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `coaches`
--

INSERT INTO `coaches` (`id`, `last_name`, `specialty`, `email`, `hired_at`) VALUES
(1, 'Dupont Marie', 'Yoga / Pilates', 'marie.dupont@ecole-sport.fr', '2019-03-01'),
(2, 'Lemaire Julien', 'Boxing / Martial arts', 'julien.lemaire@ecole-sport.fr', '2020-09-15'),
(3, 'Benali Sonia', 'Swimming', 'sonia.benali@ecole-sport.fr', '2021-01-10'),
(4, 'Garcia Thomas', 'Fitness / CrossFit', 'thomas.garcia@ecole-sport.fr', '2018-06-01'),
(5, 'Petit Claire', 'Dance', 'claire.petit@ecole-sport.fr', '2022-02-14');

-- --------------------------------------------------------

--
-- Structure de la table `members`
--

CREATE TABLE `members` (
  `id` int(11) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `registered_at` date NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `members`
--

INSERT INTO `members` (`id`, `last_name`, `first_name`, `email`, `registered_at`, `is_active`) VALUES
(1, 'Martin', 'Lucas', 'lucas.martin@mail.fr', '2022-09-05', 1),
(2, 'Bernard', 'Emma', 'emma.bernard@mail.fr', '2023-01-12', 1),
(3, 'Moreau', 'Theo', 'theo.moreau@mail.fr', '2023-03-20', 1),
(4, 'Laurent', 'Chloe', 'chloe.laurent@mail.fr', '2021-11-08', 1),
(5, 'Simon', 'Nathan', 'nathan.simon@mail.fr', '2024-02-14', 1),
(6, 'Michel', 'Lea', 'lea.michel@mail.fr', '2022-06-30', 1),
(7, 'Lefebvre', 'Hugo', 'hugo.lefebvre@mail.fr', '2023-09-01', 1),
(8, 'Leroy', 'Ines', 'ines.leroy@mail.fr', '2024-01-22', 1),
(9, 'Roux', 'Maxime', 'maxime.roux@mail.fr', '2021-04-17', 1),
(10, 'David', 'Camille', 'camille.david@mail.fr', '2023-07-03', 1),
(11, 'Bertrand', 'Tom', 'tom.bertrand@mail.fr', '2024-03-10', 1),
(12, 'Morel', 'Jade', 'jade.morel@mail.fr', '2022-12-01', 1),
(13, 'Fournier', 'Ethan', 'ethan.fournier@mail.fr', '2023-05-19', 1),
(14, 'Girard', 'Manon', 'manon.girard@mail.fr', '2021-08-25', 1),
(15, 'Bonnet', 'Alexis', 'alexis.bonnet@mail.fr', '2024-04-05', 1),
(16, 'Dupuis', 'Zoe', 'zoe.dupuis@mail.fr', '2022-02-18', 0),
(17, 'Fontaine', 'Raphael', 'raphael.fontaine@mail.fr', '2023-10-30', 1),
(18, 'Chevalier', 'Alice', 'alice.chevalier@mail.fr', '2024-01-08', 1),
(19, 'Robin', 'Mathieu', 'mathieu.robin@mail.fr', '2022-07-14', 1),
(20, 'Clement', 'Sarah', 'sarah.clement@mail.fr', '2023-11-22', 1),
(21, 'Gauthier', 'Antoine', 'antoine.gauthier@mail.fr', '2021-03-09', 1),
(22, 'Perrin', 'Laura', 'laura.perrin@mail.fr', '2024-05-01', 1),
(23, 'Morin', 'Kevin', 'kevin.morin@mail.fr', '2022-08-11', 0),
(24, 'Rousseau', 'Julie', 'julie.rousseau@mail.fr', '2023-06-06', 1),
(25, 'Blanc', 'Nicolas', 'nicolas.blanc@mail.fr', '2021-12-20', 1);

-- --------------------------------------------------------

--
-- Structure de la table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `amount` decimal(6,2) NOT NULL,
  `paid_at` date NOT NULL,
  `method` enum('card','cash','transfer') NOT NULL DEFAULT 'card'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `payments`
--

INSERT INTO `payments` (`id`, `member_id`, `class_id`, `amount`, `paid_at`, `method`) VALUES
(1, 1, 1, 15.00, '2022-09-06', 'card'),
(2, 1, 9, 25.00, '2022-09-06', 'card'),
(3, 2, 1, 15.00, '2023-01-13', 'transfer'),
(4, 2, 13, 16.00, '2023-01-13', 'transfer'),
(5, 2, 7, 22.00, '2023-02-01', 'card'),
(6, 3, 4, 20.00, '2023-03-21', 'card'),
(7, 3, 10, 25.00, '2023-03-21', 'cash'),
(8, 4, 2, 18.00, '2021-11-09', 'transfer'),
(9, 4, 14, 16.00, '2021-11-09', 'transfer'),
(10, 4, 3, 15.00, '2022-01-10', 'card'),
(11, 6, 7, 22.00, '2022-07-01', 'card'),
(12, 6, 1, 15.00, '2022-07-01', 'cash'),
(13, 7, 4, 20.00, '2023-09-02', 'card'),
(14, 7, 5, 20.00, '2023-09-02', 'card'),
(15, 7, 6, 35.00, '2023-09-02', 'card'),
(16, 8, 13, 16.00, '2024-01-23', 'card'),
(17, 9, 9, 25.00, '2021-04-18', 'transfer'),
(18, 9, 10, 25.00, '2021-04-18', 'transfer'),
(19, 9, 11, 18.00, '2021-05-01', 'card'),
(20, 10, 2, 18.00, '2023-07-04', 'card'),
(21, 10, 13, 16.00, '2023-07-04', 'cash'),
(22, 11, 8, 22.00, '2024-03-11', 'card'),
(23, 12, 1, 15.00, '2022-12-02', 'transfer'),
(24, 12, 3, 15.00, '2022-12-02', 'transfer'),
(25, 13, 10, 25.00, '2023-05-20', 'card'),
(26, 13, 4, 20.00, '2023-05-20', 'cash'),
(27, 14, 14, 16.00, '2021-08-26', 'card'),
(28, 14, 13, 16.00, '2021-09-01', 'card'),
(29, 15, 12, 50.00, '2024-04-06', 'transfer'),
(30, 15, 11, 18.00, '2024-04-06', 'card'),
(31, 17, 7, 22.00, '2023-10-31', 'card'),
(32, 17, 5, 20.00, '2023-10-31', 'cash'),
(33, 18, 1, 15.00, '2024-01-09', 'card'),
(34, 18, 7, 22.00, '2024-01-09', 'card'),
(35, 19, 9, 25.00, '2022-07-15', 'transfer'),
(36, 20, 13, 16.00, '2023-11-23', 'card'),
(37, 20, 14, 16.00, '2023-11-23', 'card'),
(38, 21, 4, 20.00, '2021-03-10', 'cash'),
(39, 21, 6, 35.00, '2021-03-10', 'cash'),
(40, 21, 5, 20.00, '2021-06-01', 'card'),
(41, 24, 7, 22.00, '2023-06-07', 'card'),
(42, 24, 3, 15.00, '2023-06-07', 'transfer'),
(43, 25, 12, 50.00, '2021-12-21', 'transfer');

-- --------------------------------------------------------

--
-- Structure de la table `registrations`
--

CREATE TABLE `registrations` (
  `id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `registered_at` date NOT NULL,
  `status` enum('confirmed','waiting_list','cancelled') NOT NULL DEFAULT 'confirmed'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `registrations`
--

INSERT INTO `registrations` (`id`, `member_id`, `class_id`, `registered_at`, `status`) VALUES
(1, 1, 1, '2022-09-06', 'confirmed'),
(2, 1, 9, '2022-09-06', 'confirmed'),
(3, 2, 1, '2023-01-13', 'confirmed'),
(4, 2, 13, '2023-01-13', 'confirmed'),
(5, 2, 7, '2023-02-01', 'confirmed'),
(6, 3, 4, '2023-03-21', 'confirmed'),
(7, 3, 10, '2023-03-21', 'confirmed'),
(8, 4, 2, '2021-11-09', 'confirmed'),
(9, 4, 14, '2021-11-09', 'confirmed'),
(10, 4, 3, '2022-01-10', 'confirmed'),
(11, 5, 9, '2024-02-15', 'confirmed'),
(12, 6, 7, '2022-07-01', 'confirmed'),
(13, 6, 1, '2022-07-01', 'confirmed'),
(14, 7, 4, '2023-09-02', 'confirmed'),
(15, 7, 5, '2023-09-02', 'confirmed'),
(16, 7, 6, '2023-09-02', 'confirmed'),
(17, 8, 13, '2024-01-23', 'confirmed'),
(18, 9, 9, '2021-04-18', 'confirmed'),
(19, 9, 10, '2021-04-18', 'confirmed'),
(20, 9, 11, '2021-05-01', 'confirmed'),
(21, 10, 2, '2023-07-04', 'confirmed'),
(22, 10, 13, '2023-07-04', 'confirmed'),
(23, 11, 8, '2024-03-11', 'confirmed'),
(24, 12, 1, '2022-12-02', 'confirmed'),
(25, 12, 3, '2022-12-02', 'confirmed'),
(26, 13, 10, '2023-05-20', 'confirmed'),
(27, 13, 4, '2023-05-20', 'confirmed'),
(28, 14, 14, '2021-08-26', 'confirmed'),
(29, 14, 13, '2021-09-01', 'confirmed'),
(30, 15, 12, '2024-04-06', 'confirmed'),
(31, 15, 11, '2024-04-06', 'confirmed'),
(32, 17, 7, '2023-10-31', 'confirmed'),
(33, 17, 5, '2023-10-31', 'confirmed'),
(34, 18, 1, '2024-01-09', 'confirmed'),
(35, 18, 7, '2024-01-09', 'confirmed'),
(36, 19, 9, '2022-07-15', 'confirmed'),
(37, 20, 13, '2023-11-23', 'confirmed'),
(38, 20, 14, '2023-11-23', 'confirmed'),
(39, 21, 4, '2021-03-10', 'confirmed'),
(40, 21, 6, '2021-03-10', 'confirmed'),
(41, 21, 5, '2021-06-01', 'confirmed'),
(42, 22, 2, '2024-05-02', 'waiting_list'),
(43, 24, 7, '2023-06-07', 'confirmed'),
(44, 24, 3, '2023-06-07', 'confirmed'),
(45, 25, 12, '2021-12-21', 'confirmed');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `classes`
--
ALTER TABLE `classes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `coach_id` (`coach_id`);

--
-- Index pour la table `coaches`
--
ALTER TABLE `coaches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `member_id` (`member_id`),
  ADD KEY `class_id` (`class_id`);

--
-- Index pour la table `registrations`
--
ALTER TABLE `registrations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_registration` (`member_id`,`class_id`),
  ADD KEY `class_id` (`class_id`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `classes`
--
ALTER TABLE `classes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT pour la table `coaches`
--
ALTER TABLE `coaches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `members`
--
ALTER TABLE `members`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT pour la table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT pour la table `registrations`
--
ALTER TABLE `registrations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `classes`
--
ALTER TABLE `classes`
  ADD CONSTRAINT `classes_ibfk_1` FOREIGN KEY (`coach_id`) REFERENCES `coaches` (`id`);

--
-- Contraintes pour la table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`id`),
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`);

--
-- Contraintes pour la table `registrations`
--
ALTER TABLE `registrations`
  ADD CONSTRAINT `registrations_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`id`),
  ADD CONSTRAINT `registrations_ibfk_2` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
