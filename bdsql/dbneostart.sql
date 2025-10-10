-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1:3306
-- Généré le : ven. 10 oct. 2025 à 18:22
-- Version du serveur : 9.1.0
-- Version de PHP : 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `dbneostart`
--

-- --------------------------------------------------------

--
-- Structure de la table `eleves`
--

DROP TABLE IF EXISTS `eleves`;
CREATE TABLE IF NOT EXISTS `eleves` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `prenom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_famille` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `courriel` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `niveau_id` bigint UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `eleves_courriel_unique` (`courriel`),
  KEY `eleves_niveau_id_foreign` (`niveau_id`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `eleves`
--

INSERT INTO `eleves` (`id`, `prenom`, `nom_famille`, `courriel`, `telephone`, `niveau_id`, `created_at`, `updated_at`) VALUES
(1, 'juvjbjv', 'jvjvjvuv', 'po@gmail.com', NULL, 6, '2025-10-02 09:35:19', '2025-10-02 09:35:19'),
(2, 'Kelly', 'NELSON', 'kelly@gmail.com', NULL, 11, '2025-10-02 13:10:50', '2025-10-02 13:10:50'),
(3, 'kanclo', 'MESSANH', 'messanh@gmail.com', NULL, 8, '2025-10-02 13:17:19', '2025-10-02 13:17:19'),
(4, 'uchiha', 'MADARA', 'madara@gmail.com', NULL, 1, '2025-10-02 13:20:56', '2025-10-02 13:20:56'),
(5, 'senku', 'MAHWI', 'senku@gmail.com', NULL, 7, '2025-10-02 13:23:12', '2025-10-02 13:23:12'),
(6, 'matine', 'AKIMA', 'matine@gmail.com', NULL, 6, '2025-10-10 09:53:33', '2025-10-10 09:53:33'),
(7, 'ali', 'AMEN', 'amrn@gmail.com', NULL, 7, '2025-10-10 10:53:15', '2025-10-10 10:53:15'),
(8, 'sam', 'MIMOSA', 'sam@gmail.com', NULL, 5, '2025-10-10 17:31:29', '2025-10-10 17:31:29'),
(9, 'jule', 'ESSENOU', 'jule@gmail.com', NULL, 9, '2025-10-10 18:07:45', '2025-10-10 18:07:45');

-- --------------------------------------------------------

--
-- Structure de la table `enseignants`
--

DROP TABLE IF EXISTS `enseignants`;
CREATE TABLE IF NOT EXISTS `enseignants` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `prenom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nom_famille` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `courriel` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mode_paiement` enum('Mensuel','Horaire') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Mensuel',
  `salaire` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `enseignants_courriel_unique` (`courriel`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `enseignants`
--

INSERT INTO `enseignants` (`id`, `prenom`, `nom_famille`, `courriel`, `telephone`, `mode_paiement`, `salaire`, `created_at`, `updated_at`) VALUES
(1, 'jd', 'lip', 'lip@gmail.com', '5689655', 'Mensuel', 0.00, '2025-10-02 09:49:54', '2025-10-02 09:49:54'),
(2, 'Jade', 'AMEN', 'jade@gmail.com', '91011419', 'Mensuel', 0.00, '2025-10-02 13:12:18', '2025-10-02 13:12:18'),
(3, 'justine', 'AFAGNAN', 'just@gmail.com', '93027745', 'Mensuel', 0.00, '2025-10-02 13:18:45', '2025-10-02 13:18:45'),
(4, 'light', 'YAGAMI', 'light@gmail.com', '71213699', 'Mensuel', 0.00, '2025-10-02 13:21:59', '2025-10-02 13:21:59'),
(5, 'aledjo', 'BOUH', 'bouh@gmail.com', '92304516', 'Mensuel', 0.00, '2025-10-03 14:48:18', '2025-10-03 14:48:18'),
(6, 'senio', 'ADJI', 'adji@gmail.com', '70538211', 'Mensuel', 0.00, '2025-10-10 09:58:05', '2025-10-10 09:58:05'),
(7, 'sara', 'DODJI', 'sara@gmail.com', '93011119', 'Mensuel', 0.00, '2025-10-10 17:32:24', '2025-10-10 17:32:24'),
(8, 'ebenezer', 'AFANTSAO', 'ebenezer@gmail.com', '93882517', 'Mensuel', 0.00, '2025-10-10 18:09:04', '2025-10-10 18:09:04');

-- --------------------------------------------------------

--
-- Structure de la table `enseignant_eleve_temoin`
--

DROP TABLE IF EXISTS `enseignant_eleve_temoin`;
CREATE TABLE IF NOT EXISTS `enseignant_eleve_temoin` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `enseignant_id` bigint UNSIGNED NOT NULL,
  `eleve_id` bigint UNSIGNED NOT NULL,
  `temoin_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `enseignant_eleve_temoin_enseignant_id_foreign` (`enseignant_id`),
  KEY `enseignant_eleve_temoin_eleve_id_foreign` (`eleve_id`),
  KEY `enseignant_eleve_temoin_temoin_id_foreign` (`temoin_id`)
) ENGINE=MyISAM AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `enseignant_eleve_temoin`
--

INSERT INTO `enseignant_eleve_temoin` (`id`, `enseignant_id`, `eleve_id`, `temoin_id`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, '2025-10-02 10:44:46', '2025-10-02 10:44:46'),
(2, 1, 2, 3, '2025-10-02 13:26:49', '2025-10-02 13:26:49'),
(3, 1, 4, 3, '2025-10-02 13:26:49', '2025-10-02 13:26:49'),
(4, 2, 1, 3, '2025-10-02 13:26:57', '2025-10-02 13:26:57'),
(5, 2, 3, 3, '2025-10-02 13:26:57', '2025-10-02 13:26:57'),
(6, 2, 5, 3, '2025-10-02 13:26:57', '2025-10-02 13:26:57'),
(7, 3, 4, 2, '2025-10-02 13:27:10', '2025-10-02 13:27:10'),
(8, 3, 3, 2, '2025-10-02 13:27:10', '2025-10-02 13:27:10'),
(9, 3, 5, 2, '2025-10-02 13:27:10', '2025-10-02 13:27:10'),
(10, 4, 1, 1, '2025-10-02 13:27:23', '2025-10-02 13:27:23'),
(11, 4, 5, 1, '2025-10-02 13:27:23', '2025-10-02 13:27:23'),
(12, 1, 3, NULL, '2025-10-10 09:34:59', '2025-10-10 09:34:59'),
(13, 6, 6, 4, '2025-10-10 09:59:15', '2025-10-10 09:59:15'),
(14, 6, 7, 4, '2025-10-10 10:54:37', '2025-10-10 10:54:37'),
(15, 7, 8, 5, '2025-10-10 17:33:21', '2025-10-10 17:33:21'),
(16, 8, 9, 7, '2025-10-10 18:11:05', '2025-10-10 18:11:05');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `inscription`
--

DROP TABLE IF EXISTS `inscription`;
CREATE TABLE IF NOT EXISTS `inscription` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `prenom_nom` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nom_famille` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `courriel` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mot_de_passe` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `confirmation` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `inscription_courriel_unique` (`courriel`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `inscription`
--

INSERT INTO `inscription` (`id`, `prenom_nom`, `nom_famille`, `courriel`, `mot_de_passe`, `confirmation`, `created_at`, `updated_at`) VALUES
(1, 'lip', 'ka', 'ka@gmail.com', '$2y$10$tc0Uf3j62UoAUm6qTZG.BOI601.dtAYo3PM0lbhy/iQa6tLCrwYWm', 0, NULL, NULL),
(2, 'rachel', 'EREKE', 'rachel@gmail.com', '$2y$10$2t7a0jZ7uS69Y8KM.xpX.O9MKERVC7puV1F4jcmaWtQghMtDCNuwu', 0, NULL, NULL),
(3, 'rene', 'APEDOH', 'rene@gmail.col', '$2y$10$sqscSbIAQO38C8nqb1RA6uFaT/V2WVvEPEmOY9jiHlnEi.If2TW1K', 0, NULL, NULL),
(4, 'elie', 'AMEDI', 'elie@gmail.com', '$2y$10$Xr2Gr.HdVrAEdTlsDAAuVeFlOWpAFd8m22f3mP1KfWdpTxqVbFv1S', 0, NULL, NULL);

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2019_12_14_000001_create_personal_access_tokens_table', 1),
(5, '2025_10_01_000001_create_niveaux_table', 1),
(6, '2025_10_01_000002_create_eleves_table', 1),
(7, '2025_10_01_000003_create_enseignants_table', 1),
(8, '2025_10_01_000004_create_inscription_table', 1),
(9, '2025_10_01_000005_create_temoins_table', 1),
(10, '2025_10_01_000006_create_rapports_table', 1),
(11, '2025_10_01_000007_create_seances_table', 1),
(12, '2025_10_01_000008_create_parent_eleve_table', 1),
(13, '2025_10_01_000009_create_parent_enseignant_table', 1),
(14, '2025_10_01_000010_create_parent_temoin_table', 1),
(15, '2025_10_02_103410_create_enseignant_eleve_temoin_table', 2);

-- --------------------------------------------------------

--
-- Structure de la table `niveaux`
--

DROP TABLE IF EXISTS `niveaux`;
CREATE TABLE IF NOT EXISTS `niveaux` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `niveaux_nom_unique` (`nom`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `parent_eleve`
--

DROP TABLE IF EXISTS `parent_eleve`;
CREATE TABLE IF NOT EXISTS `parent_eleve` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_parent` bigint UNSIGNED NOT NULL,
  `id_eleve` bigint UNSIGNED NOT NULL,
  `mot_de_passe` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `parent_eleve_id_parent_foreign` (`id_parent`),
  KEY `parent_eleve_id_eleve_foreign` (`id_eleve`)
) ENGINE=MyISAM AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `parent_eleve`
--

INSERT INTO `parent_eleve` (`id`, `id_parent`, `id_eleve`, `mot_de_passe`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '$2y$10$D.1UuTOY5XE.tsOKd0GNl.9SJpdVNsZOkwsWy1Ijp1JZhhR0zSKfu', '2025-10-02 09:35:20', '2025-10-02 09:35:20'),
(2, 1, 2, '$2y$10$Ix5tt1sDm/4RBhORrVMSWO5KtmqlbZEZ1Vn/xubvr7EDwiQBs0MTa', '2025-10-02 13:10:51', '2025-10-02 13:10:51'),
(3, 1, 3, '$2y$10$FvFoMF1V7zpct/9kr31fJOrOZN/HjZkpULVDkXJu8v76D4W1Uk5zu', '2025-10-02 13:17:19', '2025-10-02 13:17:19'),
(4, 1, 4, '$2y$10$7o.o5bryQ9GXgQY9SMmw4eB.egdub42yOBFfs4YsWNo67jSeGiEIG', '2025-10-02 13:20:56', '2025-10-02 13:20:56'),
(5, 1, 5, '$2y$10$qvP/71MFYVNThNCzYiEObezjPueqNmrNFfxOnpy8gcINudw8tAS4u', '2025-10-02 13:23:12', '2025-10-02 13:23:12'),
(6, 2, 6, '$2y$10$pGIKmTc.wx9mjfXlBm7oQuIKoJJJvhbmKxiGSnDZvbO2Hsb2nKIi.', '2025-10-10 09:53:33', '2025-10-10 09:53:33'),
(7, 2, 7, '$2y$10$8.ugftRRbubYBHnSz9We6ugnsQF8oG60lsboGH3JtG1wM283xfeJy', '2025-10-10 10:53:16', '2025-10-10 10:53:16'),
(8, 4, 8, '$2y$10$rulpiifQXXPSdJVl7LqXp.yGVxymYXabArWPqtFL9zw/JHRcwJvcS', '2025-10-10 17:31:29', '2025-10-10 17:31:29'),
(9, 4, 9, '$2y$10$97xkBsMBtNcERp4h00LTqe4OZMUo55BpuZkRTjoqUBWtI74CYI3d.', '2025-10-10 18:07:45', '2025-10-10 18:07:45');

-- --------------------------------------------------------

--
-- Structure de la table `parent_enseignant`
--

DROP TABLE IF EXISTS `parent_enseignant`;
CREATE TABLE IF NOT EXISTS `parent_enseignant` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_parent` bigint UNSIGNED NOT NULL,
  `id_enseignant` bigint UNSIGNED NOT NULL,
  `mot_de_passe` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `parent_enseignant_id_parent_foreign` (`id_parent`),
  KEY `parent_enseignant_id_enseignant_foreign` (`id_enseignant`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `parent_enseignant`
--

INSERT INTO `parent_enseignant` (`id`, `id_parent`, `id_enseignant`, `mot_de_passe`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '$2y$10$BFym0LACNl7GVQNXc4jfAegdbgyT0u/fvqtzYfCwT4QhtSVNJz9VG', '2025-10-02 09:49:55', '2025-10-02 09:49:55'),
(2, 1, 2, '$2y$10$CqXZwJnabyF9785LuDJHTefQAEdcALeHry2mvzKXGbWGx.VpiEdXG', '2025-10-02 13:12:18', '2025-10-02 13:12:18'),
(3, 1, 3, '$2y$10$FlDHHNyoFN1Itm.7WYV5JOILyqg3YUsIOiOCyHsYmpPZN7IYOJ9qW', '2025-10-02 13:18:45', '2025-10-02 13:18:45'),
(4, 1, 4, '$2y$10$D.lry2EowfSgRU3oEbBW8.iXHUDC30RBW0oQHpJrF6Bwx33mT29Sq', '2025-10-02 13:21:59', '2025-10-02 13:21:59'),
(5, 1, 5, '$2y$10$rcCni/UC5ypPrvFzgK9qwOvtE12QQL.K.OY4JqA0WXdwy6vc.2LY.', '2025-10-03 14:48:19', '2025-10-03 14:48:19'),
(6, 2, 6, '$2y$10$FKe5oq6oGj..olcNOS.jz.UFIhzaP3vMzN.MJxiCiazImEbiXUxGi', '2025-10-10 09:58:05', '2025-10-10 09:58:05'),
(7, 4, 7, '$2y$10$ikfw3vvbqs9XPesdElhrIeTRNo62slfkeoEIA71mWDdG1kw9EoSSC', '2025-10-10 17:32:25', '2025-10-10 17:32:25'),
(8, 4, 8, '$2y$10$lf9ZBxZKOypMXj3lGZSNNenCPuqZFV4RN7JkmcjBYyvjlm4p/v63y', '2025-10-10 18:09:04', '2025-10-10 18:09:04');

-- --------------------------------------------------------

--
-- Structure de la table `parent_temoin`
--

DROP TABLE IF EXISTS `parent_temoin`;
CREATE TABLE IF NOT EXISTS `parent_temoin` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_parent` bigint UNSIGNED NOT NULL,
  `id_temoin` bigint UNSIGNED NOT NULL,
  `mot_de_passe` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `parent_temoin_id_parent_foreign` (`id_parent`),
  KEY `parent_temoin_id_temoin_foreign` (`id_temoin`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `parent_temoin`
--

INSERT INTO `parent_temoin` (`id`, `id_parent`, `id_temoin`, `mot_de_passe`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '$2y$10$IzAag.8IR.wdeXXiZPnwfObOyEtBjGHtZ8wRwfAFFipmSG649Im0.', '2025-10-02 09:49:08', '2025-10-02 09:49:08'),
(2, 1, 2, '$2y$10$y79hpfpTe43Ncc6vxS80gewadH.D3/sIl2mOssRdJzdNCtGx0a3RS', '2025-10-02 13:13:25', '2025-10-02 13:13:25'),
(3, 1, 3, '$2y$10$d0T6LGPJJR6aOJ/3Lh4CpeuyWLHiqFMg5fgsOSVI/P40eK8Tktfyq', '2025-10-02 13:19:33', '2025-10-02 13:19:33'),
(4, 2, 4, '$2y$10$2TB.vSdncd2lawAJOLd1weg8yTNIFlYn9jHPCudJXUGKRfnuaPX1m', '2025-10-10 09:58:56', '2025-10-10 09:58:56'),
(5, 4, 5, '$2y$10$wCNGtAvzcoIFACls6alUseo2WTnEJkP9BKJUw04DRjfVm4sN3alxW', '2025-10-10 17:33:03', '2025-10-10 17:33:03'),
(6, 4, 7, '$2y$10$hk7VRZVL7d2pQizZLXoP/eRw1dQEQKtcsH2dJC8T8XieoNcmM2CDy', '2025-10-10 18:10:36', '2025-10-10 18:10:36');

-- --------------------------------------------------------

--
-- Structure de la table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=MyISAM AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `personal_access_tokens`
--

INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `created_at`, `updated_at`) VALUES
(1, 'App\\Models\\Inscription', 1, 'auth_token', '4bf7fa767d96189d6b15d9eb8e247b5f592caf7e5365d3360b80b2188ac0fbdf', '[\"*\"]', '2025-10-02 09:35:19', '2025-10-02 09:34:21', '2025-10-02 09:35:19'),
(2, 'App\\Models\\Inscription', 1, 'auth_token', 'aef46b538993a5f2620c368b2c0981f058117c76e62b901fb7c76d4a4276575c', '[\"*\"]', '2025-10-02 09:50:06', '2025-10-02 09:46:02', '2025-10-02 09:50:06'),
(3, 'App\\Models\\Inscription', 1, 'auth_token', '9567d702bddf8ee082e7d3b14ea3ce08e00d37a7b1a3b4cd594c1743f2006430', '[\"*\"]', '2025-10-02 10:13:47', '2025-10-02 10:13:39', '2025-10-02 10:13:47'),
(4, 'App\\Models\\Inscription', 1, 'auth_token', '4d6f286512227c78e1063b0da6728e2fdc46377387a000e8d14c71c375693354', '[\"*\"]', '2025-10-02 10:20:03', '2025-10-02 10:19:58', '2025-10-02 10:20:03'),
(11, 'App\\Models\\ParentEnseignant', 1, 'auth_token', '5943b1ffdfb4e40079fa8b8175c84290ad9449ee04f020d81f22b0370a79fd3f', '[\"*\"]', '2025-10-02 11:09:49', '2025-10-02 11:07:33', '2025-10-02 11:09:49'),
(10, 'App\\Models\\Inscription', 1, 'auth_token', '4ea39c514cfbb1a3bb40ce212ed37e2a1b905690e382d08e00c21a289013d478', '[\"*\"]', '2025-10-02 10:54:59', '2025-10-02 10:54:59', '2025-10-02 10:54:59'),
(13, 'App\\Models\\ParentTemoin', 1, 'auth_token', 'dba1665ec9b0bf15a788bbc55a81f311c911931fbb36d3bff0e39e43129c48f9', '[\"*\"]', '2025-10-02 11:31:54', '2025-10-02 11:31:30', '2025-10-02 11:31:54'),
(14, 'App\\Models\\ParentEnseignant', 1, 'auth_token', 'be20ec9ab1fccba60e498f0998d96c2e4edc1e831f0fafb9d8f5297b4cd6aa5b', '[\"*\"]', '2025-10-02 11:57:04', '2025-10-02 11:56:46', '2025-10-02 11:57:04'),
(16, 'App\\Models\\Inscription', 1, 'auth_token', '9531fd5a6506d801ffe6ee06f478a7e6d2600cc84fa38e4c4dac873c73111890', '[\"*\"]', '2025-10-02 12:21:46', '2025-10-02 12:21:45', '2025-10-02 12:21:46'),
(17, 'App\\Models\\Inscription', 1, 'auth_token', 'b1d03abbfe9ddcb3e083885e969fb508bdea776c70d9f1c9d74f1b9e254ede2a', '[\"*\"]', '2025-10-02 12:26:41', '2025-10-02 12:26:39', '2025-10-02 12:26:41'),
(18, 'App\\Models\\Inscription', 1, 'auth_token', 'e93c1d9a5587b001b6e0cb9129740e8dd8a63c0de5d6bd02663c6b64785d748a', '[\"*\"]', '2025-10-02 12:35:31', '2025-10-02 12:35:29', '2025-10-02 12:35:31'),
(19, 'App\\Models\\Inscription', 1, 'auth_token', 'a98f4c27242f44df42ba4709979292687df0806caf7a3fceeb68f5875628fbf2', '[\"*\"]', '2025-10-02 13:03:03', '2025-10-02 13:01:22', '2025-10-02 13:03:03'),
(33, 'App\\Models\\Inscription', 1, 'auth_token', '048f33cbda4a5036fad2327f586aab65705729aa1cff5e1f8b014ae87ba6db0f', '[\"*\"]', '2025-10-02 15:29:37', '2025-10-02 15:29:09', '2025-10-02 15:29:37'),
(26, 'App\\Models\\ParentTemoin', 3, 'auth_token', 'b6cac4caa7a2043c4e9aa972da3e33b5324bf684fae0177e98a3700857b84693', '[\"*\"]', '2025-10-02 15:07:15', '2025-10-02 15:07:14', '2025-10-02 15:07:15'),
(32, 'App\\Models\\Inscription', 1, 'auth_token', 'd72db5fedbb5ca61a4eb41d0901476d6bf75858504c5dc3200a332e9a0cdfc34', '[\"*\"]', '2025-10-02 15:16:17', '2025-10-02 15:16:01', '2025-10-02 15:16:17'),
(34, 'App\\Models\\Inscription', 1, 'auth_token', 'fe212650f3ee29cddeb0417ffec09a272fda31ace357bfc25b02bb2b893cb74a', '[\"*\"]', '2025-10-02 15:48:23', '2025-10-02 15:48:07', '2025-10-02 15:48:23'),
(35, 'App\\Models\\Inscription', 1, 'auth_token', 'a4c6af3441b85e9aca7011eb57159b3cdf04fced3f580d43bd644ce30912708c', '[\"*\"]', '2025-10-02 15:54:57', '2025-10-02 15:54:50', '2025-10-02 15:54:57'),
(36, 'App\\Models\\Inscription', 1, 'auth_token', '1d8382ab206c6f888a112241834e07f58cd547495f89bb0fa62b8ed5afdd95f5', '[\"*\"]', '2025-10-03 14:48:18', '2025-10-03 14:47:18', '2025-10-03 14:48:18'),
(37, 'App\\Models\\ParentEnseignant', 1, 'auth_token', '5b5ea801ffb6414c6bbcf4d66ddc893d390ba947d42f7dbd923d78f3dae9c66f', '[\"*\"]', '2025-10-03 15:08:52', '2025-10-03 15:07:23', '2025-10-03 15:08:52'),
(38, 'App\\Models\\Inscription', 1, 'auth_token', '1cad76abd0c0e0ef745c876247ac9473c1ea37a42d7ab4e1e8c8fe8ffe6c8bef', '[\"*\"]', '2025-10-10 09:35:12', '2025-10-10 09:34:10', '2025-10-10 09:35:12'),
(51, 'App\\Models\\Inscription', 3, 'auth_token', 'ff73b2517c43c36fabdb1a96a21f37f4f487f5db0da29ea255d6154d62d89512', '[\"*\"]', '2025-10-10 10:43:38', '2025-10-10 10:43:37', '2025-10-10 10:43:38'),
(44, 'App\\Models\\Inscription', 2, 'auth_token', '1aac5113dcab5b2939061c7c5157b2bb6155eba215ef4fa69a194d13b0835f54', '[\"*\"]', '2025-10-10 10:07:48', '2025-10-10 10:06:34', '2025-10-10 10:07:48'),
(48, 'App\\Models\\ParentTemoin', 4, 'auth_token', 'dbd2c63f19b57d9b844cdef7a33335dcd69a0ce7bea5df32f536a4ff5c0b25b7', '[\"*\"]', '2025-10-10 10:19:00', '2025-10-10 10:18:59', '2025-10-10 10:19:00'),
(59, 'App\\Models\\ParentTemoin', 4, 'auth_token', '0d59446eeea56f6db8340859479af968cfbbb40932c8113bcdee02bfa307d7aa', '[\"*\"]', '2025-10-10 11:11:16', '2025-10-10 11:11:15', '2025-10-10 11:11:16'),
(55, 'App\\Models\\ParentTemoin', 4, 'auth_token', '4693eba04915fae846361f220b652884b75254f4951e2c0d2815f9134c2b3876', '[\"*\"]', '2025-10-10 11:03:33', '2025-10-10 11:03:32', '2025-10-10 11:03:33'),
(61, 'App\\Models\\ParentTemoin', 4, 'auth_token', '26d8b47d32cd908c2b17463d306c552c51672aa06a469f6c577b67848d9810d3', '[\"*\"]', '2025-10-10 17:20:07', '2025-10-10 17:20:06', '2025-10-10 17:20:07'),
(63, 'App\\Models\\Inscription', 4, 'auth_token', '0bb7ac4e5b12cf040dd1e0084496cee1eb2ac25ab3de4c388a11471520e83ec7', '[\"*\"]', '2025-10-10 17:33:22', '2025-10-10 17:30:58', '2025-10-10 17:33:22'),
(70, 'App\\Models\\Inscription', 4, 'auth_token', 'bc8059503f305a1237fe57ad28a93ecdf4a285f6c907102f499cb1708231bf94', '[\"*\"]', '2025-10-10 17:42:32', '2025-10-10 17:42:12', '2025-10-10 17:42:32'),
(77, 'App\\Models\\ParentTemoin', 6, 'auth_token', 'c514812a1b9e9e47b47277ab7cfd60d64a250fcaf153d62ffbed32bb66603c1a', '[\"*\"]', '2025-10-10 18:17:12', '2025-10-10 18:17:11', '2025-10-10 18:17:12');

-- --------------------------------------------------------

--
-- Structure de la table `rapports`
--

DROP TABLE IF EXISTS `rapports`;
CREATE TABLE IF NOT EXISTS `rapports` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_enseignant` bigint UNSIGNED NOT NULL,
  `id_parent` bigint UNSIGNED NOT NULL,
  `date` date NOT NULL,
  `heure_debut` time DEFAULT NULL,
  `heure_fin` time DEFAULT NULL,
  `contenu` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `rapports_id_enseignant_foreign` (`id_enseignant`),
  KEY `rapports_id_parent_foreign` (`id_parent`)
) ENGINE=MyISAM AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `rapports`
--

INSERT INTO `rapports` (`id`, `id_enseignant`, `id_parent`, `date`, `heure_debut`, `heure_fin`, `contenu`, `created_at`, `updated_at`) VALUES
(1, 1, 1, '2025-10-02', '18:46:00', '18:46:00', 'Bonjour rapport', '2025-10-02 11:30:19', '2025-10-02 11:30:19'),
(2, 1, 1, '2025-10-02', '08:00:00', '08:00:00', 'Cours sur les dialyse chap 1', '2025-10-02 15:12:09', '2025-10-02 15:12:09'),
(3, 1, 1, '2025-10-02', '15:00:00', '15:00:00', 'Détermination des statistiques de tendances', '2025-10-02 15:12:54', '2025-10-02 15:12:54'),
(4, 7, 4, '2025-10-10', '18:00:00', '18:00:00', 'Bon appétit', '2025-10-10 17:40:18', '2025-10-10 17:40:18'),
(5, 7, 4, '2025-10-10', '13:30:00', '13:30:00', 'Merci', '2025-10-10 17:40:27', '2025-10-10 17:40:27'),
(6, 8, 4, '2025-10-10', '09:00:00', '09:00:00', 'Rapport du jour', '2025-10-10 18:16:05', '2025-10-10 18:16:05');

-- --------------------------------------------------------

--
-- Structure de la table `seances`
--

DROP TABLE IF EXISTS `seances`;
CREATE TABLE IF NOT EXISTS `seances` (
  `id_seance` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_enseignant` bigint UNSIGNED DEFAULT NULL,
  `id_eleve` bigint UNSIGNED NOT NULL,
  `id_temoin` bigint UNSIGNED DEFAULT NULL,
  `id_parent` bigint UNSIGNED NOT NULL,
  `rapport_id` bigint UNSIGNED DEFAULT NULL,
  `jour` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `heure` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `matiere` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `statut` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en_attente_validation',
  `validee_par_parent` tinyint(1) NOT NULL DEFAULT '0',
  `validee_par_temoin` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id_seance`),
  KEY `seances_id_enseignant_foreign` (`id_enseignant`),
  KEY `seances_id_eleve_foreign` (`id_eleve`),
  KEY `seances_id_temoin_foreign` (`id_temoin`),
  KEY `seances_id_parent_foreign` (`id_parent`),
  KEY `seances_rapport_id_foreign` (`rapport_id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `seances`
--

INSERT INTO `seances` (`id_seance`, `id_enseignant`, `id_eleve`, `id_temoin`, `id_parent`, `rapport_id`, `jour`, `heure`, `matiere`, `statut`, `validee_par_parent`, `validee_par_temoin`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 1, 1, 'Dimanche', '18:00', 'géologie', 'refusee', 0, 0, '2025-10-02 10:47:02', '2025-10-03 15:08:27'),
(4, 1, 4, 1, 1, 2, 'Jeudi', '08:00', 'physiologie', 'validee_par_parent', 1, 0, '2025-10-02 15:08:32', '2025-10-02 15:12:09'),
(2, NULL, 2, 2, 1, NULL, 'sunday', '10:00', 'Thermodynamique', 'validee_par_parent', 1, 0, '2025-10-02 13:16:12', '2025-10-02 15:06:09'),
(3, 1, 2, 3, 1, 3, 'Mardi', '15:00', 'Statistiques', 'validee_par_parent', 1, 0, '2025-10-02 15:04:00', '2025-10-02 15:12:54'),
(5, 6, 6, 4, 2, NULL, 'Mardi', '07:00', 'Physiologie', 'validee_par_parent', 1, 0, '2025-10-10 10:02:33', '2025-10-10 11:10:25'),
(6, 6, 6, 4, 2, NULL, 'Dimanche', '09:00', 'physique', 'validee_par_parent', 1, 0, '2025-10-10 10:17:17', '2025-10-10 11:10:30'),
(7, 6, 7, 4, 2, NULL, 'Jeudi', '11:30', 'math', 'validee_par_parent', 1, 0, '2025-10-10 10:56:32', '2025-10-10 11:02:37'),
(8, 7, 8, 5, 4, 4, 'Jeudi', '18:00', 'chimie organique', 'validee_par_temoin', 1, 1, '2025-10-10 17:35:55', '2025-10-10 17:41:19'),
(9, 7, 8, 5, 4, 5, 'Samedi', '13:30', 'thermodynamique', 'validee_par_temoin', 1, 1, '2025-10-10 17:37:03', '2025-10-10 17:41:35'),
(10, 8, 9, 7, 4, 6, 'Mercredi', '09:00', 'svt', 'validee_par_parent', 1, 0, '2025-10-10 18:13:20', '2025-10-10 18:16:05');

-- --------------------------------------------------------

--
-- Structure de la table `temoins`
--

DROP TABLE IF EXISTS `temoins`;
CREATE TABLE IF NOT EXISTS `temoins` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `prenom` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `courriel` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telephone` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `temoins_courriel_unique` (`courriel`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `temoins`
--

INSERT INTO `temoins` (`id`, `nom`, `prenom`, `courriel`, `telephone`, `created_at`, `updated_at`) VALUES
(1, 'tap', 'out', 'tapout@gmail.com', NULL, '2025-10-02 09:49:08', '2025-10-02 09:49:08'),
(2, 'DODJI', 'chalom', 'chalom@gmail.com', NULL, '2025-10-02 13:13:25', '2025-10-02 13:13:25'),
(3, 'GRESON', 'molly', 'molly@gmail.com', NULL, '2025-10-02 13:19:33', '2025-10-02 13:19:33'),
(4, 'AYI', 'Emmanuel', 'emma@gmail.com', NULL, '2025-10-10 09:58:56', '2025-10-10 09:58:56'),
(5, 'SIRINA', 'mamou', 'mamou@gmail.com', NULL, '2025-10-10 17:33:02', '2025-10-10 17:33:02'),
(6, 'OGOUBI', 'Philippe', 'lip@gmail.com', NULL, '2025-10-10 18:09:47', '2025-10-10 18:09:47'),
(7, 'OGOUBI', 'Philippe', 'phillipe@gmail.com', NULL, '2025-10-10 18:10:36', '2025-10-10 18:10:36');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=MyISAM AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'juvjbjv jvjvjvuv', 'po@gmail.com', NULL, '$2y$10$RI5TK2PEjb5mRewl66RFb.EjwYI/xmWqeWnpp2NFssg/vFVPvPxr.', NULL, NULL, NULL),
(2, 'out tap', 'tapout@gmail.com', NULL, '$2y$10$sRdwOzTPFU2q99FVFtugR.7gFtRKD.VByRPgMVzdkQBxDvpycNVI2', NULL, NULL, NULL),
(3, 'jd lip', 'lip@gmail.com', NULL, '$2y$10$yeOyPpxcNwsWk2k3u1cRJeyzqb5zLSvHLXcGshmrD1iUG1eK5ubVK', NULL, NULL, NULL),
(4, 'Kelly NELSON', 'kelly@gmail.com', NULL, '$2y$10$xHS/FNrMbVHER36Ll.2VnO4YS8CdRRvBXipPgxpXAUdaX0B1J0hBe', NULL, NULL, NULL),
(5, 'Jade AMEN', 'jade@gmail.com', NULL, '$2y$10$BpY758YHZRz0QVNhpkYETOSaDMdcQWHW.dG/wza3SnVxNx01OkxE6', NULL, NULL, NULL),
(6, 'chalom DODJI', 'chalom@gmail.com', NULL, '$2y$10$2GBb7boY8nbWP4vwy/47UelqMrd8CCgkIaKUtgFIzUcettEKMYV6S', NULL, NULL, NULL),
(7, 'kanclo MESSANH', 'messanh@gmail.com', NULL, '$2y$10$VbZi0od/q02squPazT008uzPLcy28auuGi5UAm9BOjcmkwul5805C', NULL, NULL, NULL),
(8, 'justine AFAGNAN', 'just@gmail.com', NULL, '$2y$10$aotJO3rwDQYRTHudslYI8umC7UfY5n8CIBoAJ2bnHZYWzIe1k68Su', NULL, NULL, NULL),
(9, 'molly GRESON', 'molly@gmail.com', NULL, '$2y$10$j.A4D3rBJ2GVwyemr4OOtu3gL5BLTACfJrDRFqrm.x8N6MxZM.O3a', NULL, NULL, NULL),
(10, 'uchiha MADARA', 'madara@gmail.com', NULL, '$2y$10$Dk6FMjGUwxnu/ojYQTQROui7lpKauYbKwyoX3EoXd5KZlF0Ad2DH6', NULL, NULL, NULL),
(11, 'light YAGAMI', 'light@gmail.com', NULL, '$2y$10$774PfrYenNZ1y71Csaw1ju8CArcHXyjkwkzDX7AYFn5yUxuLZ3QO6', NULL, NULL, NULL),
(12, 'senku MAHWI', 'senku@gmail.com', NULL, '$2y$10$MnaJYzmYFfX3IfPJiFPuMevat6CLs4ZW.e2uozYCUImhDYT91QKvK', NULL, NULL, NULL),
(13, 'aledjo BOUH', 'bouh@gmail.com', NULL, '$2y$10$IahDI3rQd9SrsKqu1SniYeJ0b1M4O.g3ggWnm971omfWYsawBl6G2', NULL, NULL, NULL),
(14, 'matine AKIMA', 'matine@gmail.com', NULL, '$2y$10$SdO0WZ3suc/OBD1TNgLX5..zODP2z/i56s2uecvxee9J./vZdMS2.', NULL, NULL, NULL),
(15, 'senio ADJI', 'adji@gmail.com', NULL, '$2y$10$hRzvnBtanvN6Bg2sUhD/3OrnA.l29pCBL7NlllRBHIGKa3eYpp29q', NULL, NULL, NULL),
(16, 'Emmanuel AYI', 'emma@gmail.com', NULL, '$2y$10$iEZulpe4/kIwMSymwR6UnepXlcZftp84brj5IpwPcfZVEzzUdSqp2', NULL, NULL, NULL),
(17, 'ali AMEN', 'amrn@gmail.com', NULL, '$2y$10$n8aB99u8IXuBQ8sGLiQBOu3N4ANcoY.fKCx4x1JP2M1M4U23QK58S', NULL, NULL, NULL),
(18, 'sam MIMOSA', 'sam@gmail.com', NULL, '$2y$10$tPfFA8NwX9CTBdCOuM9T5e5/0E3tnhh3fkvWTcQO/D0tE9W2gExHG', NULL, NULL, NULL),
(19, 'sara DODJI', 'sara@gmail.com', NULL, '$2y$10$znTh9LS9xTHoSk9Zb1NTr.eErTHIkkumrQo80Z3P/2T5UcuDJC462', NULL, NULL, NULL),
(20, 'mamou SIRINA', 'mamou@gmail.com', NULL, '$2y$10$g1VEx5eTj.fzlsQBd2L0JelXG0zyhCWN4k5m979/E3sF7skVbxq9a', NULL, NULL, NULL),
(21, 'jule ESSENOU', 'jule@gmail.com', NULL, '$2y$10$D31jgAlzcsyv0XIHTisf/Oyed4IJifqnJK92U7l730N.Op9BZtmDC', NULL, NULL, NULL),
(22, 'ebenezer AFANTSAO', 'ebenezer@gmail.com', NULL, '$2y$10$xIQ1pfUCwnlsX1BYW5oKqeu1sdvO5Rckh9sNyCd5UZwpI/wtTQWU.', NULL, NULL, NULL),
(23, 'Philippe OGOUBI', 'phillipe@gmail.com', NULL, '$2y$10$L2fp/g0KjEZnH6Vos1G0o.evoPylBBZUc6JpajmIJpbbmMfs/gDLy', NULL, NULL, NULL);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
