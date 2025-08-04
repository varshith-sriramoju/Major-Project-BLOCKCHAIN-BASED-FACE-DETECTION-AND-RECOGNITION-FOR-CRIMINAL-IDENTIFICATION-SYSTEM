-- phpMyAdmin SQL Dump
-- version 4.9.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Nov 01, 2023 at 02:25 AM
-- Server version: 10.4.10-MariaDB
-- PHP Version: 7.3.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `criminal_tracker_face_detection`
--
CREATE DATABASE IF NOT EXISTS `criminal_tracker_face_detection` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `criminal_tracker_face_detection`;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=45 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add police station model', 7, 'add_policestationmodel'),
(26, 'Can change police station model', 7, 'change_policestationmodel'),
(27, 'Can delete police station model', 7, 'delete_policestationmodel'),
(28, 'Can view police station model', 7, 'view_policestationmodel'),
(29, 'Can add police officer model', 8, 'add_policeofficermodel'),
(30, 'Can change police officer model', 8, 'change_policeofficermodel'),
(31, 'Can delete police officer model', 8, 'delete_policeofficermodel'),
(32, 'Can view police officer model', 8, 'view_policeofficermodel'),
(33, 'Can add crime model', 9, 'add_crimemodel'),
(34, 'Can change crime model', 9, 'change_crimemodel'),
(35, 'Can delete crime model', 9, 'delete_crimemodel'),
(36, 'Can view crime model', 9, 'view_crimemodel'),
(37, 'Can add criminal model', 10, 'add_criminalmodel'),
(38, 'Can change criminal model', 10, 'change_criminalmodel'),
(39, 'Can delete criminal model', 10, 'delete_criminalmodel'),
(40, 'Can view criminal model', 10, 'view_criminalmodel'),
(41, 'Can add temp_img model', 11, 'add_temp_imgmodel'),
(42, 'Can change temp_img model', 11, 'change_temp_imgmodel'),
(43, 'Can delete temp_img model', 11, 'delete_temp_imgmodel'),
(44, 'Can view temp_img model', 11, 'view_temp_imgmodel');

-- --------------------------------------------------------

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `crime_details`
--

DROP TABLE IF EXISTS `crime_details`;
CREATE TABLE IF NOT EXISTS `crime_details` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `crime_aadhar` varchar(100) DEFAULT NULL,
  `crime_type` varchar(100) DEFAULT NULL,
  `crime_desc` varchar(100) DEFAULT NULL,
  `crime_added_date` date DEFAULT NULL,
  `aadhar_blk` varchar(100) DEFAULT NULL,
  `date_blk` varchar(100) DEFAULT NULL,
  `desc_blk` varchar(100) DEFAULT NULL,
  `type_blk` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=35 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `crime_details`
--

INSERT INTO `crime_details` (`id`, `crime_aadhar`, `crime_type`, `crime_desc`, `crime_added_date`, `aadhar_blk`, `date_blk`, `desc_blk`, `type_blk`) VALUES
(34, '987654321000', 'Fraud', 'Bank Credit Card Fraud', '2023-11-01', 'a07873eb4c72ba61382e4b38c393c2b678447149fdc0c273af0beb29a2477acb', 'f1db3eba0290ce853232e59596cb0af97d6fe9d4a6f378271a52799c75f129e5', 'adac87cfa1535c7c11a2d77cac34134984894d1e8f83592b2c58d664bd9ff6cb', '0876047e24e69229fea7db5d06c4c0e4ff2de03a04922c6f701d58d93d24ade9');

-- --------------------------------------------------------

--
-- Table structure for table `criminals_details`
--

DROP TABLE IF EXISTS `criminals_details`;
CREATE TABLE IF NOT EXISTS `criminals_details` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `criminal_aadhar` varchar(100) DEFAULT NULL,
  `criminal_name` varchar(100) DEFAULT NULL,
  `criminal_email` varchar(100) DEFAULT NULL,
  `criminal_contact` varchar(100) DEFAULT NULL,
  `criminal_city` varchar(100) DEFAULT NULL,
  `criminal_profile` varchar(100) DEFAULT NULL,
  `criminal_crime_date` date DEFAULT NULL,
  `aadhar_block` varchar(100) DEFAULT NULL,
  `city_block` varchar(100) DEFAULT NULL,
  `contact_block` varchar(100) DEFAULT NULL,
  `date_block` varchar(100) DEFAULT NULL,
  `email_block` varchar(100) DEFAULT NULL,
  `name_block` varchar(100) DEFAULT NULL,
  `profile_block` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=24 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `criminals_details`
--

INSERT INTO `criminals_details` (`id`, `criminal_aadhar`, `criminal_name`, `criminal_email`, `criminal_contact`, `criminal_city`, `criminal_profile`, `criminal_crime_date`, `aadhar_block`, `city_block`, `contact_block`, `date_block`, `email_block`, `name_block`, `profile_block`) VALUES
(23, '987654321000', 'John Marshal', 'john@gmail.com', '9876543210', 'Hyderabad', 'images/brad0_EzJrBMp.jpg', '2023-11-01', 'a07873eb4c72ba61382e4b38c393c2b678447149fdc0c273af0beb29a2477acb', '4f2ade61a57e3f84c4ed3b09c30fe3f0998c39a97bced05cc10285697d52016e', '6be834506550737a8b4d1826af5f774f0aff5558adcc64adc5b6872f04487ef3', 'fbf8ea165b7161c2db5097a2ff9da5f36af0dd042d2ae050d21992df8cc02de0', '80d6273a38bbe96a9efec8aa77020271e5fec5b909a95694ccc6ae7982a64636', '14f5e2ed4b47db5e372f35716f604b9d2a23c9f04afc2699f380922d8346aefa', '9bd09e887aed4b39ec0bd93f98798615384aa885bf64c984a66e3a4fb5cd9da6');

-- --------------------------------------------------------

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'permission'),
(3, 'auth', 'group'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(6, 'sessions', 'session'),
(7, 'adminapp', 'policestationmodel'),
(8, 'adminapp', 'policeofficermodel'),
(9, 'adminapp', 'crimemodel'),
(10, 'adminapp', 'criminalmodel'),
(11, 'userapp', 'temp_imgmodel');

-- --------------------------------------------------------

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=28 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2022-10-07 09:03:57.872963'),
(2, 'auth', '0001_initial', '2022-10-07 09:03:59.983838'),
(3, 'admin', '0001_initial', '2022-10-07 09:04:00.519812'),
(4, 'admin', '0002_logentry_remove_auto_add', '2022-10-07 09:04:00.558804'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2022-10-07 09:04:00.600804'),
(6, 'contenttypes', '0002_remove_content_type_name', '2022-10-07 09:04:00.932839'),
(7, 'auth', '0002_alter_permission_name_max_length', '2022-10-07 09:04:01.073781'),
(8, 'auth', '0003_alter_user_email_max_length', '2022-10-07 09:04:01.171768'),
(9, 'auth', '0004_alter_user_username_opts', '2022-10-07 09:04:01.199769'),
(10, 'auth', '0005_alter_user_last_login_null', '2022-10-07 09:04:01.306762'),
(11, 'auth', '0006_require_contenttypes_0002', '2022-10-07 09:04:01.313762'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2022-10-07 09:04:01.338757'),
(13, 'auth', '0008_alter_user_username_max_length', '2022-10-07 09:04:01.471748'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2022-10-07 09:04:01.572742'),
(15, 'auth', '0010_alter_group_name_max_length', '2022-10-07 09:04:01.694736'),
(16, 'auth', '0011_update_proxy_permissions', '2022-10-07 09:04:01.717734'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2022-10-07 09:04:01.813729'),
(18, 'sessions', '0001_initial', '2022-10-07 09:04:01.951719'),
(19, 'adminapp', '0001_initial', '2022-10-07 09:05:08.107817'),
(20, 'adminapp', '0002_policeofficermodel', '2022-10-07 09:05:50.934294'),
(21, 'adminapp', '0003_crimemodel', '2022-10-07 09:06:22.529430'),
(22, 'adminapp', '0004_criminalmodel', '2022-10-07 09:06:45.443076'),
(23, 'adminapp', '0005_criminalmodel_aadhar_block_criminalmodel_city_block_and_more', '2022-12-16 06:25:15.495023'),
(24, 'adminapp', '0006_alter_criminalmodel_criminal_crime_date', '2022-12-16 07:18:37.276231'),
(25, 'adminapp', '0007_crimemodel_aadhar_blk_crimemodel_date_blk_and_more', '2022-12-16 07:44:35.245573'),
(26, 'userapp', '0001_initial', '2022-12-20 06:40:50.832606'),
(27, 'userapp', '0002_rename_criminal_profile_temp_imgmodel_criminal_img', '2022-12-20 06:43:54.110622');

-- --------------------------------------------------------

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('vwk2q5ixygvodzy1dyrgwtymn3kosxvm', 'eyJvZmZpY2VyX2lkIjoxN30:1oiXLq:j4H0cMiKALl3Zwcfmmwh-nlijerU2nhXocRs8ryKaMc', '2022-10-26 08:44:30.978712'),
('z0e57twhxncq42n2r9x9iwge6kxyxmxk', 'eyJvZmZpY2VyX2lkIjoyMn0:1otln4:HT3aFMhVTjrawSO5KStqeiD__IqIgwY0ba8yA7mUtr8', '2022-11-26 08:23:02.410904'),
('gmxloo1mw4w7x327zcu8f2kqw6nk93fp', 'eyJvZmZpY2VyX2lkIjoxN30:1oy8ma:W8MbYTaDuNpIIpY6chS84ghAW-QPdNiXaq_ZEuF9xrM', '2022-12-08 09:44:36.298212'),
('z7mrwlsag2rz42njo6ymetevow1mfhs4', 'eyJvZmZpY2VyX2lkIjo4fQ:1p8GMx:GQU14eTdR4EMj67kzdbKkKw543OQRE6hrk5-L3J9-Lg', '2023-01-05 07:51:59.196837'),
('hzuw2hjui1k1mzq4fvxb925d2or6h912', 'eyJvZmZpY2VyX2lkIjoxN30:1qxtVW:nY3HC8X3GQj_7opdrSXzBSrZhriYNQMGdbu1pqJT58A', '2023-11-14 18:30:30.546136'),
('a9v0iikydf52fuhb7ddvcn9vxtxuds3u', 'eyJvZmZpY2VyX2lkIjozOX0:1qy0ts:a30vou8MBPywhaU6DPN6B84B7GBk0UFGEJR-RGwrXuc', '2023-11-15 02:24:08.462982');

-- --------------------------------------------------------

--
-- Table structure for table `police_officers_details`
--

DROP TABLE IF EXISTS `police_officers_details`;
CREATE TABLE IF NOT EXISTS `police_officers_details` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `officer_station` varchar(100) DEFAULT NULL,
  `officer_badgeno` varchar(100) DEFAULT NULL,
  `officer_name` varchar(100) DEFAULT NULL,
  `officer_email` varchar(100) DEFAULT NULL,
  `officer_number` varchar(100) DEFAULT NULL,
  `officer_password` varchar(100) DEFAULT NULL,
  `officer_profile` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=40 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `police_officers_details`
--

INSERT INTO `police_officers_details` (`id`, `officer_station`, `officer_badgeno`, `officer_name`, `officer_email`, `officer_number`, `officer_password`, `officer_profile`) VALUES
(6, 'ps thane', '984645', 'joel', 'roy@gmail.com', '8686862426', '1234\"123456789\"\"123456789\"\"123456789\"', 'images/face13.jpg'),
(12, 'Malakpet', '12121', 'Mark Selby', 'mark@gmail.com', '1234567890', 'mark', 'images/face7_muLXZEn.jpg'),
(15, 'ps abids', '4545454', 'jim', 'jim@gmail.com', '8686862424', '1234\"123456789\"\"123456789\"', 'images/face3_yBtg76k.jpg'),
(22, 'ps cyberarab', '45454545', 'shivaji', 'shivaji@gmail.com', '9898989898', '1234', 'images/face18_jYYqtfO.jpg'),
(16, 'ps jammu', '464644', 'tim', 'tim@gmail.com', '8686862424', '1234', 'images/face3_N1FhPpF.jpg'),
(8, 'ps cyberarab', '96420', 'hank shrader ', 'shrader@gmail.com', '8686862434', '1234', 'images/face24.jpg'),
(17, 'ps faridabad', '984645', 'dougles', 'dougles@gmail.com', '8686862424', '1234', 'images/face1_9JRTeh1.jpg'),
(38, 'ps abids', '4545454', 'Mohd hashwar', 'mohd.hashwar552@gmail.com', '8328035152', 'MgFrUDqQ', 'images/person_4.jpg'),
(39, 'Charminar', '12345', 'fazal', 'fazalsirmail@gmail.com', '9912221087', 'UeR8IhI6', 'images/face15_ODkHzLT.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `police_station_details`
--

DROP TABLE IF EXISTS `police_station_details`;
CREATE TABLE IF NOT EXISTS `police_station_details` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `station_state` varchar(100) DEFAULT NULL,
  `station_city` varchar(100) DEFAULT NULL,
  `station_name` varchar(100) DEFAULT NULL,
  `station_locality` varchar(100) DEFAULT NULL,
  `station_areacode` varchar(10) DEFAULT NULL,
  `station_contact` varchar(12) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1;

--
-- Dumping data for table `police_station_details`
--

INSERT INTO `police_station_details` (`id`, `station_state`, `station_city`, `station_name`, `station_locality`, `station_areacode`, `station_contact`) VALUES
(1, 'Andhra', 'Hyderabad', 'ps abids', 'jagdish', '500001', '0402753125'),
(2, 'Maharashtra', 'Mumbai', 'ps thane', 'railway', '400080', '0402753124'),
(3, 'Andhra Pradesh', ' Hyderabad ', 'ps cyberarab', 'jagdish market,abids,hyderabad', '500001', '8179239991'),
(4, 'Andhra', 'Hyderabad', 'Malakpet', 'Mlkpt', '12345', '9879879870'),
(5, 'Andhra Pradesh', ' Hyderabad ', 'ps ou', 'osmania univercity', '500061', '898988989898'),
(6, 'Andhra Pradesh', ' Vijayawada ', 'ps araku', 'araku', '500061', '040278562'),
(7, 'Jammu & Kashmir', ' Jammu ', 'ps jammu', 'jammu', '122313', '9642086754'),
(8, 'Jammu & Kashmir', ' Doda ', 'pd doda', 'doda', '51515', '6262161659'),
(9, 'Bihar', ' Arwal ', 'ps arwal', 'arwal', '555000', '3939393939'),
(10, 'Haryana', ' Faridabad ', 'ps faridabad', 'faridabad', '555666', '3547896542'),
(11, 'Delhi', ' Central Delhi ', 'ps central', 'central delhi', '454545', '7878787878'),
(12, 'Gujarat', ' Anjar ', 'ps anjar', 'anjar', '500031', '9999999999'),
(13, 'Andhra Pradesh', ' Hyderabad ', 'Charminar', 'charminar', '50001', '8555887986');

-- --------------------------------------------------------

--
-- Table structure for table `temp_images`
--

DROP TABLE IF EXISTS `temp_images`;
CREATE TABLE IF NOT EXISTS `temp_images` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `criminal_img` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=107 DEFAULT CHARSET=latin1;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
