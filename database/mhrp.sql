-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 28, 2026 at 04:19 AM
-- Server version: 10.11.13-MariaDB-0ubuntu0.24.04.1
-- PHP Version: 8.3.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `s68_mhrp`
--

-- --------------------------------------------------------

--
-- Table structure for table `bee_houses`
--

CREATE TABLE `bee_houses` (
  `ID` int(11) NOT NULL AUTO_INCREMENT,
  `OwnerID` int(11) NOT NULL,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `Durability` int(11) DEFAULT 100,
  `Queens` int(11) DEFAULT 0,
  `Workers` int(11) DEFAULT 0,
  `HoneyStored` int(11) DEFAULT 0,
  `WaxStored` int(11) DEFAULT 0,
  `Infected` tinyint(4) DEFAULT 0,
  `City` varchar(4) DEFAULT 'LS',
  `LastProduction` int(11) DEFAULT 0,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `actors`
--

CREATE TABLE `actors` (
  `ID` int(11) NOT NULL,
  `Skin` int(11) DEFAULT 1,
  `Anim` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `PosA` float DEFAULT 0,
  `Name` varchar(24) DEFAULT NULL,
  `World` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `actors`
--

INSERT INTO `actors` (`ID`, `Skin`, `Anim`, `PosX`, `PosY`, `PosZ`, `PosA`, `Name`, `World`, `Interior`) VALUES
(2, 30, 0, 2720.03, -2451.63, 17.1401, 256.19, NULL, 0, 0),
(3, 251, 0, 2720.01, -2453.5, 17.1401, 270.015, NULL, 0, 0),
(4, 253, 0, 2720.13, -2443.55, 17.1401, 268.499, NULL, 0, 0),
(5, 68, 0, 2720.1, -2445.32, 17.1401, 272.669, NULL, 0, 0),
(6, 255, 0, 2722.88, -2438.12, 17.1501, 181.407, NULL, 0, 0),
(7, 113, 0, 2724.82, -2438.14, 17.1501, 175.472, NULL, 0, 0),
(8, 223, 0, 2726.87, -2453.46, 13.6724, 91.282, NULL, 0, 0),
(9, 222, 0, 2726.89, -2451.7, 13.6734, 87.9964, NULL, 0, 0),
(10, 111, 0, 2726.99, -2443.79, 13.6734, 86.9855, NULL, 0, 0),
(12, 144, 0, 2726.96, -2445.5, 13.6734, 90.0182, NULL, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `adminlogs`
--

CREATE TABLE `adminlogs` (
  `Name` varchar(64) DEFAULT 'N/A',
  `UCP` varchar(64) DEFAULT 'N/A',
  `Rank` varchar(64) DEFAULT 'N/A',
  `Activity` varchar(320) DEFAULT 'N/A',
  `Time` varchar(320) DEFAULT 'N/A'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `adminlogs`
--

INSERT INTO `adminlogs` (`Name`, `UCP`, `Rank`, `Activity`, `Time`) VALUES
('Idk_See', 'IKKA', '{FF0000}Founder', 'used cmd /setmoney on Phynix_Henrik with the amount of $10,000,000.', '2026-01-27 17:53:04'),
('Agent_Ken', 'Agent', '{FFB5C5}Developer', 'Used cmd /givemoney on Agent_Ken with the amount of $100,000.', '2026-01-27 18:00:38'),
('Idk_See', 'IKKA', '{FF0000}Founder', 'Used cmd /setfaction on Idk_See to set Faction Police - KOMJEN.', '2026-01-27 19:52:51');

-- --------------------------------------------------------

--
-- Table structure for table `arrestrecord`
--

CREATE TABLE `arrestrecord` (
  `ID` int(11) DEFAULT -1,
  `Date` varchar(64) DEFAULT NULL,
  `Reason` varchar(64) DEFAULT NULL,
  `Issuer` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `atms`
--

CREATE TABLE `atms` (
  `id` int(11) NOT NULL,
  `posx` float DEFAULT NULL,
  `posy` float DEFAULT NULL,
  `posz` float DEFAULT NULL,
  `posrx` float DEFAULT NULL,
  `posry` float DEFAULT NULL,
  `posrz` float DEFAULT NULL,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `atms`
--

INSERT INTO `atms` (`id`, `posx`, `posy`, `posz`, `posrx`, `posry`, `posrz`, `interior`, `world`) VALUES
(0, 1106.03, -1222.54, 16.3967, -1.9, -90.6, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `barn`
--

CREATE TABLE `barn` (
  `id` int(11) NOT NULL DEFAULT 0,
  `stock` int(11) NOT NULL DEFAULT 100
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `barn`
--

INSERT INTO `barn` (`id`, `stock`) VALUES
(0, 1046);

-- --------------------------------------------------------

--
-- Table structure for table `bike_rentals`
--

CREATE TABLE `bike_rentals` (
  `RentID` int(11) NOT NULL DEFAULT -1,
  `RentalX` float DEFAULT 0,
  `RentalY` float DEFAULT 0,
  `RentalZ` float DEFAULT 0,
  `RentSpawnX` float DEFAULT 0,
  `RentSpawnY` float DEFAULT 0,
  `RentSpawnZ` float DEFAULT 0,
  `RentSpawnA` float DEFAULT 0,
  `RentType` int(11) DEFAULT 1,
  `RentTime` int(11) DEFAULT 0,
  `RentInterior` int(11) DEFAULT -1,
  `RentVW` int(11) DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `blacklist_players`
--

CREATE TABLE `blacklist_players` (
  `PID` int(11) DEFAULT -1,
  `PoliceIssuer` varchar(64) DEFAULT '',
  `PoliceIssuerRank` varchar(64) DEFAULT '',
  `PoliceReason` varchar(320) DEFAULT '',
  `PoliceDuration` int(11) DEFAULT 0,
  `PemerintahIssuer` varchar(64) DEFAULT '',
  `PemerintahIssuerRank` varchar(64) DEFAULT '',
  `PemerintahReason` varchar(320) DEFAULT '',
  `PemerintahDuration` int(11) DEFAULT 0,
  `EMSIssuer` varchar(64) DEFAULT '',
  `EMSIssuerRank` varchar(64) DEFAULT '',
  `EMSReason` varchar(320) DEFAULT '',
  `EMSDuration` int(11) DEFAULT 0,
  `BengkelIssuer` varchar(64) DEFAULT '',
  `BengkelIssuerRank` varchar(64) DEFAULT '',
  `BengkelReason` varchar(320) DEFAULT '',
  `BengkelDuration` int(11) DEFAULT 0,
  `PedagangIssuer` varchar(64) DEFAULT '',
  `PedagangIssuerRank` varchar(64) DEFAULT '',
  `PedagangReason` varchar(320) DEFAULT '',
  `PedagangDuration` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `blacklist_players`
--

INSERT INTO `blacklist_players` (`PID`, `PoliceIssuer`, `PoliceIssuerRank`, `PoliceReason`, `PoliceDuration`, `PemerintahIssuer`, `PemerintahIssuerRank`, `PemerintahReason`, `PemerintahDuration`, `EMSIssuer`, `EMSIssuerRank`, `EMSReason`, `EMSDuration`, `BengkelIssuer`, `BengkelIssuerRank`, `BengkelReason`, `BengkelDuration`, `PedagangIssuer`, `PedagangIssuerRank`, `PedagangReason`, `PedagangDuration`) VALUES
(1, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0),
(2, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0),
(1, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0),
(2, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0),
(3, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0, '', '', '', 0);

-- --------------------------------------------------------

--
-- Table structure for table `bulletin`
--

CREATE TABLE `bulletin` (
  `ID` int(11) DEFAULT NULL,
  `Date` varchar(64) DEFAULT 'N/A',
  `Text` varchar(128) DEFAULT 'N/A',
  `Issuer` varchar(24) DEFAULT 'N/A',
  `Suspect` varchar(24) DEFAULT 'N/A'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `business`
--

CREATE TABLE `business` (
  `ID` int(11) NOT NULL,
  `Owner` varchar(64) DEFAULT NULL,
  `Name` varchar(128) DEFAULT NULL,
  `Money` int(11) DEFAULT NULL,
  `Type` int(11) DEFAULT NULL,
  `Stock` int(11) DEFAULT NULL,
  `Price0` int(11) DEFAULT NULL,
  `Price1` int(11) DEFAULT NULL,
  `Price2` int(11) DEFAULT NULL,
  `Price3` int(11) DEFAULT NULL,
  `Price4` int(11) DEFAULT NULL,
  `Price5` int(11) DEFAULT NULL,
  `Price6` int(11) DEFAULT NULL,
  `Price7` int(11) DEFAULT NULL,
  `Price8` int(11) DEFAULT NULL,
  `Price9` int(11) DEFAULT NULL,
  `Price10` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `pointX` float DEFAULT NULL,
  `pointY` float DEFAULT NULL,
  `pointZ` float DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `buttons`
--

CREATE TABLE `buttons` (
  `ID` int(11) NOT NULL,
  `Faction` int(11) DEFAULT 0,
  `Faction2` int(11) DEFAULT 0,
  `Family` int(11) DEFAULT -1,
  `Owner` int(11) DEFAULT -1,
  `DoorModel` int(11) DEFAULT 0,
  `World` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  `Speed` float DEFAULT 0,
  `ButtonX` float DEFAULT 0,
  `ButtonY` float DEFAULT 0,
  `ButtonZ` float DEFAULT 0,
  `ButtonRX` float DEFAULT 0,
  `ButtonRY` float DEFAULT 0,
  `ButtonRZ` float DEFAULT 0,
  `DoorCX` float DEFAULT 0,
  `DoorCY` float DEFAULT 0,
  `DoorCZ` float DEFAULT 0,
  `DoorCRX` float DEFAULT 0,
  `DoorCRY` float DEFAULT 0,
  `DoorCRZ` float DEFAULT 0,
  `DoorOX` float DEFAULT 0,
  `DoorOY` float DEFAULT 0,
  `DoorOZ` float DEFAULT 0,
  `DoorORX` float DEFAULT 0,
  `DoorORY` float DEFAULT 0,
  `DoorORZ` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `buttons`
--

INSERT INTO `buttons` (`ID`, `Faction`, `Faction2`, `Family`, `Owner`, `DoorModel`, `World`, `Interior`, `Speed`, `ButtonX`, `ButtonY`, `ButtonZ`, `ButtonRX`, `ButtonRY`, `ButtonRZ`, `DoorCX`, `DoorCY`, `DoorCZ`, `DoorCRX`, `DoorCRY`, `DoorCRZ`, `DoorOX`, `DoorOY`, `DoorOZ`, `DoorORX`, `DoorORY`, `DoorORZ`) VALUES
(1, 0, 0, 7, -1, 11327, 0, 0, 4, -1852.17, -1627.04, 22.4197, 0, 0, 0, -1857.4, -1627.02, 22.9173, 0, 0, 89.4, -1857.4, -1627.02, 19.1672, 0, 0, 89.4),
(4, 0, 0, 1, -1, 19303, 1, 1, 1, -792.876, 495.755, 1372.27, 0, 0, 88.8, -791.871, 495.3, 1372.03, 0, 0, 0, -790.599, 495.238, 1371.96, 0, 0, 0),
(6, 0, 0, -1, -1, 2634, 1, 3, 1, 961.913, -4.53518, 1001.66, 0, 0, 0, 961.034, -4.4087, 1001.32, 0, 0, -179.8, 961.034, -4.4087, 998.587, 0, 0, -179.8),
(8, 0, 0, -1, -1, 19336, 0, 0, 1, 165.126, -1962.69, 4.25965, 0, 0, -124.1, 155.136, -1959.22, 2.73965, 0, 0, 0, 155.136, -1959.22, 53.9597, 0, 0, 0),
(9, 3, 0, -1, -1, 3089, 0, 0, 3, 1250.51, -1312.25, 1061.71, 0, 0, 179.3, 1250.88, -1312.28, 1061.31, 0, 0, 0, 1249.36, -1312.28, 1061.31, 0, 0, 0),
(13, 1, 3, -1, -1, 3089, 0, 0, 2.5, 238.403, 1873.31, 12.0109, 0, 0, -89.8999, 238.439, 1873.06, 11.2809, 0, 0, -90, 238.439, 1874.62, 11.2809, 0, 0, -90),
(14, 1, 1, -1, -1, 19857, 0, 0, 2.5, 240.337, 1862.78, 14.3773, 0, 0, 178.9, 238.583, 1862.77, 14.3602, 0, 0, 0, 237.023, 1862.77, 14.3602, 0, 0, 0),
(15, 1, 3, -1, -1, 3089, 0, 0, 2.5, 248.159, 1842.12, 9.30269, 0, 0, -179.9, 248.596, 1842.12, 9.01345, 0, 0, 0, 250.136, 1842.12, 9.01345, 0, 0, 0),
(16, 1, 3, -1, -1, 3089, 0, 0, 2.5, 295.629, 1821.66, 8.41052, 0, 0, 0, 295.977, 1821.67, 7.98052, 0, 0, 0, 294.477, 1821.67, 7.98052, 0, 0, 0),
(27, 1, 1, -1, -1, 3089, 6, 6, 3, 1498.19, -2853.07, 1591.98, 0, 0, -90, 1498.23, -2854.9, 1591.7, 0, 0, 90, 1498.23, -2856.32, 1591.7, 0, 0, 90),
(28, 1, 1, -1, -1, 3089, 6, 6, 3, 1497.69, -2872.78, 1591.96, 0, 0, 179.9, 1495.9, -2872.84, 1591.73, 0, 0, 0, 1497.36, -2872.84, 1591.73, 0, 0, 0),
(37, 0, 0, -1, -1, 9241, 0, 0, 10, -1482.87, 709.68, 6.00663, 0, 0, 87.5, -1464.27, 697.807, -11.0497, 0, 0, -89.5, -1464.27, 697.807, 1.94031, 0, 0, -87.2999),
(38, 0, 0, -1, -1, 19859, 0, 0, 5, 847.291, -1368.46, 22.9753, 0, 0, 88.4, 847.242, -1368.11, 22.7722, 0, 0, 90.3999, 847.23, -1366.54, 22.7722, 0, 0, 90.3999);

-- --------------------------------------------------------

--
-- Table structure for table `capres`
--

CREATE TABLE `capres` (
  `ID` int(11) NOT NULL,
  `Capres` varchar(50) DEFAULT NULL,
  `Cawapres` varchar(50) DEFAULT NULL,
  `Suara` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `charges`
--

CREATE TABLE `charges` (
  `ChargesID` int(11) NOT NULL,
  `ID` int(11) NOT NULL DEFAULT -1,
  `Date` varchar(64) NOT NULL DEFAULT 'N/A',
  `Description` varchar(128) NOT NULL DEFAULT 'N/A',
  `Issuer` varchar(64) NOT NULL DEFAULT 'N/A',
  `StatusActived` tinyint(4) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `clothes_wardrobe`
--

CREATE TABLE `clothes_wardrobe` (
  `IDs` int(11) DEFAULT -1,
  `clothesName` varchar(64) NOT NULL DEFAULT 'N/A',
  `clothesModel` int(11) DEFAULT 0,
  `acc0_model` int(11) DEFAULT 0,
  `acc0_bone` int(11) DEFAULT 0,
  `acc0_posX` float DEFAULT 0,
  `acc0_posY` float DEFAULT 0,
  `acc0_posZ` float DEFAULT 0,
  `acc0_posRX` float DEFAULT 0,
  `acc0_posRY` float DEFAULT 0,
  `acc0_posRZ` float DEFAULT 0,
  `acc0_posSX` float DEFAULT 0,
  `acc0_posSY` float DEFAULT 0,
  `acc0_posSZ` float DEFAULT 0,
  `acc1_model` int(11) DEFAULT 0,
  `acc1_bone` int(11) DEFAULT 0,
  `acc1_posX` float DEFAULT 0,
  `acc1_posY` float DEFAULT 0,
  `acc1_posZ` float DEFAULT 0,
  `acc1_posRX` float DEFAULT 0,
  `acc1_posRY` float DEFAULT 0,
  `acc1_posRZ` float DEFAULT 0,
  `acc1_posSX` float DEFAULT 0,
  `acc1_posSY` float DEFAULT 0,
  `acc1_posSZ` float DEFAULT 0,
  `acc2_model` int(11) DEFAULT 0,
  `acc2_bone` int(11) DEFAULT 0,
  `acc2_posX` float DEFAULT 0,
  `acc2_posY` float DEFAULT 0,
  `acc2_posZ` float DEFAULT 0,
  `acc2_posRX` float DEFAULT 0,
  `acc2_posRY` float DEFAULT 0,
  `acc2_posRZ` float DEFAULT 0,
  `acc2_posSX` float DEFAULT 0,
  `acc2_posSY` float DEFAULT 0,
  `acc2_posSZ` float DEFAULT 0,
  `acc3_model` int(11) DEFAULT 0,
  `acc3_bone` int(11) DEFAULT 0,
  `acc3_posX` float DEFAULT 0,
  `acc3_posY` float DEFAULT 0,
  `acc3_posZ` float DEFAULT 0,
  `acc3_posRX` float DEFAULT 0,
  `acc3_posRY` float DEFAULT 0,
  `acc3_posRZ` float DEFAULT 0,
  `acc3_posSX` float DEFAULT 0,
  `acc3_posSY` float DEFAULT 0,
  `acc3_posSZ` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `ID` int(11) DEFAULT -1,
  `contactID` int(11) NOT NULL,
  `contactName` varchar(32) DEFAULT 'None',
  `contactNumber` varchar(64) NOT NULL DEFAULT '-',
  `contactOwner` int(11) DEFAULT -1,
  `contactUnread` int(11) DEFAULT 0,
  `contactBlocked` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `crimebroadcast`
--

CREATE TABLE `crimebroadcast` (
  `ID` int(11) DEFAULT NULL,
  `Date` varchar(64) DEFAULT '-',
  `Text` varchar(128) DEFAULT '-',
  `Sender` varchar(64) DEFAULT '-'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `criminallogs`
--

CREATE TABLE `criminallogs` (
  `OwnerID` int(11) DEFAULT NULL,
  `Sender` varchar(24) DEFAULT 'Unknown',
  `History` varchar(128) DEFAULT NULL,
  `Time` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `damagelogs`
--

CREATE TABLE `damagelogs` (
  `IDs` int(11) DEFAULT -1,
  `dWeapon` int(11) DEFAULT 0,
  `dBodyPart` int(11) DEFAULT 0,
  `dAmount` float DEFAULT 0,
  `dIssuer` varchar(64) DEFAULT '-',
  `dTime` varchar(64) DEFAULT '-'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `damagelogs`
--

INSERT INTO `damagelogs` (`IDs`, `dWeapon`, `dBodyPart`, `dAmount`, `dIssuer`, `dTime`) VALUES
(1, 54, 3, 2.1, 'Self', '2026-01-25 19:44:23'),
(3, 54, 3, 5, 'Self', '2026-01-27 17:52:25'),
(1, 54, 3, 5, 'Self', '2026-01-27 18:00:13'),
(3, 54, 3, 5, 'Self', '2026-01-27 18:10:32'),
(3, 0, 3, 1.3, 'Self', '2026-01-27 19:11:01'),
(3, 0, 3, 1.3, 'Idk See', '2026-01-27 19:11:02'),
(3, 0, 3, 1.3, 'Idk See', '2026-01-27 19:11:02'),
(3, 0, 3, 1.3, 'Idk See', '2026-01-27 19:11:18'),
(2, 54, 3, 24.6, 'Self', '2026-01-27 19:14:29'),
(2, 54, 3, 21, 'Self', '2026-01-27 19:15:47'),
(2, 54, 3, 38, 'Self', '2026-01-27 19:17:00'),
(2, 54, 3, 3.3, 'Self', '2026-01-27 19:17:00'),
(2, 54, 3, 29.8, 'Self', '2026-01-27 19:20:08'),
(3, 54, 3, 29.6, 'Self', '2026-01-27 19:20:12'),
(3, 54, 3, 5, 'Self', '2026-01-27 19:26:02'),
(2, 54, 3, 5, 'Self', '2026-01-27 19:27:39'),
(3, 54, 3, 5, 'Self', '2026-01-27 19:29:08'),
(3, 0, 3, 1.3, 'Idk See', '2026-01-27 19:31:12'),
(2, 54, 3, 28.8, 'Self', '2026-01-27 19:31:16'),
(3, 54, 3, 27.5, '', '2026-01-27 19:31:20'),
(3, 0, 3, 6.6, 'Idk See', '2026-01-27 19:31:22'),
(2, 54, 3, 39.1, 'Self', '2026-01-27 19:32:57'),
(3, 49, 3, 9.9, 'Self', '2026-01-27 19:46:13'),
(3, 54, 3, 3.3, 'Self', '2026-01-27 19:46:13'),
(2, 51, 3, 77.9, 'Self', '2026-01-27 19:47:05'),
(2, 54, 3, 3.3, 'Self', '2026-01-27 19:47:05'),
(2, 51, 3, 57.7, 'Self', '2026-01-27 19:47:15'),
(3, 54, 3, 17.3, 'Self', '2026-01-27 19:47:43'),
(2, 54, 3, 24.2, 'Self', '2026-01-27 19:58:45'),
(2, 54, 3, 19, 'Self', '2026-01-27 20:01:06'),
(2, 54, 3, 35, 'Self', '2026-01-27 20:04:33'),
(3, 54, 3, 5, 'Self', '2026-01-27 20:06:51'),
(2, 54, 3, 35.1, 'Self', '2026-01-27 20:07:49'),
(2, 54, 3, 3.3, 'Self', '2026-01-27 20:07:49'),
(3, 54, 3, 22.2, 'Self', '2026-01-27 20:09:55'),
(3, 54, 3, 18.9, 'Self', '2026-01-27 20:15:02'),
(2, 54, 3, 35, 'Self', '2026-01-27 20:15:41'),
(3, 54, 3, 27.4, 'Self', '2026-01-27 20:15:56'),
(3, 54, 3, 25.1, 'Self', '2026-01-27 20:17:22'),
(2, 54, 3, 165, 'Self', '2026-01-27 20:22:03'),
(2, 54, 3, 3.3, 'Self', '2026-01-27 20:22:03'),
(3, 54, 3, 35, 'Self', '2026-01-27 20:23:22'),
(3, 54, 3, 3.3, 'Self', '2026-01-27 20:23:22'),
(3, 54, 3, 3.3, 'Self', '2026-01-27 20:24:50');

-- --------------------------------------------------------

--
-- Table structure for table `discordlog`
--

CREATE TABLE `discordlog` (
  `Admin` varchar(50) DEFAULT NULL,
  `Action` varchar(100) DEFAULT NULL,
  `Tujuan` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `doors`
--

CREATE TABLE `doors` (
  `ID` int(11) NOT NULL,
  `name` varchar(50) DEFAULT 'None',
  `password` varchar(50) DEFAULT '',
  `icon` int(11) DEFAULT 19130,
  `mapicon` tinyint(4) DEFAULT 0,
  `locked` int(11) DEFAULT 0,
  `admin` int(11) DEFAULT 0,
  `owner` int(11) DEFAULT -1,
  `vip` int(11) DEFAULT 0,
  `faction` int(11) DEFAULT 0,
  `family` int(11) DEFAULT -1,
  `garage` tinyint(4) DEFAULT 0,
  `custom` int(11) DEFAULT 0,
  `extvw` int(11) DEFAULT 0,
  `extint` int(11) DEFAULT 0,
  `extposx` float DEFAULT 0,
  `extposy` float DEFAULT 0,
  `extposz` float DEFAULT 0,
  `extposa` float DEFAULT 0,
  `intvw` int(11) DEFAULT 0,
  `intint` int(11) DEFAULT 0,
  `intposx` float DEFAULT 0,
  `intposy` float DEFAULT 0,
  `intposz` float DEFAULT 0,
  `intposa` float DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `doors`
--

INSERT INTO `doors` (`ID`, `name`, `password`, `icon`, `mapicon`, `locked`, `admin`, `owner`, `vip`, `faction`, `family`, `garage`, `custom`, `extvw`, `extint`, `extposx`, `extposy`, `extposz`, `extposa`, `intvw`, `intint`, `intposx`, `intposy`, `intposz`, `intposa`) VALUES
(1, 'Bahamas', '', 1318, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 2421.54, -1219.58, 25.54, 180.488, 55, 2, 1204.78, -13.6534, 1000.92, 357.277),
(3, 'Pintu Penjara Federal', '', 1247, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 313.489, 1838.33, 7.82812, 0.777832, 0, 0, 313.538, 1835.4, 7.80739, 182.257),
(6, 'Recycler', '', 2912, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 2291.87, 2764.06, 10.8203, 269.608, 0, 6, -1464.84, 2646.84, 28.9015, 178.457),
(10, 'SHOWROOM', '', 19197, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 557.224, -1293.52, 17.2483, 3.17169, 0, 2, 1026.39, 252.53, 15.5392, 178.872),
(12, 'Boxing', '', 19197, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 2229.86, -1721.22, 13.5608, 134.421, 0, 7, 774.001, -78.8461, 1000.66, 1.02202),
(13, 'Bahamas LV', '', 1314, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 2227.15, 1837.09, 10.8203, 93.4703, 100, 3, -2636.59, 1402.55, 906.461, 0.027976),
(14, 'Bahamas', '', 19197, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, -2442.96, 755.412, 35.1719, 179.937, 5, 17, 493.394, -24.4781, 1000.68, 3.14442),
(22, 'Gedung Bintang', '', 19197, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 1570.44, -1337.45, 16.4844, 130.807, 0, 0, 1548.41, -1363.74, 326.218, 177.6),
(23, 'Ammunation Center', '', 19197, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 1368.8, -1279.86, 13.5469, 96.0912, 0, 7, 315.647, -143.663, 999.602, 358.704),
(25, 'Kantin', '', 19130, 0, 0, 0, -1, 0, 0, -1, 0, 0, 0, 0, 288.603, 1838.27, 7.72656, 357.048, 0, 0, 288.671, 1834.66, 8.07565, 180.614),
(26, 'Basement', '', 19197, 0, 0, 0, -1, 0, 1, -1, 0, 0, 0, 0, 1568.59, -1689.97, 6.21875, 177.857, 6, 6, 1484.32, -2885.13, 1586.5, 268.962),
(29, 'STAFF ONLY', '', 19130, 0, 0, 0, -1, 0, 0, -1, 0, 0, 1, 3, 973.109, 8.28099, 1001.15, 182.667, 1, 3, 1494.47, 1303.8, 1093.29, 0.034264),
(33, 'VVIP ROOM', '', 19130, 3, 0, 0, -1, 0, 0, -1, 0, 0, 1, 1, -789.498, 510.487, 1367.37, 181.348, 1, 3, 934.563, 8.20358, 1000.99, 181.931);

-- --------------------------------------------------------

--
-- Table structure for table `dropped`
--

CREATE TABLE `dropped` (
  `ID` int(11) NOT NULL,
  `itemName` varchar(32) DEFAULT '0',
  `itemModel` int(11) DEFAULT 0,
  `itemX` float DEFAULT NULL,
  `itemY` float DEFAULT NULL,
  `itemZ` float DEFAULT NULL,
  `itemInt` int(11) DEFAULT 0,
  `itemWorld` int(11) DEFAULT 0,
  `itemQuantity` int(11) DEFAULT 0,
  `itemPlayer` varchar(24) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `Dynamic_Apartment`
--

CREATE TABLE `Dynamic_Apartment` (
  `rID` int(11) NOT NULL,
  `RusunOwner` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunName` varchar(64) NOT NULL DEFAULT 'N/A',
  `RusunOwnerID` int(12) DEFAULT 0,
  `RusunPrice` int(12) DEFAULT 0,
  `RusunInterior` int(12) DEFAULT 0,
  `RusunExtInterior` int(12) DEFAULT 0,
  `RusunWorld` int(12) DEFAULT 0,
  `ExtPosX` float DEFAULT 0,
  `ExtPosY` float DEFAULT 0,
  `ExtPosZ` float DEFAULT 0,
  `ExtPosA` float DEFAULT 0,
  `IntPosX` float DEFAULT 0,
  `IntPosY` float DEFAULT 0,
  `IntPosZ` float DEFAULT 0,
  `IntPosA` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `emergencylog`
--

CREATE TABLE `emergencylog` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `pID` int(11) NOT NULL,
  `Name` varchar(32) DEFAULT '',
  `Phone` varchar(64) DEFAULT '',
  `Date` int(11) DEFAULT 0,
  `Location` varchar(64) DEFAULT '',
  `Description` varchar(128) DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ems_safe`
--

CREATE TABLE `ems_safe` (
  `ID` int(11) NOT NULL,
  `moneysamd` int(11) DEFAULT 0,
  `medkit` int(11) DEFAULT 0,
  `pillstress` int(11) DEFAULT 0,
  `bandage` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `ems_safe`
--

INSERT INTO `ems_safe` (`ID`, `moneysamd`, `medkit`, `pillstress`, `bandage`) VALUES
(0, 1000, 3558, 2836, 1745);

-- --------------------------------------------------------

--
-- Table structure for table `ems_storage`
--

CREATE TABLE `ems_storage` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `factiongarage`
--

CREATE TABLE `factiongarage` (
  `ID` int(11) NOT NULL,
  `Name` varchar(258) NOT NULL DEFAULT 'None',
  `Type` int(11) NOT NULL DEFAULT 0,
  `Interior` int(11) NOT NULL DEFAULT 0,
  `World` int(11) NOT NULL DEFAULT 0,
  `PosX` float NOT NULL DEFAULT 0,
  `PosY` float NOT NULL DEFAULT 0,
  `PosZ` float NOT NULL DEFAULT 0,
  `SpawnX` float NOT NULL DEFAULT 0,
  `SpawnY` float NOT NULL DEFAULT 0,
  `SpawnZ` float NOT NULL DEFAULT 0,
  `SpawnA` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `factionlogs`
--

CREATE TABLE `factionlogs` (
  `Name` varchar(64) DEFAULT 'N/A',
  `UCP` varchar(64) DEFAULT 'N/A',
  `Value` int(11) DEFAULT 0,
  `Faction` varchar(64) DEFAULT 'N/A',
  `Time` varchar(64) DEFAULT 'N/A'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `families`
--

CREATE TABLE `families` (
  `F_ID` int(11) NOT NULL DEFAULT -1,
  `F_Name` varchar(50) DEFAULT 'N/A',
  `F_Leader` varchar(50) DEFAULT 'N/A',
  `F_Money` int(11) DEFAULT 0,
  `F_Icon` int(11) DEFAULT 0,
  `F_BrankasX` float DEFAULT 0,
  `F_BrankasY` float DEFAULT 0,
  `F_BrankasZ` float DEFAULT 0,
  `F_BosDeskX` float DEFAULT 0,
  `F_BosDeskY` float DEFAULT 0,
  `F_BosDeskZ` float DEFAULT 0,
  `F_ExtPosX` float DEFAULT 0,
  `F_ExtPosY` float DEFAULT 0,
  `F_ExtPosZ` float DEFAULT 0,
  `F_ExtPosA` float DEFAULT 0,
  `F_IntPosX` float DEFAULT 0,
  `F_IntPosY` float DEFAULT 0,
  `F_IntPosZ` float DEFAULT 0,
  `F_IntPosA` float DEFAULT 0,
  `F_Interior` int(11) DEFAULT 0,
  `F_Weapon1` int(11) DEFAULT 0,
  `F_Weapon2` int(11) DEFAULT 0,
  `F_Weapon3` int(11) DEFAULT 0,
  `F_Weapon4` int(11) DEFAULT 0,
  `F_Weapon5` int(11) DEFAULT 0,
  `F_Ammo1` int(11) DEFAULT 0,
  `F_Ammo2` int(11) DEFAULT 0,
  `F_Ammo3` int(11) DEFAULT 0,
  `F_Ammo4` int(11) DEFAULT 0,
  `F_Ammo5` int(11) DEFAULT 0,
  `F_RedMoney` int(11) DEFAULT 0,
  `F_GarageX` float DEFAULT 0,
  `F_GarageY` float DEFAULT 0,
  `F_GarageZ` float DEFAULT 0,
  `F_GarageSpawnX` float DEFAULT 0,
  `F_GarageSpawnY` float DEFAULT 0,
  `F_GarageSpawnZ` float DEFAULT 0,
  `F_GarageSpawnA` float DEFAULT 0,
  `F_GarageWorld` int(11) DEFAULT 0,
  `F_GarageInterior` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `familieslogs`
--

CREATE TABLE `familieslogs` (
  `Name` varchar(64) DEFAULT NULL,
  `UCP` varchar(64) DEFAULT NULL,
  `Activity` varchar(320) DEFAULT NULL,
  `Families` varchar(100) DEFAULT NULL,
  `Time` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `families_garage`
--

CREATE TABLE `families_garage` (
  `ID` int(11) NOT NULL DEFAULT 0,
  `gFamiliesID` int(11) NOT NULL DEFAULT 0,
  `gFamiliesName` varchar(64) NOT NULL DEFAULT 'N/A',
  `gFamiliesPOSX` float NOT NULL DEFAULT 0,
  `gFamiliesPOSY` float NOT NULL DEFAULT 0,
  `gFamiliesPOSZ` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnX` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnY` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnZ` float NOT NULL DEFAULT 0,
  `gFamiliesSpawnA` float NOT NULL DEFAULT 0,
  `gFamiliesInterior` int(11) NOT NULL DEFAULT -1,
  `gFamiliesWorld` int(11) NOT NULL DEFAULT -1,
  `gFamiliesPickup` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `farm`
--

CREATE TABLE `farm` (
  `id` int(11) NOT NULL,
  `kanabisX` float DEFAULT NULL,
  `kanabisY` float DEFAULT NULL,
  `kanabisZ` float DEFAULT NULL,
  `kanabisRX` float DEFAULT NULL,
  `kanabisRY` float DEFAULT NULL,
  `kanabisRZ` float DEFAULT NULL,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0,
  `kanabisTimer` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `farm`
--

INSERT INTO `farm` (`id`, `kanabisX`, `kanabisY`, `kanabisZ`, `kanabisRX`, `kanabisRY`, `kanabisRZ`, `interior`, `world`, `kanabisTimer`) VALUES
(4, 2177.15, -575.052, 125.257, 0, 12.5, 0, 0, 0, 0),
(5, 2186.14, -578.861, 124.123, 0, 0, 0, 0, 0, 0),
(6, 2188.55, -571.977, 123.265, 0, 0, 0, 0, 0, 0),
(7, 2187.9, -565.598, 123.049, 0, 8.8, 0, 0, 0, 0),
(8, 2190.05, -556.467, 122.17, 0, 0, 0, 0, 0, 0),
(9, 2196.78, -545.446, 119.84, 0, 0, 0, 0, 0, 0),
(10, 2197.98, -531.778, 117.904, -11.4, 0, 0, 0, 0, 0),
(11, 2216.78, -533.687, 118.443, 0, 0, 0, 0, 0, 0),
(12, 2221.82, -550.424, 120.969, 0, 0, 0, 0, 0, 0),
(13, 2230.31, -566.071, 123.974, 0, -4.9, 0, 0, 0, 0),
(14, 2234.64, -558.299, 123.719, 0, 0, 0, 0, 0, 0),
(15, 2237.45, -543.548, 122.263, 0, 0, 0, 0, 0, 0),
(3, 2180.11, -565.491, 124.283, 0, 10, 0, 0, 0, 0),
(2, 2168.37, -552.886, 125.484, 0, 0, 0, 0, 0, 0),
(1, 2174.11, -561.063, 124.954, 0.199999, 0, 0, 0, 0, 0),
(0, 2178.1, -547.519, 123.421, 0, 5.1, 0, 0, 0, 0),
(16, 2249.5, -540.455, 123.507, 0, -6.4, 0, 0, 0, 0),
(17, 2248.7, -549.716, 124.42, 0, -8.6, 0, 0, 0, 0),
(18, 2246.42, -560.242, 125.38, -6.7, 0, 0, 0, 0, 0),
(19, 2244.11, -575.324, 126.578, 0, 0, 0, 0, 0, 0),
(20, 2251.25, -569.557, 127.073, 0, 0, 0, 0, 0, 0),
(21, 2174.58, -571.205, 125.177, 0, 0, 0, 0, 0, 0),
(22, 2165.18, -561.674, 126.443, 0, 0, 0, 0, 0, 0),
(23, 2184.72, -562.376, 123.157, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `gate`
--

CREATE TABLE `gate` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT 0,
  `Faction` int(11) DEFAULT 0,
  `Family` int(11) DEFAULT -1,
  `House` int(11) DEFAULT -1,
  `Owner` int(11) DEFAULT -1,
  `Speed` float DEFAULT 0,
  `cX` float DEFAULT 0,
  `cY` float DEFAULT 0,
  `cZ` float DEFAULT 0,
  `cRX` float DEFAULT 0,
  `cRY` float DEFAULT 0,
  `cRZ` float DEFAULT 0,
  `oX` float DEFAULT 0,
  `oY` float DEFAULT 0,
  `oZ` float DEFAULT 0,
  `oRX` float DEFAULT 0,
  `oRY` float DEFAULT 0,
  `oRZ` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `government_safe`
--

CREATE TABLE `government_safe` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `house`
--

CREATE TABLE `house` (
  `ID` int(11) NOT NULL,
  `HS_Owner` varchar(50) NOT NULL DEFAULT '-',
  `HS_OwnerID` int(11) DEFAULT -1,
  `HS_Type` int(11) DEFAULT 0,
  `HS_Claimed` int(11) DEFAULT 0,
  `HS_ExtPosX` float DEFAULT 0,
  `HS_ExtPosY` float DEFAULT 0,
  `HS_ExtPosZ` float DEFAULT 0,
  `HS_ExtPosA` float DEFAULT 0,
  `HS_IntPosX` float DEFAULT 0,
  `HS_IntPosY` float DEFAULT 0,
  `HS_IntPosZ` float DEFAULT 0,
  `HS_IntPosA` float DEFAULT 0,
  `HS_Capacity` float DEFAULT 0,
  `HS_Interior` int(11) DEFAULT 0,
  `HS_Weapon1` int(11) DEFAULT 0,
  `HS_Weapon2` int(11) DEFAULT 0,
  `HS_Weapon3` int(11) DEFAULT 0,
  `HS_Weapon4` int(11) DEFAULT 0,
  `HS_Weapon5` int(11) DEFAULT 0,
  `HS_Ammo1` int(11) DEFAULT 0,
  `HS_Ammo2` int(11) DEFAULT 0,
  `HS_Ammo3` int(11) DEFAULT 0,
  `HS_Ammo4` int(11) DEFAULT 0,
  `HS_Ammo5` int(11) DEFAULT 0,
  `HS_GarageX` float DEFAULT 0,
  `HS_GarageY` float DEFAULT 0,
  `HS_GarageZ` float DEFAULT 0,
  `HS_GarageSpawnX` float DEFAULT 0,
  `HS_GarageSpawnY` float DEFAULT 0,
  `HS_GarageSpawnZ` float DEFAULT 0,
  `HS_GarageSpawnA` float DEFAULT 0,
  `HS_GarageInterior` int(11) DEFAULT 0,
  `HS_GarageWorld` int(11) DEFAULT 0,
  `HS_HelipadX` float DEFAULT 0,
  `HS_HelipadY` float DEFAULT 0,
  `HS_HelipadZ` float DEFAULT 0,
  `HS_HelipadSpawnX` float DEFAULT 0,
  `HS_HelipadSpawnY` float DEFAULT 0,
  `HS_HelipadSpawnZ` float DEFAULT 0,
  `HS_HelipadSpawnA` float DEFAULT 0,
  `HS_HelipadInterior` int(11) DEFAULT 0,
  `HS_HelipadWorld` int(11) DEFAULT 0,
  `HS_BrankasX` float DEFAULT 0,
  `HS_BrankasY` float DEFAULT 0,
  `HS_BrankasZ` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `house`
--

INSERT INTO `house` (`ID`, `HS_Owner`, `HS_OwnerID`, `HS_Type`, `HS_Claimed`, `HS_ExtPosX`, `HS_ExtPosY`, `HS_ExtPosZ`, `HS_ExtPosA`, `HS_IntPosX`, `HS_IntPosY`, `HS_IntPosZ`, `HS_IntPosA`, `HS_Capacity`, `HS_Interior`, `HS_Weapon1`, `HS_Weapon2`, `HS_Weapon3`, `HS_Weapon4`, `HS_Weapon5`, `HS_Ammo1`, `HS_Ammo2`, `HS_Ammo3`, `HS_Ammo4`, `HS_Ammo5`, `HS_GarageX`, `HS_GarageY`, `HS_GarageZ`, `HS_GarageSpawnX`, `HS_GarageSpawnY`, `HS_GarageSpawnZ`, `HS_GarageSpawnA`, `HS_GarageInterior`, `HS_GarageWorld`, `HS_HelipadX`, `HS_HelipadY`, `HS_HelipadZ`, `HS_HelipadSpawnX`, `HS_HelipadSpawnY`, `HS_HelipadSpawnZ`, `HS_HelipadSpawnA`, `HS_HelipadInterior`, `HS_HelipadWorld`, `HS_BrankasX`, `HS_BrankasY`, `HS_BrankasZ`) VALUES
(0, '-', 0, 1, 0, 1468.7, -906.17, 54.8359, 181.874, 1024.45, -1506.21, -12.1704, 2.02603, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
(7, 'Bozal_Sandz', 371, 2, 1, 2498.48, -1642.25, 14.1131, 1.84674, 1960.21, -2387.89, -8.9141, 268.736, 19.099, 7, 4, 4, 0, 0, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1965.75, -2399.89, -5.38086);

-- --------------------------------------------------------

--
-- Table structure for table `house_garage`
--

CREATE TABLE `house_garage` (
  `id` int(11) NOT NULL DEFAULT 0,
  `GHouseID` int(11) NOT NULL DEFAULT -1,
  `posx` float NOT NULL DEFAULT 0,
  `posy` float NOT NULL DEFAULT 0,
  `posz` float NOT NULL DEFAULT 0,
  `spawnx` float NOT NULL DEFAULT 0,
  `spawny` float NOT NULL DEFAULT 0,
  `spawnz` float NOT NULL DEFAULT 0,
  `spawna` float NOT NULL DEFAULT 0,
  `interior` float NOT NULL DEFAULT 0,
  `world` float NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hunting`
--

CREATE TABLE `hunting` (
  `DeerID` int(11) NOT NULL DEFAULT -1,
  `DeerX` float DEFAULT 0,
  `DeerY` float DEFAULT 0,
  `DeerZ` float DEFAULT 0,
  `DeerRX` float DEFAULT 0,
  `DeerRY` float DEFAULT 0,
  `DeerRZ` float DEFAULT 0,
  `DeerInterior` int(11) DEFAULT NULL,
  `DeerWorld` int(11) DEFAULT NULL,
  `DeerTime` int(11) DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `hunting`
--

INSERT INTO `hunting` (`DeerID`, `DeerX`, `DeerY`, `DeerZ`, `DeerRX`, `DeerRY`, `DeerRZ`, `DeerInterior`, `DeerWorld`, `DeerTime`) VALUES
(1, -586, -2263, 25, 0, 0, 0, 0, 0, 0),
(0, -546.081, -2237, 31.4628, 0, -10, 0, 0, 0, 0),
(2, -588, -2290, 26.76, 0, 0, 0, 0, 0, 0),
(3, -590, -2351, 27, 0, 0, 0, 0, 0, 0),
(4, -583, -2383, 28, 0, -13, -34, 0, 0, 0),
(5, -609, -2392, 27, 0, 0, 0, 0, 0, 0),
(6, -564.351, -2400, 45.8716, 0, -22, 0, 0, 0, 0),
(7, -525, -2365, 51, 0, -22, 0, 0, 0, 0),
(8, -520, -2345, 49, -5, -23, -2, 0, 0, 0),
(9, -495.754, -2251.64, 37.921, 0, 8.3, -172.9, 0, 0, 0),
(10, -500.922, -2199.1, 53.6064, 0, 12, -53, 0, 0, 0),
(11, -533.003, -2208.06, 42.526, 0, 7, -93, 0, 0, 0),
(12, -531.923, -2279.91, 30.8913, 0, -8, -128, 0, 0, 0),
(13, -611, -2311, 29, 0, 6, 0, 0, 0, 0),
(14, -620, -2289, 26, 7, -2, 150, 0, 0, 0),
(15, -618.978, -2262, 24.6396, 2, 0, 101, 0, 0, 0),
(16, -639, -2312, 35, 0, -1, 11, 0, 0, 0),
(17, -567, -2320, 27, 3, -7, 75, 0, 0, 0),
(18, -507.057, -2292.01, 33.4867, 3, 6, -146, 0, 0, 0),
(19, -610, -2233, 24, 0, 2, -177, 0, 0, 0),
(20, -653.051, -2277.94, 27.9265, 0, 5, 130, 0, 0, 0),
(21, -666, -2306, 32.17, 0, 0, -85, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `iconmaps`
--

CREATE TABLE `iconmaps` (
  `ID` int(11) NOT NULL,
  `IconID` int(11) DEFAULT -1,
  `IconInterior` int(11) DEFAULT -1,
  `IconWorld` int(11) DEFAULT -1,
  `IconX` float DEFAULT 0,
  `IconY` float DEFAULT 0,
  `IconZ` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `iconmaps`
--

INSERT INTO `iconmaps` (`ID`, `IconID`, `IconInterior`, `IconWorld`, `IconX`, `IconY`, `IconZ`) VALUES
(0, 32, 0, 0, 2164.17, -1801.37, 13.376),
(1, 32, 0, 0, 2216.46, -1167.53, 25.7266),
(2, 5, 0, 0, 1687.78, -2292.09, -1.2281),
(3, 32, 0, 0, 184.959, -108.066, 2.02344),
(4, 32, 0, 0, -3.62687, 1220.92, 19.3527),
(5, 32, 0, 0, 2628.12, 738.582, 10.8203),
(6, 25, 0, 0, 1967.45, 1623.21, 12.8621),
(7, 25, 0, 0, 2196.79, 1677.22, 12.4672),
(8, 25, 0, 0, 2238.91, 1285.6, 10.9203),
(9, 40, 0, 0, 2847.95, -2067, 10.7737),
(10, 40, 0, 0, 3434.93, -2066.57, 15.5637),
(11, 54, 0, 0, 659.632, -1866.91, 5.46094);

-- --------------------------------------------------------

--
-- Table structure for table `icons`
--

CREATE TABLE `icons` (
  `iconID` int(11) NOT NULL,
  `iconLocationX` float DEFAULT 0,
  `iconLocationY` float DEFAULT 0,
  `iconLocationZ` float DEFAULT 0,
  `iconInterior` int(11) DEFAULT NULL,
  `iconWorld` int(11) DEFAULT NULL,
  `iconType` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `icons`
--

INSERT INTO `icons` (`iconID`, `iconLocationX`, `iconLocationY`, `iconLocationZ`, `iconInterior`, `iconWorld`, `iconType`) VALUES
(0, 2164.17, -1801.37, 13.376, 0, 0, 32),
(1, 2216.46, -1167.53, 25.7266, 0, 0, 32),
(2, 1687.78, -2292.09, -1.2281, 0, 0, 5),
(3, 184.959, -108.066, 2.02344, 0, 0, 32),
(4, -3.62687, 1220.92, 19.3527, 0, 0, 32),
(5, 2628.12, 738.582, 10.8203, 0, 0, 32),
(6, 1967.45, 1623.21, 12.8621, 0, 0, 25),
(7, 2196.79, 1677.22, 12.4672, 0, 0, 25),
(8, 2238.91, 1285.6, 10.9203, 0, 0, 25),
(9, 2847.95, -2067, 10.7737, 0, 0, 40),
(10, 3434.93, -2066.57, 15.5637, 0, 0, 40),
(11, 659.632, -1866.91, 5.46094, 0, 0, 54),
(12, 2194.16, -999.307, 63.2494, 0, 0, 48),
(13, 2027.46, 1008.67, 10.8203, 0, 0, 49),
(14, 2182.78, -1986.65, 13.5503, 0, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `illegal_safe`
--

CREATE TABLE `illegal_safe` (
  `ID` int(11) DEFAULT -1,
  `fItemID` int(11) NOT NULL,
  `fItemName` varchar(32) DEFAULT NULL,
  `fItemModel` int(11) DEFAULT 0,
  `fItemQuantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `ID` int(11) DEFAULT 0,
  `invID` int(11) NOT NULL,
  `invItem` varchar(32) DEFAULT NULL,
  `invModel` int(11) DEFAULT 0,
  `invQuantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`ID`, `invID`, `invItem`, `invModel`, `invQuantity`) VALUES
(991, 1, 'Smartphone', 18870, 1),
(991, 2, 'Nasi Goreng', 2355, 10),
(991, 3, 'Es Teh', 1546, 10),
(992, 30, 'Nasi Goreng', 2355, 10),
(992, 37, 'Smartphone', 18870, 1),
(992, 38, 'Es Teh', 1546, 10),
(996, 39, 'Smartphone', 18870, 1),
(996, 41, 'Es Teh', 1546, 9),
(996, 59, 'Masker', 19036, 1),
(996, 83, 'Food Waste', 2840, 3),
(996, 87, 'Umpan', 1603, 10),
(996, 91, 'Radio', 19942, 1),
(996, 92, 'Dirty Stone', 3930, 32),
(996, 93, 'Air Mineral', 19570, 19),
(996, 94, 'Lighter', 19998, 2),
(996, 95, 'Lighter', 19998, 2),
(996, 96, 'Nasi Goreng', 2355, 9),
(999, 174, 'Bottle', 19570, 1),
(999, 175, 'Food Waste', 2840, 1),
(1008, 179, 'Smartphone', 18870, 1),
(1008, 180, 'Nasi Goreng', 2355, 10),
(1008, 181, 'Es Teh', 1546, 10),
(1011, 185, 'cigarette', 19896, 251),
(1011, 186, 'Lighter', 19998, 3),
(1011, 187, 'Masker', 19036, 1),
(1012, 188, 'Smartphone', 18870, 1),
(1012, 189, 'Nasi Goreng', 2355, 10),
(1012, 190, 'Es Teh', 1546, 10),
(999, 216, 'KTA', 1581, 1),
(999, 253, 'Meatball', 19567, 2),
(999, 256, 'Nasi Goreng', 2355, 10),
(999, 257, 'Nasi Goreng', 2355, 10),
(999, 258, 'Es Teh', 1546, 9),
(999, 264, 'Smartphone', 18870, 1),
(999, 265, 'Boombox', 2103, 1),
(999, 266, 'Boombox', 2103, 1),
(1016, 267, 'Smartphone', 18870, 1),
(1016, 268, 'Nasi Goreng', 2355, 10),
(1016, 269, 'Es Teh', 1546, 10),
(1017, 272, 'Nasi Goreng', 2355, 10),
(1017, 273, 'Es Teh', 1546, 8),
(1018, 274, 'Smartphone', 18870, 1),
(1018, 275, 'Nasi Goreng', 2355, 10),
(1018, 276, 'Es Teh', 1546, 10),
(1019, 283, 'Smartphone', 18870, 1),
(1019, 284, 'Nasi Goreng', 2355, 10),
(1011, 293, 'Nasi Goreng', 2355, 10),
(1011, 294, 'Es Teh', 1546, 10),
(1011, 295, 'Flashlight', 18641, 1),
(998, 310, 'Air Mineral', 19570, 1),
(998, 317, 'Food Waste', 2840, 4),
(998, 318, 'Food Waste', 2840, 1),
(1021, 323, 'Smartphone', 18870, 1),
(1021, 324, 'Nasi Goreng', 2355, 10),
(1021, 325, 'Es Teh', 1546, 10),
(1022, 328, 'Smartphone', 18870, 1),
(1022, 329, 'Nasi Goreng', 2355, 10),
(1022, 330, 'Es Teh', 1546, 10),
(1024, 338, 'Smartphone', 18870, 1),
(1024, 339, 'Nasi Goreng', 2355, 10),
(1024, 340, 'Es Teh', 1546, 10),
(1025, 344, 'Smartphone', 18870, 1),
(1025, 345, 'Nasi Goreng', 2355, 10),
(1025, 346, 'Es Teh', 1546, 10),
(1017, 918, 'Food Waste', 2840, 1),
(1019, 920, 'Es Teh', 1546, 10),
(1027, 987, 'Smartphone', 18870, 1),
(1027, 988, 'Nasi Goreng', 2355, 10),
(1027, 989, 'Es Teh', 1546, 10),
(1013, 1022, 'Masker', 19036, 1),
(1013, 1098, 'Coconut Rice', 19567, 3),
(1028, 1109, 'Smartphone', 18870, 1),
(1028, 1110, 'Nasi Goreng', 2355, 10),
(1028, 1111, 'Es Teh', 1546, 10),
(1029, 1266, 'Air Mineral', 19570, 10),
(1029, 1285, 'Pure Oil', 3632, 208),
(1013, 1303, 'Pure Oil', 3632, -8),
(1030, 1312, 'Smartphone', 18870, 1),
(1030, 1313, 'Nasi Goreng', 2355, 10),
(1030, 1314, 'Es Teh', 1546, 10),
(1013, 1331, 'Bottle', 19570, 2),
(1013, 1339, 'Fish Tawar', 1599, -6),
(1013, 1342, 'Pancingan', 18632, 4),
(1013, 1344, 'Air Mineral', 19570, -7),
(1019, 1366, 'Masker', 19036, 1),
(1029, 1381, 'Smartphone', 18870, 1),
(1029, 1382, 'Petrol', 19621, 220),
(1029, 1383, 'Dirty Stone', 3930, 21),
(1029, 1385, 'Kayu', 19793, 1),
(1013, 1388, 'Food Waste', 2840, 5),
(1013, 1400, 'Smartphone', 18870, 1),
(1029, 1405, 'Nasi Goreng', 2355, 12),
(1013, 1407, 'Choco Drink', 1667, 24),
(1013, 1408, 'Nasi Goreng', 2355, 25),
(1013, 1409, 'Nasi Goreng', 2355, 23),
(1029, 1411, 'Lighter', 19998, 1),
(1029, 1419, 'Material', 19843, 17),
(1029, 1420, 'Food Waste', 2840, 7),
(1029, 1431, 'Masker', 19036, 1),
(1029, 1433, 'Raw Milk', 19570, 19),
(1029, 1434, 'Raw Milk', 19570, 19),
(1031, 1435, 'Smartphone', 18870, 1),
(1031, 1436, 'Nasi Goreng', 2355, 10),
(1031, 1437, 'Es Teh', 1546, 10),
(1032, 1438, 'Smartphone', 18870, 1),
(1032, 1439, 'Nasi Goreng', 2355, 10),
(1032, 1440, 'Es Teh', 1546, 10),
(1033, 1441, 'Smartphone', 18870, 1),
(1033, 1450, 'Nasi Goreng', 2355, 10),
(1033, 1451, 'Es Teh', 1546, 10),
(1034, 1453, 'Nasi Goreng', 2355, 10),
(1034, 1454, 'Es Teh', 1546, 10),
(998, 1456, 'Umpan', 1603, 97),
(998, 1457, 'Fish Tawar', 1599, 140817153),
(998, 1458, 'Penyu', 1609, 2),
(998, 1462, 'Petrol', 19621, 6),
(998, 1463, 'Raw Milk', 19570, 2),
(998, 1464, 'Dirty Stone', 3930, 25),
(998, 1492, 'Coconut Rice', 19567, 1),
(998, 1494, 'Pancingan', 18632, 5),
(998, 1498, 'Material', 19843, 5),
(998, 1500, 'Boombox', 2103, 1),
(998, 1502, 'Smartphone', 18870, 3),
(998, 1512, 'Kayu', 19793, 2),
(998, 1513, 'Vape', 19823, 3),
(1038, 1517, 'Iced Tea', 1546, 7),
(1039, 1518, 'Smartphone', 18870, 1),
(1039, 1519, 'Fried Rice', 2355, 10),
(1039, 1520, 'Iced Tea', 1546, 10),
(1040, 1522, 'Fried Rice', 2355, 10),
(1040, 1523, 'Iced Tea', 1546, 10),
(1040, 1524, 'Smartphone', 18870, 1),
(1040, 1525, 'Smartphone', 18870, 1),
(1041, 1534, 'Radio', 19942, 1),
(1043, 1536, 'Smartphone', 18870, 1),
(1043, 1537, 'Fried Rice', 2355, 10),
(1043, 1538, 'Iced Tea', 1546, 10),
(1042, 1539, 'Smartphone', 18870, 1),
(1042, 1540, 'Fried Rice', 2355, 10),
(1042, 1541, 'Iced Tea', 1546, 10),
(1038, 1542, 'Dirty Stone', 3930, 1),
(1039, 1548, 'Radio', 19942, 1),
(1041, 1549, 'Bottle', 19570, 5),
(1038, 1554, 'Bibit Chili', 2663, 10),
(1038, 1556, 'Masker', 19036, 1),
(1038, 1562, 'Fur', 19517, 4),
(1038, 1564, 'Fried Rice', 2355, 8),
(1038, 1565, 'Air Mineral', 19570, 2),
(1044, 1566, 'Smartphone', 18870, 1),
(1044, 1567, 'Fried Rice', 2355, 10),
(1044, 1568, 'Iced Tea', 1546, 10),
(1046, 1569, 'Smartphone', 18870, 1),
(1046, 1570, 'Fried Rice', 2355, 10),
(1046, 1571, 'Iced Tea', 1546, 10),
(1047, 1572, 'Smartphone', 18870, 1),
(1047, 1573, 'Fried Rice', 2355, 10),
(1047, 1574, 'Iced Tea', 1546, 10),
(1038, 1575, 'Cut Chicken', 2804, 2),
(1038, 1577, 'Food Waste', 2840, 5),
(1038, 1578, 'Coconut Rice', 19567, 2),
(1038, 1579, 'Smartphone', 18870, 1),
(1038, 1580, 'Raw Meat', 2806, 1),
(2, 1584, 'Smartphone', 18870, 1),
(2, 1585, 'Fried Rice', 2355, 10),
(2, 1586, 'Iced Tea', 1546, 10),
(3, 1587, 'Smartphone', 18870, 1),
(3, 1588, 'Fried Rice', 2355, 10),
(3, 1589, 'Iced Tea', 1546, 10),
(1, 1590, 'Smartphone', 18870, 1),
(1, 1591, 'Fried Rice', 2355, 10),
(1, 1592, 'Iced Tea', 1546, 10),
(3, 1593, 'Radio', 19942, 2),
(2, 1594, 'Raw Milk', 19570, 43),
(2, 1595, 'Bottle', 19570, 5),
(3, 1596, 'Raw Milk', 19570, 26),
(2, 1597, 'Processed Milk', 19570, 1),
(2, 1598, 'Live Chicken', 16776, 1),
(3, 1599, 'Live Chicken', 16776, 3),
(2, 1601, 'Fur', 19517, 10),
(3, 1603, 'Fur', 19517, 9),
(3, 1605, 'Packaged Chicken', 2768, 10),
(2, 1609, 'Pure Oil', 3632, 5),
(3, 1610, 'Petrol', 19621, 4);

-- --------------------------------------------------------

--
-- Table structure for table `invoices`
--

CREATE TABLE `invoices` (
  `invoiceID` int(11) NOT NULL,
  `Name` varchar(320) DEFAULT 'N/A',
  `Sender` int(11) DEFAULT -1,
  `Faction` int(11) DEFAULT 0,
  `Cost` int(11) DEFAULT 0,
  `Owner` int(11) DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `label_fivem`
--

CREATE TABLE `label_fivem` (
  `LabelID` int(11) NOT NULL,
  `LabelText` varchar(128) NOT NULL DEFAULT '-',
  `LabelX` float DEFAULT 0,
  `LabelY` float DEFAULT 0,
  `LabelZ` float DEFAULT 0,
  `LabelRX` float DEFAULT 0,
  `LabelRY` float DEFAULT 0,
  `LabelRZ` float DEFAULT 0,
  `LabelInterior` int(11) DEFAULT -1,
  `LabelWorld` int(11) DEFAULT -1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `label_fivem`
--

INSERT INTO `label_fivem` (`LabelID`, `LabelText`, `LabelX`, `LabelY`, `LabelZ`, `LabelRX`, `LabelRY`, `LabelRZ`, `LabelInterior`, `LabelWorld`) VALUES
(0, '{FFC0CB}Garage UMUM', 357.681, -2033.39, 7.83594, 0, 0, 85.0243, 0, 0),
(7, '{FFFF00}GUNAKAN /SV BERBISIK', 1257.86, -1287.49, 1061.15, 0, 0, 2.25854, 0, 0),
(8, '{FFFF00}TONGKRONGAN ORANG SAMBAT', -2125.43, -411.173, 35.3359, 0, 0, 158.042, 0, 0),
(19, '{FFFF00}MAX PETROL 100', 486.406, 1300.94, 10.0656, 0, 0, 180.798, 0, 0),
(20, '{FFFF00}MAX PETROL 100', 490.226, 1294.84, 10.0656, 0, 0, 272.346, 0, 0),
(21, '{FFFF00}MAX GAS 100', 281.762, 1340.88, 11.8371, 0, 0, 94.7752, 0, 0),
(22, '{FFFF00}MAX PUREOIL 100', 485.842, 1534.14, 1.86507, 0, 0, 89.9134, 0, 0),
(25, '{FFFF00}TEMPAT relax', 380.798, -2034.55, 7.83594, 0, 0, 180.071, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `loglogin`
--

CREATE TABLE `loglogin` (
  `no` int(11) NOT NULL,
  `username` varchar(40) NOT NULL DEFAULT 'None',
  `reg_id` int(11) NOT NULL DEFAULT 0,
  `password` varchar(40) NOT NULL DEFAULT 'None',
  `time` varchar(40) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `logpay`
--

CREATE TABLE `logpay` (
  `player` varchar(40) NOT NULL DEFAULT 'None',
  `playerid` int(11) NOT NULL DEFAULT 0,
  `toplayer` varchar(40) NOT NULL DEFAULT 'None',
  `toplayerid` int(11) NOT NULL DEFAULT 0,
  `ammount` int(11) NOT NULL DEFAULT 0,
  `time` bigint(20) NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `lounges_safe`
--

CREATE TABLE `lounges_safe` (
  `id` int(11) NOT NULL DEFAULT 0,
  `ChiliSauce` bigint(20) DEFAULT 0,
  `Rice` bigint(20) DEFAULT 0,
  `Sugar` bigint(20) DEFAULT 0,
  `Salt` bigint(20) DEFAULT 0,
  `Fish` bigint(20) DEFAULT 0,
  `ChickenFillet` bigint(20) DEFAULT 0,
  `ProcessedMilk` bigint(20) DEFAULT 0,
  `MineralWater` bigint(20) DEFAULT 0,
  `FriedRice` bigint(20) DEFAULT 0,
  `Meatball` bigint(20) DEFAULT 0,
  `PecelRice` bigint(20) DEFAULT 0,
  `SpicyPorridge` bigint(20) DEFAULT 0,
  `FreshMilk` bigint(20) DEFAULT 0,
  `IcedTea` bigint(20) DEFAULT 0,
  `Coffee` bigint(20) DEFAULT 0,
  `ChocoDrink` bigint(20) DEFAULT 0,
  `moneypedagang` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `lounges_safe`
--

INSERT INTO `lounges_safe` (`id`, `ChiliSauce`, `Rice`, `Sugar`, `Salt`, `Fish`, `ChickenFillet`, `ProcessedMilk`, `MineralWater`, `FriedRice`, `Meatball`, `PecelRice`, `SpicyPorridge`, `FreshMilk`, `IcedTea`, `Coffee`, `ChocoDrink`, `moneypedagang`) VALUES
(0, 7660, 10257, 10499, 14197, 31153, 34065, 18000, 10330, 4980, 5000, 5000, 5000, 5000, 5000, 5000, 5000, 200000);

-- --------------------------------------------------------

--
-- Table structure for table `market`
--

CREATE TABLE `market` (
  `id` int(11) NOT NULL,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0,
  `type` int(11) DEFAULT 0,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `market`
--

INSERT INTO `market` (`id`, `posx`, `posy`, `posz`, `type`, `interior`, `world`) VALUES
(0, 2725.45, -2443.59, 13.6734, 2, 0, 0),
(1, 2725.33, -2453.58, 13.6724, 3, 0, 0),
(2, 2721.53, -2454.11, 17.1401, 8, 0, 0),
(3, 2721.63, -2445.87, 17.1401, 4, 0, 0),
(4, 2721.66, -2443.37, 17.1401, 9, 0, 0),
(5, 2722.33, -2439.65, 17.1501, 7, 0, 0),
(6, 2725.21, -2439.68, 17.1501, 5, 0, 0),
(7, 2721.56, -2451.83, 17.1401, 1, 0, 0),
(8, 2725.35, -2451.69, 13.6734, 6, 0, 0),
(9, 2725.43, -2445.52, 13.6734, 5, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `newspaper`
--

CREATE TABLE `newspaper` (
  `id` int(11) NOT NULL DEFAULT 0,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0,
  `posrx` float DEFAULT 0,
  `posry` float DEFAULT 0,
  `posrz` float DEFAULT 0,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `objects`
--

CREATE TABLE `objects` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT NULL,
  `ObjectX` float DEFAULT NULL,
  `ObjectY` float DEFAULT NULL,
  `ObjectZ` float DEFAULT NULL,
  `ObjectRX` float DEFAULT NULL,
  `ObjectRY` float DEFAULT NULL,
  `ObjectRZ` float DEFAULT NULL,
  `ObjectInterior` int(11) DEFAULT 0,
  `ObjectWorld` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `objecttext`
--

CREATE TABLE `objecttext` (
  `ID` int(11) NOT NULL,
  `Text` varchar(128) NOT NULL DEFAULT 'Text',
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `posRX` float DEFAULT 0,
  `posRY` float DEFAULT 0,
  `posRZ` float DEFAULT 0,
  `Vw` int(11) DEFAULT 0,
  `Int` int(11) DEFAULT 0,
  `FontColor` int(11) DEFAULT -1,
  `BackColor` int(11) DEFAULT -1,
  `FontSize` int(11) DEFAULT 100,
  `FontNames` varchar(24) NOT NULL DEFAULT 'Arial',
  `Model` int(11) DEFAULT 18244
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `online_players`
--

CREATE TABLE `online_players` (
  `id` int(11) NOT NULL,
  `name` varchar(32) NOT NULL,
  `level` int(11) NOT NULL,
  `ping` int(11) NOT NULL,
  `device` varchar(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `playerlogs`
--

CREATE TABLE `playerlogs` (
  `Name` varchar(50) DEFAULT NULL,
  `UCP` varchar(50) DEFAULT NULL,
  `Activity` varchar(320) DEFAULT NULL,
  `Value` int(11) DEFAULT 0,
  `Time` varchar(320) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `playerucp`
--

CREATE TABLE `playerucp` (
  `ID` int(11) NOT NULL,
  `ucp` varchar(22) DEFAULT NULL,
  `verifycode` int(11) DEFAULT 0,
  `DiscordID` varchar(50) DEFAULT '',
  `password` varchar(64) DEFAULT '',
  `salt` varchar(16) DEFAULT '',
  `extrac` int(11) DEFAULT 0,
  `reedem` int(11) DEFAULT 0,
  `char_slots` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `playerucp`
--

INSERT INTO `playerucp` (`ID`, `ucp`, `verifycode`, `DiscordID`, `password`, `salt`, `extrac`, `reedem`, `char_slots`) VALUES
(1, 'Agent', 80173, '844446272273383425', '3EC3F41714535A79935F89378EB568391012871BC64A71FF8C4E3C017913A6C9', 'k9(:Ox,Zn*s:UPHz', 0, 0, 2),
(2, 'IKKA', 11194, '842943814251053097', 'E1D325F3724D115A22D481DEEDC515C4885A4D1F1CBA2C8E8D58F8742AD92EA9', '~N\"g{!rZAyTUG:Yp', 0, 0, 1),
(3, 'PHYNIX', 43040, '1140970676379983973', '0E0E38E3687070F03419C18E5DA847A39A3B644198A1FE380391341D1F3EE9AA', '&3i1:.Iw#=lhi9\\0', 0, 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `player_bans`
--

CREATE TABLE `player_bans` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(24) DEFAULT 'None',
  `ip` varchar(24) DEFAULT 'None',
  `longip` int(11) DEFAULT 0,
  `ban_expire` bigint(20) DEFAULT 0,
  `ban_date` bigint(20) DEFAULT 0,
  `last_activity_timestamp` bigint(20) DEFAULT 0,
  `admin` varchar(40) DEFAULT 'Server',
  `reason` varchar(128) DEFAULT 'None'
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_characters`
--

CREATE TABLE `player_characters` (
  `pID` int(10) UNSIGNED NOT NULL,
  `Char_RegisterDate` varchar(30) DEFAULT '',
  `Char_LastLogin` varchar(30) DEFAULT '',
  `Char_Name` varchar(24) DEFAULT '',
  `Char_AdminName` varchar(24) DEFAULT 'None',
  `Char_AdminRankName` varchar(64) DEFAULT 'NULL',
  `Char_AdminPoint` int(11) UNSIGNED DEFAULT 0,
  `Char_IP` varchar(24) DEFAULT '',
  `Char_OnlineTimer` int(10) UNSIGNED DEFAULT 0,
  `Char_TheStars` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_TheStarsTime` bigint(20) UNSIGNED DEFAULT 0,
  `Char_Admin` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_AdminToggle` tinyint(3) UNSIGNED DEFAULT 1,
  `Char_Spy` int(11) UNSIGNED DEFAULT 0,
  `Char_Level` int(10) UNSIGNED DEFAULT 1,
  `Char_LevelUp` int(10) UNSIGNED DEFAULT 0,
  `Char_Vip` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_VipTime` bigint(20) UNSIGNED DEFAULT 0,
  `Char_VipName` varchar(256) DEFAULT '-',
  `Char_SP` int(11) DEFAULT 0,
  `Char_Money` int(11) DEFAULT 0,
  `Char_RedMoney` int(11) DEFAULT 0,
  `Char_BankMoney` int(11) DEFAULT 0,
  `Char_Gopay` int(11) DEFAULT 0,
  `Char_BankRek` mediumint(8) UNSIGNED DEFAULT 0,
  `Char_BankPin` int(10) UNSIGNED DEFAULT 0,
  `Char_PhoneNum` varchar(50) DEFAULT '-',
  `Char_PhoneOff` int(11) DEFAULT 1,
  `Char_PhoneBattery` int(11) DEFAULT 100,
  `Char_Hours` int(10) UNSIGNED DEFAULT 0,
  `Char_Minutes` int(10) UNSIGNED DEFAULT 0,
  `Char_Seconds` int(10) UNSIGNED DEFAULT 0,
  `Char_Payday` int(10) UNSIGNED DEFAULT 0,
  `Char_Skin` smallint(5) UNSIGNED DEFAULT 0,
  `Char_Gender` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_Age` varchar(30) DEFAULT '',
  `Char_Origin` varchar(128) DEFAULT 'None',
  `Char_BodyHeight` mediumint(9) DEFAULT 0,
  `Char_BodyWeight` mediumint(9) DEFAULT 0,
  `Char_InDoor` mediumint(9) DEFAULT -1,
  `Char_InHouse` mediumint(9) DEFAULT -1,
  `Char_InRusun` mediumint(9) DEFAULT -1,
  `Char_InBiz` mediumint(9) DEFAULT -1,
  `Char_InFamily` mediumint(9) DEFAULT -1,
  `Char_PosX` float DEFAULT 0,
  `Char_PosY` float DEFAULT 0,
  `Char_PosZ` float DEFAULT 0,
  `Char_PosA` float DEFAULT 0,
  `Char_IntID` int(10) UNSIGNED DEFAULT 0,
  `Char_WID` int(10) UNSIGNED DEFAULT 0,
  `Char_Health` float DEFAULT 100,
  `Char_Armour` float DEFAULT 0,
  `Char_Hunger` int(11) DEFAULT 100,
  `Char_Thirst` int(11) DEFAULT 100,
  `Char_Stress` int(11) DEFAULT 100,
  `Char_KnockDown` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_KnockTime` int(11) DEFAULT 0,
  `Char_Faction` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_FactionRank` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_Family` tinyint(4) DEFAULT -1,
  `Char_FamilyRank` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_Jail` int(10) UNSIGNED DEFAULT 0,
  `Char_JailTime` int(10) UNSIGNED DEFAULT 0,
  `Char_JailReason` varchar(126) DEFAULT 'None',
  `Char_JailBy` varchar(64) DEFAULT 'Server',
  `Char_Arrest` int(11) DEFAULT 0,
  `Char_ArrestTime` int(10) DEFAULT 0,
  `Char_Uniform` int(11) DEFAULT 0,
  `Char_UsingUniform` int(11) DEFAULT 0,
  `Char_AskTime` int(10) UNSIGNED DEFAULT 0,
  `Char_Warn` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_Job` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_JobExitTime` int(10) UNSIGNED DEFAULT 0,
  `Char_MowerTime` int(10) UNSIGNED DEFAULT 0,
  `Char_Helmet` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_TogPM` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_TogGlobal` tinyint(3) UNSIGNED DEFAULT 1,
  `Char_Render` float UNSIGNED DEFAULT 0,
  `Char_RenderValue` int(10) UNSIGNED DEFAULT 0,
  `Char_XmasGift` bigint(20) UNSIGNED DEFAULT 0,
  `Char_SKWB` int(10) UNSIGNED DEFAULT 0,
  `Char_SKWBTime` bigint(20) UNSIGNED DEFAULT 0,
  `Char_CallRingtone` varchar(128) DEFAULT 'None',
  `Char_NotifStyle` tinyint(4) DEFAULT 1,
  `Char_AirplaneMode` tinyint(4) DEFAULT 1,
  `Char_HUDMode` tinyint(4) DEFAULT 1,
  `Char_HudColor` int(11) DEFAULT -92245249,
  `Char_UrineTime` bigint(20) DEFAULT 0,
  `Char_Online` tinyint(4) DEFAULT 0,
  `Char_VotePilkada` tinyint(4) DEFAULT 0,
  `Char_Boombox` tinyint(4) DEFAULT 0,
  `Char_Streamer` tinyint(4) DEFAULT NULL,
  `Gun1` int(10) UNSIGNED DEFAULT 0,
  `Gun2` int(10) UNSIGNED DEFAULT 0,
  `Gun3` int(10) UNSIGNED DEFAULT 0,
  `Gun4` int(10) UNSIGNED DEFAULT 0,
  `Gun5` int(10) UNSIGNED DEFAULT 0,
  `Gun6` int(10) UNSIGNED DEFAULT 0,
  `Gun7` int(10) UNSIGNED DEFAULT 0,
  `Gun8` int(10) UNSIGNED DEFAULT 0,
  `Gun9` int(10) UNSIGNED DEFAULT 0,
  `Gun10` int(10) UNSIGNED DEFAULT 0,
  `Gun11` int(10) UNSIGNED DEFAULT 0,
  `Gun12` int(10) UNSIGNED DEFAULT 0,
  `Gun13` int(10) UNSIGNED DEFAULT 0,
  `Ammo1` int(10) UNSIGNED DEFAULT 0,
  `Ammo2` int(10) UNSIGNED DEFAULT 0,
  `Ammo3` int(10) UNSIGNED DEFAULT 0,
  `Ammo4` int(10) UNSIGNED DEFAULT 0,
  `Ammo5` int(10) UNSIGNED DEFAULT 0,
  `Ammo6` int(10) UNSIGNED DEFAULT 0,
  `Ammo7` int(10) UNSIGNED DEFAULT 0,
  `Ammo8` int(10) UNSIGNED DEFAULT 0,
  `Ammo9` int(10) UNSIGNED DEFAULT 0,
  `Ammo10` int(10) UNSIGNED DEFAULT 0,
  `Ammo11` int(10) UNSIGNED DEFAULT 0,
  `Ammo12` int(10) UNSIGNED DEFAULT 0,
  `Ammo13` int(10) UNSIGNED DEFAULT 0,
  `Char_Head` int(11) DEFAULT 0,
  `Char_Stomach` int(11) DEFAULT 0,
  `Char_LeftArm` int(11) DEFAULT 0,
  `Char_RightArm` int(11) DEFAULT 0,
  `Char_LeftFoot` int(11) DEFAULT 0,
  `Char_RightFoot` int(11) DEFAULT 0,
  `Char_DCTime` bigint(20) DEFAULT 0,
  `Char_BackpackWeight` float(20,3) DEFAULT 0.000,
  `Char_HaswarehouseID` int(11) DEFAULT -1,
  `Char_HasRusunID` int(11) DEFAULT -1,
  `Char_warehouseRentTime` bigint(20) UNSIGNED DEFAULT 0,
  `Char_MaskID` int(11) DEFAULT 0,
  `Char_OnDuty` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_DutyPD` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_DutyPemerintah` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_DutyEms` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_DutyTrans` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_DutyPedagang` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_DutyBengkel` tinyint(3) UNSIGNED DEFAULT 0,
  `Char_SimA` int(11) DEFAULT 0,
  `Char_SimATime` bigint(20) DEFAULT 0,
  `Char_SimB` int(11) DEFAULT 0,
  `Char_SimBTime` bigint(20) DEFAULT 0,
  `Char_SimC` int(11) DEFAULT 0,
  `Char_SimCTime` bigint(20) DEFAULT 0,
  `Char_WeaponLic` int(11) DEFAULT 0,
  `Char_WeaponLicTime` bigint(20) DEFAULT 0,
  `Char_HuntingLic` int(11) DEFAULT 0,
  `Char_HuntingLicTime` bigint(20) DEFAULT 0,
  `Char_Earphone` int(11) DEFAULT 0,
  `Char_Radio` int(11) DEFAULT 0,
  `Char_Ktp` tinyint(4) DEFAULT 0,
  `Char_KtpTime` int(11) DEFAULT 0,
  `Char_DownloadWhatsapp` tinyint(4) DEFAULT 0,
  `Char_DownloadGojek` tinyint(4) DEFAULT 0,
  `Char_DownloadSpotify` tinyint(4) DEFAULT 0,
  `Char_DownloadTwitter` tinyint(4) DEFAULT 0,
  `Char_Kompensasi` int(11) DEFAULT 0,
  `Char_AdminHide` int(11) DEFAULT 0,
  `Char_RusunStorage` float DEFAULT 0,
  `Char_warehouseStorage` float DEFAULT 0,
  `Char_OwnedHouse` int(11) DEFAULT -1,
  `Char_FriendHouse` int(11) DEFAULT -1,
  `Char_TogAutoEngine` int(11) DEFAULT 0,
  `Char_SKS` int(11) DEFAULT 0,
  `Char_SKSTime` bigint(20) UNSIGNED DEFAULT 0,
  `Char_SKSNameDoc` varchar(128) DEFAULT 'None',
  `Char_SKSRankDoc` varchar(128) DEFAULT 'None',
  `Char_SKSReason` varchar(128) DEFAULT 'None',
  `Char_SKCK` int(11) DEFAULT 0,
  `Char_SKCKTime` bigint(20) DEFAULT 0,
  `Char_SKCKNamePol` varchar(128) DEFAULT 'None',
  `Char_SKCKRankPol` varchar(128) DEFAULT 'None',
  `Char_SKCKReason` varchar(128) DEFAULT 'None',
  `Char_BPJS` int(11) DEFAULT 0,
  `Char_BPJSTime` bigint(20) DEFAULT 0,
  `Char_BPJSLevel` varchar(128) DEFAULT 'None',
  `Char_Twitter` int(12) DEFAULT 0,
  `Char_TwitterName` varchar(128) DEFAULT 'None',
  `Char_TwitterPassword` varchar(128) DEFAULT '',
  `Char_DelayTrashmaster` int(11) DEFAULT 0,
  `Char_SweeperDelay` int(11) DEFAULT 0,
  `Char_DeliveryDelay` int(11) DEFAULT 0,
  `Char_ForkliftDelay` int(11) DEFAULT 0,
  `Char_BusDelay` int(11) DEFAULT 0,
  `Char_UCP` varchar(22) DEFAULT NULL,
  `Char_Citizen` int(11) DEFAULT 0,
  `Char_CitizenTimer` int(11) DEFAULT 0,
  `Char_ClaimSP` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `player_characters`
--

INSERT INTO `player_characters` (`pID`, `Char_RegisterDate`, `Char_LastLogin`, `Char_Name`, `Char_AdminName`, `Char_AdminRankName`, `Char_AdminPoint`, `Char_IP`, `Char_OnlineTimer`, `Char_TheStars`, `Char_TheStarsTime`, `Char_Admin`, `Char_AdminToggle`, `Char_Spy`, `Char_Level`, `Char_LevelUp`, `Char_Vip`, `Char_VipTime`, `Char_VipName`, `Char_SP`, `Char_Money`, `Char_RedMoney`, `Char_BankMoney`, `Char_Gopay`, `Char_BankRek`, `Char_BankPin`, `Char_PhoneNum`, `Char_PhoneOff`, `Char_PhoneBattery`, `Char_Hours`, `Char_Minutes`, `Char_Seconds`, `Char_Payday`, `Char_Skin`, `Char_Gender`, `Char_Age`, `Char_Origin`, `Char_BodyHeight`, `Char_BodyWeight`, `Char_InDoor`, `Char_InHouse`, `Char_InRusun`, `Char_InBiz`, `Char_InFamily`, `Char_PosX`, `Char_PosY`, `Char_PosZ`, `Char_PosA`, `Char_IntID`, `Char_WID`, `Char_Health`, `Char_Armour`, `Char_Hunger`, `Char_Thirst`, `Char_Stress`, `Char_KnockDown`, `Char_KnockTime`, `Char_Faction`, `Char_FactionRank`, `Char_Family`, `Char_FamilyRank`, `Char_Jail`, `Char_JailTime`, `Char_JailReason`, `Char_JailBy`, `Char_Arrest`, `Char_ArrestTime`, `Char_Uniform`, `Char_UsingUniform`, `Char_AskTime`, `Char_Warn`, `Char_Job`, `Char_JobExitTime`, `Char_MowerTime`, `Char_Helmet`, `Char_TogPM`, `Char_TogGlobal`, `Char_Render`, `Char_RenderValue`, `Char_XmasGift`, `Char_SKWB`, `Char_SKWBTime`, `Char_CallRingtone`, `Char_NotifStyle`, `Char_AirplaneMode`, `Char_HUDMode`, `Char_HudColor`, `Char_UrineTime`, `Char_Online`, `Char_VotePilkada`, `Char_Boombox`, `Char_Streamer`, `Gun1`, `Gun2`, `Gun3`, `Gun4`, `Gun5`, `Gun6`, `Gun7`, `Gun8`, `Gun9`, `Gun10`, `Gun11`, `Gun12`, `Gun13`, `Ammo1`, `Ammo2`, `Ammo3`, `Ammo4`, `Ammo5`, `Ammo6`, `Ammo7`, `Ammo8`, `Ammo9`, `Ammo10`, `Ammo11`, `Ammo12`, `Ammo13`, `Char_Head`, `Char_Stomach`, `Char_LeftArm`, `Char_RightArm`, `Char_LeftFoot`, `Char_RightFoot`, `Char_DCTime`, `Char_BackpackWeight`, `Char_HaswarehouseID`, `Char_HasRusunID`, `Char_warehouseRentTime`, `Char_MaskID`, `Char_OnDuty`, `Char_DutyPD`, `Char_DutyPemerintah`, `Char_DutyEms`, `Char_DutyTrans`, `Char_DutyPedagang`, `Char_DutyBengkel`, `Char_SimA`, `Char_SimATime`, `Char_SimB`, `Char_SimBTime`, `Char_SimC`, `Char_SimCTime`, `Char_WeaponLic`, `Char_WeaponLicTime`, `Char_HuntingLic`, `Char_HuntingLicTime`, `Char_Earphone`, `Char_Radio`, `Char_Ktp`, `Char_KtpTime`, `Char_DownloadWhatsapp`, `Char_DownloadGojek`, `Char_DownloadSpotify`, `Char_DownloadTwitter`, `Char_Kompensasi`, `Char_AdminHide`, `Char_RusunStorage`, `Char_warehouseStorage`, `Char_OwnedHouse`, `Char_FriendHouse`, `Char_TogAutoEngine`, `Char_SKS`, `Char_SKSTime`, `Char_SKSNameDoc`, `Char_SKSRankDoc`, `Char_SKSReason`, `Char_SKCK`, `Char_SKCKTime`, `Char_SKCKNamePol`, `Char_SKCKRankPol`, `Char_SKCKReason`, `Char_BPJS`, `Char_BPJSTime`, `Char_BPJSLevel`, `Char_Twitter`, `Char_TwitterName`, `Char_TwitterPassword`, `Char_DelayTrashmaster`, `Char_SweeperDelay`, `Char_DeliveryDelay`, `Char_ForkliftDelay`, `Char_BusDelay`, `Char_UCP`, `Char_Citizen`, `Char_CitizenTimer`, `Char_ClaimSP`) VALUES
(1, '2026-01-25 20:33:16', '2026-01-27 18:15:19', 'Agent_Ken', 'Agent', 'NULL', 0, '103.104.44.51', 582, 0, 0, 7, 1, 0, 1, 1, 0, 0, '', 1, 96000, 0, 2000, 0, 792476, 0, '081211065852', 1, 100, 0, 0, 0, 0, 59, 1, '08/05/2000', 'Indian', 160, 64, -1, -1, -1, -1, -1, 1327.42, -1379.82, 14.2566, 268.983, 0, 0, 95, 0, 95, 95, 100, 0, 0, 0, 0, -1, 0, 0, 0, '', '', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 2, 1000, 0, 1, 1769974396, '', 1, 0, 1, -92245249, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1769537719, 0.450, -1, -1, 0, 61623, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 1, 0, 0, 'N/A', 'N/A', 'N/A', 0, 0, 'N/A', 'N/A', '', 0, 0, 'N/A', 0, '', '', 0, 0, 0, 0, 0, 'Agent', 1, 2649, 0),
(2, '2026-01-27 17:23:19', '2026-01-27 20:25:26', 'Idk_See', 'IKKA', 'NULL', 3, '255.255.255.255', 2944, 0, 0, 7, 1, 0, 20, 284, 0, 0, '', 1, 6305, 0, 2200, 0, 612987, 0, '081283672668', 1, 100, 0, 0, 0, 0, 59, 1, '08/10/2000', 'ind', 176, 78, -1, -1, -1, -1, -1, 1647.41, -1327.52, 17.7373, 336.043, 0, 0, 159, 0, 60, 60, 100, 1, 1797, 1, 14, -1, 0, 0, 0, '', '', 0, 0, 305, 1, 0, 0, 10, 0, 0, 0, 1, 1, 2, 1000, 0, 1, 1770135799, '', 1, 0, 1, -92245249, 0, 0, 0, 0, NULL, 0, 0, 24, 0, 0, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 96, 0, 0, 499, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1769541296, 3.120, -1, -1, 0, 66397, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 1, 0, 0, 'N/A', 'N/A', 'N/A', 0, 0, 'N/A', 'N/A', '', 0, 0, 'N/A', 0, '', '', 0, 0, 0, 0, 0, 'IKKA', 0, -4548, 0),
(3, '2026-01-27 17:39:21', '2026-01-27 20:27:53', 'Phynix_Henrik', 'PHYNIX', 'NULL', 0, '103.149.158.7', 2506, 0, 0, 7, 1, 0, 2, 174, 0, 0, '', 1, 9938720, 0, 2200, 0, 631161, 0, '081233977108', 1, 100, 0, 0, 0, 0, 2, 1, '07/09/2004', 'USA', 173, 60, -1, -1, -1, -1, -1, 2218.19, -1867.41, 13.6828, 0, 0, 0, 100, 0, 45, 45, 100, 0, 0, 0, 0, -1, 0, 0, 0, '', '', 0, 0, 16, 0, 0, 0, 10, 0, 0, 0, 1, 1, 2, 1000, 0, 1, 1770136761, '', 1, 0, 1, -92245249, 0, 0, 0, 0, NULL, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1769542420, 3.310, -1, -1, 0, 20113, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, -1, 1, 0, 0, 'N/A', 'N/A', 'N/A', 0, 0, 'N/A', 'N/A', '', 0, 0, 'N/A', 0, '', '', 0, 0, 0, 0, 0, 'PHYNIX', 0, -7022, 0);

-- --------------------------------------------------------

--
-- Table structure for table `player_factionvehicle`
--

CREATE TABLE `player_factionvehicle` (
  `vID` int(11) NOT NULL,
  `PFVeh_OwnerID` int(11) DEFAULT -1,
  `PFVeh_ModelID` int(11) DEFAULT 0,
  `PFVeh_PosX` float DEFAULT 0,
  `PFVeh_PosY` float DEFAULT 0,
  `PFVeh_PosZ` float DEFAULT 0,
  `PFVeh_PosA` float DEFAULT 0,
  `PFVeh_Health` float DEFAULT 0,
  `PFVeh_Fuel` int(11) DEFAULT 0,
  `PFVeh_Interior` int(11) DEFAULT 0,
  `PFVeh_World` int(11) DEFAULT 0,
  `PFVeh_Damage0` int(11) DEFAULT 0,
  `PFVeh_Damage1` int(11) DEFAULT 0,
  `PFVeh_Damage2` int(11) DEFAULT 0,
  `PFVeh_Damage3` int(11) DEFAULT 0,
  `PFVeh_Color1` int(11) DEFAULT 0,
  `PFVeh_Color2` int(11) DEFAULT 0,
  `PFVeh_Faction` int(11) DEFAULT 0,
  `PFVeh_DCTime` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_flatstorage`
--

CREATE TABLE `player_flatstorage` (
  `ID` int(11) DEFAULT 0,
  `rsItemID` int(11) NOT NULL,
  `rsItemName` varchar(32) DEFAULT NULL,
  `rsItemModel` int(11) DEFAULT 0,
  `rsItemQuantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_housestorage`
--

CREATE TABLE `player_housestorage` (
  `ID` int(11) DEFAULT 0,
  `hsItemID` int(11) NOT NULL,
  `hsItemName` varchar(32) DEFAULT NULL,
  `hsItemModel` int(11) DEFAULT 0,
  `hsItemQuantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_inventory`
--

CREATE TABLE `player_inventory` (
  `ID` int(11) DEFAULT 0,
  `itemID` int(11) NOT NULL,
  `itemName` varchar(32) DEFAULT NULL,
  `itemModel` int(11) DEFAULT 0,
  `itemQuantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `player_vehicles`
--

CREATE TABLE `player_vehicles` (
  `id` int(10) UNSIGNED NOT NULL,
  `PVeh_OwnerID` int(11) DEFAULT -1,
  `PVeh_ModelID` int(11) DEFAULT 0,
  `PVeh_Color1` int(11) DEFAULT 0,
  `PVeh_Color2` int(11) DEFAULT 0,
  `PVeh_Paintjob` int(11) DEFAULT -1,
  `PVeh_Neon` int(11) DEFAULT 0,
  `PVeh_Locked` int(11) DEFAULT 0,
  `PVeh_Plate` varchar(50) NOT NULL DEFAULT 'None',
  `PVeh_PlateTime` bigint(20) DEFAULT 0,
  `PVeh_PlateOwned` int(11) DEFAULT 0,
  `PVeh_Price` int(11) DEFAULT 200000,
  `PVeh_Health` float DEFAULT 1000,
  `PVeh_Fuel` int(11) DEFAULT 100,
  `PVeh_PosX` float DEFAULT 0,
  `PVeh_PosY` float DEFAULT 0,
  `PVeh_PosZ` float DEFAULT 0,
  `PVeh_PosA` float DEFAULT 0,
  `PVeh_Interior` int(11) DEFAULT 0,
  `PVeh_World` int(11) DEFAULT 0,
  `PVeh_Damage0` int(11) DEFAULT 0,
  `PVeh_Damage1` int(11) DEFAULT 0,
  `PVeh_Damage2` int(11) DEFAULT 0,
  `PVeh_Damage3` int(11) DEFAULT 0,
  `PVeh_Mod0` int(11) DEFAULT 0,
  `PVeh_Mod1` int(11) DEFAULT 0,
  `PVeh_Mod2` int(11) DEFAULT 0,
  `PVeh_Mod3` int(11) DEFAULT 0,
  `PVeh_Mod4` int(11) DEFAULT 0,
  `PVeh_Mod5` int(11) DEFAULT 0,
  `PVeh_Mod6` int(11) DEFAULT 0,
  `PVeh_Mod7` int(11) DEFAULT 0,
  `PVeh_Mod8` int(11) DEFAULT 0,
  `PVeh_Mod9` int(11) DEFAULT 0,
  `PVeh_Mod10` int(11) DEFAULT 0,
  `PVeh_Mod11` int(11) DEFAULT 0,
  `PVeh_Mod12` int(11) DEFAULT 0,
  `PVeh_Mod13` int(11) DEFAULT 0,
  `PVeh_Mod14` int(11) DEFAULT 0,
  `PVeh_Mod15` int(11) DEFAULT 0,
  `PVeh_Mod16` int(11) DEFAULT 0,
  `PVeh_LockTire` int(11) DEFAULT 0,
  `PVeh_EngineUpgrade` int(11) DEFAULT 0,
  `PVeh_BodyUpgrade` int(11) DEFAULT 0,
  `PVeh_BodyRepair` float DEFAULT 0,
  `PVeh_Weapon1` int(11) DEFAULT 0,
  `PVeh_Weapon2` int(11) DEFAULT 0,
  `PVeh_Weapon3` int(11) DEFAULT 0,
  `PVeh_Ammo1` int(11) DEFAULT 0,
  `PVeh_Ammo2` int(11) DEFAULT 0,
  `PVeh_Ammo3` int(11) DEFAULT 0,
  `PVeh_Rental` int(11) DEFAULT -1,
  `PVeh_RentTime` bigint(20) DEFAULT 0,
  `PVeh_Parked` int(11) DEFAULT -1,
  `PVeh_Broken` tinyint(1) DEFAULT 0,
  `PVeh_Insuranced` int(11) DEFAULT 0,
  `PVeh_Faction` int(11) DEFAULT 0,
  `PVeh_Donation` int(11) DEFAULT 0,
  `PVeh_DCTime` bigint(20) DEFAULT 0,
  `PVeh_Impounded` int(11) DEFAULT 0,
  `PVeh_ImpoundedTime` bigint(20) DEFAULT 0,
  `PVeh_ImpoundedPrice` int(11) DEFAULT 0,
  `PVeh_ImpoundedReason` varchar(128) DEFAULT '-',
  `PVeh_Housed` int(11) DEFAULT -1,
  `PVeh_Helipad` int(11) DEFAULT -1,
  `PVeh_Families` int(11) DEFAULT -1,
  `PVeh_FactionGarage` int(11) DEFAULT -1,
  `PVeh_Capacity` float DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `player_vehicles`
--

INSERT INTO `player_vehicles` (`id`, `PVeh_OwnerID`, `PVeh_ModelID`, `PVeh_Color1`, `PVeh_Color2`, `PVeh_Paintjob`, `PVeh_Neon`, `PVeh_Locked`, `PVeh_Plate`, `PVeh_PlateTime`, `PVeh_PlateOwned`, `PVeh_Price`, `PVeh_Health`, `PVeh_Fuel`, `PVeh_PosX`, `PVeh_PosY`, `PVeh_PosZ`, `PVeh_PosA`, `PVeh_Interior`, `PVeh_World`, `PVeh_Damage0`, `PVeh_Damage1`, `PVeh_Damage2`, `PVeh_Damage3`, `PVeh_Mod0`, `PVeh_Mod1`, `PVeh_Mod2`, `PVeh_Mod3`, `PVeh_Mod4`, `PVeh_Mod5`, `PVeh_Mod6`, `PVeh_Mod7`, `PVeh_Mod8`, `PVeh_Mod9`, `PVeh_Mod10`, `PVeh_Mod11`, `PVeh_Mod12`, `PVeh_Mod13`, `PVeh_Mod14`, `PVeh_Mod15`, `PVeh_Mod16`, `PVeh_LockTire`, `PVeh_EngineUpgrade`, `PVeh_BodyUpgrade`, `PVeh_BodyRepair`, `PVeh_Weapon1`, `PVeh_Weapon2`, `PVeh_Weapon3`, `PVeh_Ammo1`, `PVeh_Ammo2`, `PVeh_Ammo3`, `PVeh_Rental`, `PVeh_RentTime`, `PVeh_Parked`, `PVeh_Broken`, `PVeh_Insuranced`, `PVeh_Faction`, `PVeh_Donation`, `PVeh_DCTime`, `PVeh_Impounded`, `PVeh_ImpoundedTime`, `PVeh_ImpoundedPrice`, `PVeh_ImpoundedReason`, `PVeh_Housed`, `PVeh_Helipad`, `PVeh_Families`, `PVeh_FactionGarage`, `PVeh_Capacity`) VALUES
(1, 1, 468, 1, 1, -1, 0, 0, '-', 0, 0, 10000, 783.512, 61, 1327.42, -1379.82, 13.3566, 12.8154, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, 1, 0, 0, 1769537719, 0, 0, 0, '', -1, -1, -1, -1, 0),
(2, 2, 468, 1, 1, -1, 0, 0, '-', 0, 0, 10000, 942.423, 95, 1290.89, -1398.97, 12.8187, 191.818, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, 1, 0, 0, 1769545526, 0, 0, 0, '', -1, -1, -1, -1, 0),
(3, 3, 468, 1, 1, -1, 0, 0, '-', 0, 0, 10000, 630.219, 68, 244.945, 1135.26, 10.9263, 20.7526, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, 0, 0, 0, 1769545673, 0, 0, 0, '', -1, -1, -1, -1, 0),
(4, 1, 468, 1, 1, -1, 0, 0, '-', 0, 0, 10000, 1000, 100, 1664.36, -2286.33, -1.50641, 10.6895, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, 0, 0, 0, 1769537719, 0, 0, 0, '', -1, -1, -1, -1, 0),
(5, 2, 497, 36, 36, -1, 0, 0, '-', 0, 0, 15000, 0, 98, 1647.37, -1327.92, 17.6494, 82.1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, -1, 0, -1, 0, 0, 1, 0, 1769545526, 0, 0, 0, '', -1, -1, -1, -1, 0);

-- --------------------------------------------------------

--
-- Table structure for table `police_locker`
--

CREATE TABLE `police_locker` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `police_safe`
--

CREATE TABLE `police_safe` (
  `id` int(11) DEFAULT 0,
  `sapdmoney` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `police_safe`
--

INSERT INTO `police_safe` (`id`, `sapdmoney`) VALUES
(0, 151205),
(0, 151205);

-- --------------------------------------------------------

--
-- Table structure for table `poll`
--

CREATE TABLE `poll` (
  `id` int(11) NOT NULL DEFAULT 0,
  `posx` float DEFAULT 0,
  `posy` float DEFAULT 0,
  `posz` float DEFAULT 0,
  `interior` int(11) DEFAULT 0,
  `world` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `public_garage`
--

CREATE TABLE `public_garage` (
  `pgID` int(11) NOT NULL,
  `pgName` varchar(64) DEFAULT 'N/A',
  `pgPosX` float DEFAULT 0,
  `pgPosY` float DEFAULT 0,
  `pgPosZ` float DEFAULT 0,
  `pgSpawnX` float DEFAULT 0,
  `pgSpawnY` float DEFAULT 0,
  `pgSpawnZ` float DEFAULT 0,
  `pgSpawnA` float DEFAULT 0,
  `pgInterior` int(11) NOT NULL DEFAULT 0,
  `pgWorld` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `public_garage`
--

INSERT INTO `public_garage` (`pgID`, `pgName`, `pgPosX`, `pgPosY`, `pgPosZ`, `pgSpawnX`, `pgSpawnY`, `pgSpawnZ`, `pgSpawnA`, `pgInterior`, `pgWorld`) VALUES
(0, 'Carnival Garage', 363.089, -2026.15, 7.83594, 372.891, -2023.13, 7.67188, 358.397, 0, 0),
(1, 'Market Garage', 2724.88, -2465.22, 13.6643, 2712.44, -2466.24, 13.6643, 87.5965, 0, 0),
(2, 'City Hall Garage', 1475.65, -1726.44, 13.5469, 1472.04, -1728.13, 13.3828, 85.295, 0, 0),
(3, 'Hospital Garage', 1327.08, -1379.02, 13.6864, 1327.67, -1392.88, 13.3765, 90.6129, 0, 0),
(4, 'Police Garage', 1797.42, -1750.76, 13.5469, 1786.07, -1750.56, 13.5489, 0.749649, 0, 0),
(5, 'Gov Garage', 641.674, -1851.15, 6.09515, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `reports`
--

CREATE TABLE `reports` (
  `ID` int(11) NOT NULL,
  `Reporter` varchar(24) NOT NULL,
  `Reason` varchar(200) NOT NULL,
  `Date` varchar(30) NOT NULL,
  `Accepted` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rider_safe`
--

CREATE TABLE `rider_safe` (
  `id` int(11) NOT NULL DEFAULT 0,
  `moneygojek` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `rider_safe`
--

INSERT INTO `rider_safe` (`id`, `moneygojek`) VALUES
(0, 194000);

-- --------------------------------------------------------

--
-- Table structure for table `robbery`
--

CREATE TABLE `robbery` (
  `RobberyID` int(11) DEFAULT NULL,
  `RobberyX` float DEFAULT 0,
  `RobberyY` float DEFAULT 0,
  `RobberyZ` float DEFAULT 0,
  `RobberyRX` float DEFAULT 0,
  `RobberyRY` float DEFAULT 0,
  `RobberyRZ` float DEFAULT 0,
  `RobberyInterior` int(11) DEFAULT 0,
  `RobberyWorld` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `robbery`
--

INSERT INTO `robbery` (`RobberyID`, `RobberyX`, `RobberyY`, `RobberyZ`, `RobberyRX`, `RobberyRY`, `RobberyRZ`, `RobberyInterior`, `RobberyWorld`) VALUES
(1, 1308.95, -873.862, 40.7781, 0, 0, 0, 0, 0),
(2, 27.1736, -268.245, 2.80818, 0, 0, -90.4, 0, 0),
(3, -2205.7, -2255.06, 30.0981, 0, 0, 55.7, 0, 0),
(4, 2530.5, -1538.87, 25.1781, 0, 0, -179.8, 0, 0),
(5, -2353.63, 1018.97, 52.1882, 0, 0, 0.099968, 0, 0),
(6, 63.194, 1135.91, 20.9381, 0, 0, -93.5, 0, 0),
(7, 2570.85, 76.1996, 27.8481, 0, 0, 0, 0, 0),
(8, -2646.84, 1344.68, 8.37431, 0, 0, 90.2, 0, 0),
(9, 2321.97, 960.496, 12.0781, 0, 0, -90.7001, 0, 0),
(10, 245.154, -55.9351, 1.05764, 0, 0, 179.7, 0, 0),
(1, 1308.95, -873.862, 40.7781, 0, 0, 0, 0, 0),
(2, 27.1736, -268.245, 2.80818, 0, 0, -90.4, 0, 0),
(3, -2205.7, -2255.06, 30.0981, 0, 0, 55.7, 0, 0),
(4, 2530.5, -1538.87, 25.1781, 0, 0, -179.8, 0, 0),
(5, -2353.63, 1018.97, 52.1882, 0, 0, 0.099968, 0, 0),
(6, 63.194, 1135.91, 20.9381, 0, 0, -93.5, 0, 0),
(7, 2570.85, 76.1996, 27.8481, 0, 0, 0, 0, 0),
(8, -2646.84, 1344.68, 8.37431, 0, 0, 90.2, 0, 0),
(9, 2321.97, 960.496, 12.0781, 0, 0, -90.7001, 0, 0),
(10, 245.154, -55.9351, 1.05764, 0, 0, 179.7, 0, 0),
(11, 2213.29, 924.796, 11.2069, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `Shop`
--

CREATE TABLE `Shop` (
  `ShopID` int(11) DEFAULT -1,
  `ShopX` float DEFAULT 0,
  `ShopY` float DEFAULT 0,
  `ShopZ` float DEFAULT 0,
  `ShopInterior` int(11) DEFAULT NULL,
  `ShopWorld` int(11) DEFAULT NULL,
  `ShopType` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `Shop`
--

INSERT INTO `Shop` (`ShopID`, `ShopX`, `ShopY`, `ShopZ`, `ShopInterior`, `ShopWorld`, `ShopType`) VALUES
(0, 375.433, -1981.84, 7.83594, 0, 0, 1),
(4, 25.1696, -274.063, 2.47818, 0, 0, 1),
(9, 664.927, -614.051, 16.394, 0, 0, 3),
(12, 251.845, -56.2792, 1.57031, 0, 0, 1),
(5, -2197.95, -2260.51, 30.7459, 0, 0, 1),
(13, -2335.19, 1003.14, 50.9381, 0, 0, 1),
(17, -2639.99, 1357.22, 7.14698, 0, 0, 1),
(18, 2316.12, 950.701, 10.9436, 0, 0, 1),
(0, 375.433, -1981.84, 7.83594, 0, 0, 1),
(4, 25.1696, -274.063, 2.47818, 0, 0, 1),
(9, 664.927, -614.051, 16.394, 0, 0, 3),
(12, 251.845, -56.2792, 1.57031, 0, 0, 1),
(5, -2197.95, -2260.51, 30.7459, 0, 0, 1),
(13, -2335.19, 1003.14, 50.9381, 0, 0, 1),
(17, -2639.99, 1357.22, 7.14698, 0, 0, 1),
(18, 2316.12, 950.701, 10.9436, 0, 0, 1),
(1, 1313.55, -888.973, 39.639, 0, 0, 1),
(6, 412.442, -1304.12, 15.1626, 0, 0, 1),
(14, 2409.3, -1387.44, 24.4944, 0, 0, 2),
(20, 449.5, -1812.75, 5.60107, 0, 0, 2),
(21, -2479.98, 2280.91, 4.99009, 0, 0, 2),
(22, 696.069, -662.224, 16.3907, 0, 0, 1),
(10, 929.19, -2453.32, 54.5969, 0, 0, 1),
(15, 2449.31, -1775.18, 13.7728, 0, 0, 1),
(16, 1933.1, -2076.41, 13.7193, 0, 0, 1),
(19, 1937.41, -1988.4, 13.6881, 0, 0, 3),
(23, 1924.72, -1769.39, 13.5586, 0, 0, 1),
(2, 1312.08, -867.309, 39.6714, 0, 0, 1),
(3, 1267.94, -1801.08, 13.4867, 0, 0, 1),
(7, -77.6125, -1179.76, 2.13565, 0, 0, 1),
(8, 1997.28, 2086.04, 11.3172, 0, 0, 3),
(11, 2123.64, -1919.7, 13.5896, 0, 0, 3),
(24, 1293.72, -1875.31, 13.674, 0, 0, 3);

-- --------------------------------------------------------

--
-- Table structure for table `slotmachine`
--

CREATE TABLE `slotmachine` (
  `ID` int(11) NOT NULL,
  `PosX` float DEFAULT NULL,
  `PosY` float DEFAULT NULL,
  `PosZ` float DEFAULT NULL,
  `RotX` float DEFAULT NULL,
  `RotY` float DEFAULT NULL,
  `RotZ` float DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `slotmachine`
--

INSERT INTO `slotmachine` (`ID`, `PosX`, `PosY`, `PosZ`, `RotX`, `RotY`, `RotZ`, `Interior`, `World`) VALUES
(0, 1947.12, 993.837, 992.461, 0, 0, -94.3999, 10, 0),
(1, 2235.47, 1610.16, 1006.19, 0, 0, -88.5, 1, 0),
(2, 2225.38, 1618.9, 1006.18, 0, 0, 90.9, 1, 59),
(3, 2235.64, 1608.69, 1006.18, 0, 0, -92.8, 1, 59),
(4, 2235.57, 1600.08, 1006.19, 0, 0, -89.9, 1, 59),
(5, 2225.39, 1587.8, 1006.18, 0, 0, 94.6, 1, 59),
(6, 2225.23, 1592.56, 1006.18, 0, 0, 88.1, 1, 59),
(7, 2235.47, 1599.75, 1006.19, 0, 0, -88.1999, 1, 0),
(8, 2236.27, 1608.6, 1006.18, 0, 0, 93.3, 1, 0),
(9, 2236.28, 1598.49, 1006.18, 0, 0, 90.4, 1, 0),
(10, 2246.37, 1616.99, 1006.18, 0, 0, -91.6, 1, 0),
(11, 2225.35, 1616.86, 1006.18, 0, 0, 88.2999, 1, 0),
(12, 2246.49, 1619.35, 1006.18, 0, 0, -90.1, 1, 59),
(13, 2246.46, 1614.34, 1006.18, 0, 0, -88.7, 1, 59),
(14, 2247.03, 1588.16, 1006.18, 0, 0, 92.7, 1, 59),
(15, 1946.96, 995.949, 992.461, 0, 0, -87.7, 10, 0),
(16, 2246.98, 1595.2, 1006.18, 0, 0, 89.8, 1, 59),
(17, 2235.63, 1604.24, 1006.19, 0, 0, -88.9999, 1, 59),
(18, 512.318, -80.9137, 998.961, 0, 0, -90.1001, 11, 0),
(19, 1934.28, 994.161, 992.469, 0, 0, 90.5, 10, 0),
(20, 1934.27, 992.175, 992.469, 0, 0, 88.6, 10, 0),
(21, 1951.35, 1025.23, 992.499, 0, 0, 89, 10, 0),
(22, 1925.04, 1051.47, 994.469, 0, 0, 89.7, 10, 0),
(23, 1925.07, 1055.41, 994.469, 0, 0, 87.9999, 10, 0),
(24, 2225.33, 1620.44, 1006.18, 0, 0, 92.6, 1, 0),
(25, 2225.18, 1594.85, 1006.18, 0, 0, 91.1, 1, 0),
(26, 2225.34, 1589.72, 1006.25, 0, 0, 86.8, 1, 0),
(27, 2246.39, 1612.53, 1006.19, 0, 0, -92.9, 1, 0),
(28, 2246.96, 1590.32, 1006.18, 0, 0, 89.7, 1, 0),
(29, 2246.94, 1593.79, 1006.18, 0, 0, 85.2, 1, 0),
(30, 2292.06, 1604.99, 1008.36, 0, 0, -93.1999, 1, 0),
(31, 1924.96, 1029.25, 994.469, 0, 0, 92.7001, 10, 1),
(32, 1924.99, 1031.47, 994.469, 0, 0, 91.6, 10, 1),
(33, 1924.97, 1027, 994.469, 0, 0, 88.2999, 10, 1),
(34, 1924.99, 1024.66, 994.469, 0, 0, 90.4999, 10, 1),
(35, 1925.02, 1009.06, 994.469, 0, 0, 87.1999, 10, 1),
(36, 1925.06, 1011.21, 994.469, 0, 0, 87.8998, 10, 1),
(37, 1925.05, 1013.55, 994.469, 0, 0, 89.5, 10, 1),
(38, 1925.02, 1015.79, 994.479, 0, 0, 88, 10, 1),
(39, 2235.57, 1609.59, 1006.19, 0, 0, -90.8, 1, 199),
(40, 2235.53, 1600.06, 1006.19, 0, 0, -89.7, 1, 199),
(41, 2246.46, 1618.36, 1006.18, 0, 0, -91.4, 1, 199),
(42, 2246.36, 1612.88, 1006.18, 0, 0, -90.8, 1, 199),
(43, 2247.02, 1589.19, 1006.18, 0, 0, 86.2999, 1, 199),
(44, 2247.05, 1595.38, 1006.18, 0, 0, 85.2001, 1, 199),
(45, 2225.29, 1589.07, 1006.18, 0, 0, 91.9, 1, 199),
(47, 2224.68, 1612.68, 1006.18, 0, 0, -85.7, 1, 199),
(48, 2224.54, 1618.62, 1006.18, 0, 0, -84.4, 1, 199),
(49, 2225.36, 1613.26, 1006.18, 0, 0, 91.6, 1, 59),
(50, 1934.06, 995.124, 992.301, 0, 0, 89.5999, 10, 99),
(51, 1934.01, 991.385, 992.211, 0.1, -0.8, 91.3999, 10, 99),
(52, -2647.84, 1419.45, 906.363, 0, 0, -49.4, 3, 11),
(53, -2647.08, 1418.55, 906.351, 0, 0, -51, 3, 11),
(54, -2658.14, 1423.77, 906.273, 0, 0, 0, 3, 11),
(55, -2657.13, 1423.78, 906.251, 0, 0, 0, 3, 11),
(56, -2664.17, 1423.8, 906.331, 0, 0, 0, 3, 11),
(57, -2663.36, 1423.8, 906.321, 0, 0, 0, 3, 11),
(58, -2650.8, 1396.94, 906.273, 0, 0, -178.2, 3, 11),
(59, -2651.77, 1396.92, 906.271, 0, 0, -179.9, 3, 11),
(60, -2669.85, 1396.95, 906.461, 0, 0, -178.2, 3, 11),
(61, -2670.82, 1396.94, 906.461, 0, 0, -178.6, 3, 11),
(62, -2660.11, 1398.91, 906.461, 0, 0, -179, 3, 11),
(63, -2661.59, 1398.92, 906.461, 0, 0, 180, 3, 11),
(64, 960.678, 3.80781, 1000.92, 0, 0, 0, 3, 1),
(65, 964.112, -0.374348, 1000.91, 0, 0, -87.6, 3, 1),
(66, 957.733, -0.602614, 1001.09, 0, 0, 93.0001, 3, 1);

-- --------------------------------------------------------

--
-- Table structure for table `socket`
--

CREATE TABLE `socket` (
  `SocketID` int(11) DEFAULT NULL,
  `SocketX` float DEFAULT NULL,
  `SocketY` float DEFAULT NULL,
  `SocketZ` float DEFAULT NULL,
  `SocketA` float DEFAULT NULL,
  `Interior` int(11) DEFAULT NULL,
  `World` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `socket`
--

INSERT INTO `socket` (`SocketID`, `SocketX`, `SocketY`, `SocketZ`, `SocketA`, `Interior`, `World`) VALUES
(0, 360.724, -2042.36, 7.33594, 447.935, 0, 0),
(1, 360.719, -2040.33, 7.33594, 448.461, 0, 0),
(2, 1681.72, 1454.04, 10.2727, 452.01, 0, 0),
(3, 2038.22, -1408.79, 16.6641, 269.175, 0, 0),
(4, 1538.62, -1661.1, 13.0469, 267.139, 0, 0),
(5, 283.793, 1828.84, 7.57565, 445.987, 0, 0),
(6, 1238.78, -2041.45, 59.3679, 447.316, 0, 0),
(7, 79.7126, -1608.65, 11.4315, 355.492, 0, 0),
(8, 225.96, 1865.65, 12.6406, 264.098, 0, 0),
(9, 2423.2, -1246.87, 23.3314, 363.685, 0, 0),
(10, 2424.96, -1246.87, 23.34, 363.79, 0, 0),
(11, 1694.8, -2334.6, 13.0469, 539.373, 0, 0),
(12, 1692.49, -2334.6, 13.0469, 539.373, 0, 0),
(13, 1664.6, -1722.58, 19.9844, 181.864, 0, 0),
(14, 614.623, -1686.1, 15.7365, 444.512, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `speedcameras`
--

CREATE TABLE `speedcameras` (
  `speedID` int(12) NOT NULL,
  `speedRange` float DEFAULT 0,
  `speedLimit` float DEFAULT 0,
  `speedX` float DEFAULT 0,
  `speedY` float DEFAULT 0,
  `speedZ` float DEFAULT 0,
  `speedAngle` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `speedcameras`
--

INSERT INTO `speedcameras` (`speedID`, `speedRange`, `speedLimit`, `speedX`, `speedY`, `speedZ`, `speedAngle`) VALUES
(7, 0, 80, 919.133, -1780.69, 13.546, 86.128),
(8, 0, 100, 602.601, -1731.6, 13.665, 260.23),
(9, 0, 80, 1202.93, -952.878, 42.924, 92.662),
(10, 0, 80, 1348.13, -1291.38, 13.471, 357.528),
(11, 0, 80, 1283.18, -1857.7, 13.539, 90.535),
(12, 0, 80, 1036.92, -2253.34, 13.163, 200.258),
(13, 0, 120, 1602.67, -1660.78, 28.66, 190.426),
(14, 0, 80, 2729.9, -1618.78, 13.019, 359.659),
(15, 0, 80, 1702.6, -476.372, 33.373, 189.558),
(16, 0, 120, 2891.57, -1229.08, 10.875, 13.846),
(17, 0, 120, 1799.71, 843.385, 10.632, 90.565),
(18, 0, 120, 1797.85, 2258.77, 5.211, 183.488),
(19, 0, 120, 1217.24, 1846.34, 6.703, 2.303),
(20, 0, 120, 797.38, 684.186, 11.552, 114.684),
(21, 0, 120, -1421.11, 802.92, 47.612, 312.198),
(22, 0, 80, -1904.58, -1365.15, 40.405, 159.366),
(23, 0, 120, -1168.33, -2859.47, 67.718, 270.902),
(24, 0, 80, -127.549, -975.198, 26.154, 224.806),
(25, 0, 80, -214.038, 224.942, 11.995, 155.549),
(26, 0, 80, 406.236, -604.981, 34.797, 157.705),
(27, 0, 120, 2715.86, 1635.3, 6.72, 174.856),
(28, 0, 80, 2139.32, 2010.55, 10.803, 358.685);

-- --------------------------------------------------------

--
-- Table structure for table `stuffs`
--

CREATE TABLE `stuffs` (
  `ID` int(11) DEFAULT 0,
  `policemoneyvault` int(11) DEFAULT 0,
  `pemerintahmoneyvault` int(11) DEFAULT 0,
  `emsmoneyvault` int(11) DEFAULT 0,
  `bengkelmoneyvault` int(11) DEFAULT 0,
  `restomoneyvault` int(11) DEFAULT 0,
  `gojekmoneyvault` int(11) DEFAULT 0,
  `transmoneyvault` int(11) DEFAULT 0,
  `globaltime_rusun` bigint(20) DEFAULT 0,
  `ShowroomStock` int(11) DEFAULT 0,
  `CraftingPassword` varchar(128) DEFAULT 'N/A'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `stuffs`
--

INSERT INTO `stuffs` (`ID`, `policemoneyvault`, `pemerintahmoneyvault`, `emsmoneyvault`, `bengkelmoneyvault`, `restomoneyvault`, `gojekmoneyvault`, `transmoneyvault`, `globaltime_rusun`, `ShowroomStock`, `CraftingPassword`) VALUES
(0, 7131551, 4652665, 5556720, 7035744, 6340673, 200000, 95000, 1758118464, 106, 'KANCRAFT');

-- --------------------------------------------------------

--
-- Table structure for table `tags`
--

CREATE TABLE `tags` (
  `tagId` int(11) NOT NULL,
  `tagText` varchar(64) DEFAULT NULL,
  `tagFont` varchar(24) DEFAULT NULL,
  `tagCreated` varchar(24) DEFAULT NULL,
  `tagColor` int(10) UNSIGNED DEFAULT NULL,
  `tagFontsize` int(10) UNSIGNED DEFAULT NULL,
  `tagBold` int(10) UNSIGNED DEFAULT NULL,
  `tagOwner` int(10) UNSIGNED DEFAULT NULL,
  `tagPosx` float DEFAULT NULL,
  `tagPosy` float DEFAULT NULL,
  `tagPosz` float DEFAULT NULL,
  `tagRotx` float DEFAULT NULL,
  `tagRoty` float DEFAULT NULL,
  `tagRotz` float DEFAULT NULL,
  `tagExpired` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `toys`
--

CREATE TABLE `toys` (
  `Id` int(11) NOT NULL,
  `Owner` varchar(40) DEFAULT '',
  `Slot0_Model` int(11) DEFAULT 0,
  `Slot0_Bone` int(11) DEFAULT 0,
  `Slot0_Status` int(11) DEFAULT 0,
  `Slot0_XPos` float DEFAULT 0,
  `Slot0_YPos` float DEFAULT 0,
  `Slot0_ZPos` float DEFAULT 0,
  `Slot0_XRot` float DEFAULT 0,
  `Slot0_YRot` float DEFAULT 0,
  `Slot0_ZRot` float DEFAULT 0,
  `Slot0_XScale` float DEFAULT 0,
  `Slot0_YScale` float DEFAULT 0,
  `Slot0_ZScale` float DEFAULT 0,
  `Slot1_Model` int(11) DEFAULT 0,
  `Slot1_Bone` int(11) DEFAULT 0,
  `Slot1_Status` int(11) DEFAULT 0,
  `Slot1_XPos` float DEFAULT 0,
  `Slot1_YPos` float DEFAULT 0,
  `Slot1_ZPos` float DEFAULT 0,
  `Slot1_XRot` float DEFAULT 0,
  `Slot1_YRot` float DEFAULT 0,
  `Slot1_ZRot` float DEFAULT 0,
  `Slot1_XScale` float DEFAULT 0,
  `Slot1_YScale` float DEFAULT 0,
  `Slot1_ZScale` float DEFAULT 0,
  `Slot2_Model` int(11) DEFAULT 0,
  `Slot2_Bone` int(11) DEFAULT 0,
  `Slot2_Status` int(11) DEFAULT 0,
  `Slot2_XPos` float DEFAULT 0,
  `Slot2_YPos` float DEFAULT 0,
  `Slot2_ZPos` float DEFAULT 0,
  `Slot2_XRot` float DEFAULT 0,
  `Slot2_YRot` float DEFAULT 0,
  `Slot2_ZRot` float DEFAULT 0,
  `Slot2_XScale` float DEFAULT 0,
  `Slot2_YScale` float DEFAULT 0,
  `Slot2_ZScale` float DEFAULT 0,
  `Slot3_Model` int(11) DEFAULT 0,
  `Slot3_Bone` int(11) DEFAULT 0,
  `Slot3_Status` int(11) DEFAULT 0,
  `Slot3_XPos` float DEFAULT 0,
  `Slot3_YPos` float DEFAULT 0,
  `Slot3_ZPos` float DEFAULT 0,
  `Slot3_XRot` float DEFAULT 0,
  `Slot3_YRot` float DEFAULT 0,
  `Slot3_ZRot` float DEFAULT 0,
  `Slot3_XScale` float DEFAULT 0,
  `Slot3_YScale` float DEFAULT 0,
  `Slot3_ZScale` float DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `toys`
--

INSERT INTO `toys` (`Id`, `Owner`, `Slot0_Model`, `Slot0_Bone`, `Slot0_Status`, `Slot0_XPos`, `Slot0_YPos`, `Slot0_ZPos`, `Slot0_XRot`, `Slot0_YRot`, `Slot0_ZRot`, `Slot0_XScale`, `Slot0_YScale`, `Slot0_ZScale`, `Slot1_Model`, `Slot1_Bone`, `Slot1_Status`, `Slot1_XPos`, `Slot1_YPos`, `Slot1_ZPos`, `Slot1_XRot`, `Slot1_YRot`, `Slot1_ZRot`, `Slot1_XScale`, `Slot1_YScale`, `Slot1_ZScale`, `Slot2_Model`, `Slot2_Bone`, `Slot2_Status`, `Slot2_XPos`, `Slot2_YPos`, `Slot2_ZPos`, `Slot2_XRot`, `Slot2_YRot`, `Slot2_ZRot`, `Slot2_XScale`, `Slot2_YScale`, `Slot2_ZScale`, `Slot3_Model`, `Slot3_Bone`, `Slot3_Status`, `Slot3_XPos`, `Slot3_YPos`, `Slot3_ZPos`, `Slot3_XRot`, `Slot3_YRot`, `Slot3_ZRot`, `Slot3_XScale`, `Slot3_YScale`, `Slot3_ZScale`) VALUES
(1, 'Phynix_Henrik', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 19006, 2, 1, 0, 0, 0, 0, 0, 0, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `transferlogs`
--

CREATE TABLE `transferlogs` (
  `pID` int(11) NOT NULL,
  `Type` int(11) NOT NULL,
  `Value` int(11) NOT NULL,
  `TargetSender` varchar(32) NOT NULL DEFAULT '',
  `Date` varchar(64) NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `trans_safe`
--

CREATE TABLE `trans_safe` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `trans_safe`
--

INSERT INTO `trans_safe` (`PID`, `ID`, `Item`, `Model`, `Quantity`) VALUES
(0, 1065, 'Iron', 19809, 2000),
(0, 1069, 'Copper', 11748, 2000),
(0, 1077, 'Coffee', 19835, 300),
(0, 1078, 'Nasi Goreng', 2355, 300),
(0, 1082, 'Pure Oil', 3632, 518),
(0, 1083, 'Bandage', 11736, 12),
(0, 1084, 'Jerigen', 1650, 20),
(0, 1085, 'Alprazolam', 1241, 35);

-- --------------------------------------------------------

--
-- Table structure for table `trash`
--

CREATE TABLE `trash` (
  `ID` int(11) NOT NULL,
  `Model` int(11) DEFAULT 0,
  `Cooldown` int(11) DEFAULT 0,
  `Interior` int(11) DEFAULT 0,
  `World` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 0,
  `RotZ` float DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `trash`
--

INSERT INTO `trash` (`ID`, `Model`, `Cooldown`, `Interior`, `World`, `PosX`, `PosY`, `PosZ`, `RotX`, `RotY`, `RotZ`) VALUES
(74, 1300, 0, 0, 0, 1022.41, 1680.57, -83.7005, 0, 0, 0),
(73, 1300, 0, 0, 0, 122.765, 1930.57, 18.5294, 0, 0, 0),
(72, 1300, 0, 0, 0, 1266.24, -1295.34, 1060.49, 0, 0, 0),
(71, 1344, 0, 0, 0, 1542.98, -1664.92, 13.2653, 0, 0, -89.3),
(70, 1300, 0, 0, 0, -2413.03, 505.211, 29.4381, 0, 0, 23.2),
(69, 1300, 0, 0, 0, 1181.13, -1333.31, 12.9317, -0.199998, -0.3, -92.5),
(68, 1300, 0, 0, 0, 328.082, 1836.07, 7.1074, 0, 0, 90),
(67, 1227, 0, 0, 0, -2172.44, 701.944, 53.5906, 0, 0, -90),
(66, 1300, 0, 0, 0, 2497.54, -1687.9, 12.8406, -0.900001, 0, 9.6),
(65, 1227, 0, 0, 0, 51.2451, 1225.47, 18.7604, 0, 0, -90),
(64, 1227, 0, 0, 0, 418.109, -1320.27, 14.7344, 0, 0, -60),
(63, 1300, 0, 0, 0, 1303.58, -1868.12, 13.0069, 0, 0, -88.7),
(62, 1300, 0, 0, 0, 2235.86, -1150.18, 25.1969, 0, 0, 0),
(61, 1300, 0, 0, 0, 2173.37, -1786.83, 12.9117, 0, 0, 0),
(60, 1300, 0, 0, 0, 2117.79, -1910.71, 12.9828, 0, 0, 0),
(59, 1300, 0, 0, 0, 1928.94, -1785.53, 12.9028, 0, 0, 0),
(58, 1300, 0, 0, 0, 595.985, -1497.3, 14.5432, 0, 0, 0),
(57, 1300, 0, 0, 0, -82.8607, -1183.88, 1.12, 0, 0, -24.1),
(56, 1300, 0, 0, 0, 2793.48, -1080.61, 30.0987, 0, 0, 0),
(55, 1300, 0, 0, 0, 2402.18, -1377.67, 23.6895, 0, 0, 0),
(54, 1300, 0, 0, 0, 1684.2, -1093.04, 23.4362, 0, 0, 45.9),
(53, 1300, 0, 0, 0, 1091.78, -1223.18, 15.1903, 0, 0, 0),
(52, 1300, 0, 0, 0, 651.122, -1873.01, 4.84093, 0, 0, 0),
(51, 1227, 0, 0, 0, 311.89, -1797.87, 4.39905, 0, 0, 178.8),
(50, 1300, 0, 0, 0, 153.413, -1967.22, 3.11344, 0, 0, 0),
(49, 1300, 0, 0, 0, 126.334, -1865.23, 2.37049, 0, 0, 0),
(48, 1300, 0, 0, 0, -1570.83, -2726.34, 48.0869, 0, 0, -33.7),
(47, 1300, 0, 0, 0, -2197, -2269.39, 30.015, 0, 0, 140.1),
(46, 1227, 0, 0, 0, -2118, -2476.14, 30.465, 0, 0, -131),
(45, 1227, 0, 0, 0, -566.135, -2361.63, 28.2135, 0, 0, -124.3),
(44, 1300, 0, 0, 0, -382.649, -1448.27, 25.1666, 0, 0, 0),
(43, 1300, 0, 0, 0, -438.361, -60.1532, 58.2541, 0, 0, 0),
(42, 1300, 0, 0, 0, 35.7934, -287.336, 1.46584, 0, 0, 0),
(41, 1300, 0, 0, 0, -57.727, 106.041, 2.46719, 0, 0, -36.9),
(40, 1300, 0, 0, 0, 256.317, -62.532, 0.958125, 0, 0, 0),
(39, 1300, 0, 0, 0, 1391.79, 290.64, 18.9569, 0, 0, -21.9),
(38, 1300, 0, 0, 0, 2584.86, 51.0834, 25.8961, 0, 0, 0),
(37, 1300, 0, 0, 0, 2355.68, -88.5847, 25.9044, 0, 0, 0),
(36, 1300, 0, 0, 0, 2291.14, 2774.5, 10.0803, 0, 0, 0),
(35, 1300, 0, 0, 0, 2188.25, 1805.19, 10.35, 0, 0, 0),
(34, 1300, 0, 0, 0, 2296.72, 946.726, 10.2003, 0, 0, 0),
(33, 1300, 0, 0, 0, 1676.47, 1301.99, 10.3703, 0, 0, 0),
(32, 1300, 0, 10, 0, 2480.91, 1679.99, -24.7164, 0, 0, 0),
(31, 1227, 0, 10, 0, 2549.84, 1662.07, -14.6435, 0, 0, -84.3998),
(30, 1227, 0, 0, 0, 313.466, 1144.03, 8.45481, 0, 0, 2.9),
(29, 1227, 0, 0, 0, 483.153, 1284.14, 9.12541, 0, 0, -25.1),
(28, 1300, 0, 0, 0, 638.966, 1679.1, 6.53218, 0, 0, -51.4999),
(27, 1227, 0, 0, 0, 490.675, 1522.26, 0.901486, 0, 0, 92.7999),
(26, 1227, 0, 0, 0, 287.851, 1381.74, 10.4359, 0, 0, -89.5),
(25, 1227, 0, 0, 0, 2.40381, 1363.1, 9.0371, 0, 0, -88.1),
(24, 1227, 0, 0, 0, -358.239, 1149.25, 19.563, 0, 0, 179.2),
(23, 1300, 0, 0, 0, -2865.35, 508.788, 4.25405, 0, 0, 0),
(22, 1300, 0, 0, 0, -2621.71, 1360.06, 6.4162, 0, 0, 0),
(21, 1300, 0, 0, 0, -2448.72, 755.467, 34.5419, 0, 0, 0),
(20, 1227, 0, 0, 0, -1731.14, 82.0497, 3.40956, 0, 0, 48.2),
(19, 1227, 0, 0, 0, 2190.05, -2280.47, 13.4155, 0, 0, -136.4),
(18, 1227, 0, 0, 0, -2329.89, 995.857, 50.7753, 0, 0, 91.4),
(10, 1300, 0, 0, 0, 670.696, -623.523, 15.6759, 0, 0, 0),
(15, 1300, 0, 0, 0, -2016.94, 475.672, 34.5919, 0, 0, 89.5),
(7, 1300, 0, 0, 0, 1661.53, -1692.46, 19.8871, 0, 0, 0),
(11, 1300, 0, 0, 0, 1533.65, 8.6514, 23.337, 0, 0, -78.3),
(17, 1300, 0, 0, 0, 2695.81, -2448.18, 13.045, 0, 0, 0),
(9, 1300, 0, 0, 0, 852.36, -2014.64, 12.3172, 0, 0, 0),
(8, 1300, 0, 0, 0, 359.267, -2047.56, 7.24593, 0, 0, 0),
(12, 1227, 0, 0, 0, -52.2606, -229.365, 5.27493, -0.8, 0, -178.1),
(6, 1300, 0, 0, 0, 1304.61, -900.309, 38.9282, 0, 0, -91.8),
(5, 1227, 0, 0, 0, 2867.12, -2013.37, 11.0215, 1.7, -0.400001, -90.4),
(4, 1300, 0, 0, 0, 1280.89, 758.828, 10.2403, 0, 0, 0),
(3, 1227, 0, 0, 0, 2404.88, -1241.81, 23.6624, 0, 0, 88.4),
(2, 1227, 0, 0, 0, 1239.47, -2032.53, 59.8014, -0.800001, 0, 91.5001),
(1, 1227, 0, 0, 0, 1479.75, -2184.12, 13.352, 1.8, 0.6, 2.69995),
(0, 1300, 0, 0, 0, 1676.62, -2309.69, 12.9424, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tweetlogs`
--

CREATE TABLE `tweetlogs` (
  `Name` varchar(32) DEFAULT 'None',
  `UCP` varchar(64) DEFAULT 'None',
  `Text` varchar(128) DEFAULT 'None',
  `Time` varchar(255) DEFAULT 'None'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tweets`
--

CREATE TABLE `tweets` (
  `ID` int(11) DEFAULT 1,
  `TwitterFrom` varchar(64) NOT NULL DEFAULT '-',
  `TwitterDate` varchar(64) DEFAULT '-',
  `TwitterText` varchar(128) DEFAULT '-'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `uranium`
--

CREATE TABLE `uranium` (
  `ID` int(11) NOT NULL,
  `UraniumX` float DEFAULT NULL,
  `UraniumY` float DEFAULT NULL,
  `UraniumZ` float DEFAULT NULL,
  `UraniumRX` float DEFAULT NULL,
  `UraniumRY` float DEFAULT NULL,
  `UraniumRZ` float DEFAULT NULL,
  `Interior` tinyint(4) DEFAULT 0,
  `World` tinyint(4) DEFAULT 0,
  `Timer` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `uranium`
--

INSERT INTO `uranium` (`ID`, `UraniumX`, `UraniumY`, `UraniumZ`, `UraniumRX`, `UraniumRY`, `UraniumRZ`, `Interior`, `World`, `Timer`) VALUES
(0, -1120.46, -1627.58, 75.854, 0, 0, 0, 0, 0, 0),
(1, -1120.49, -1625.2, 75.8339, 0, 0, 0, 0, 0, 0),
(2, -1120.54, -1623.82, 75.8439, 0, 0, 0, 0, 0, 0),
(3, -1120.5, -1614.65, 75.8539, 0, 0, 0, 0, 0, 0),
(4, -1120.52, -1621.84, 75.864, 0, 0, 0, 0, 0, 0),
(5, -1120.51, -1619.11, 75.8539, 0, 0, 0, 0, 0, 0),
(6, -1120.54, -1616.88, 75.8639, 0, 0, 0, 0, 0, 0),
(7, -1117.47, -1614.56, 75.804, 0, 0, 0, 0, 0, 0),
(8, -1114.75, -1614.59, 75.7972, 0, 0, 0, 0, 0, 0),
(9, -1112.23, -1615.1, 75.7972, 0, 0, 0, 0, 0, 0),
(10, -1109.43, -1615.23, 75.8372, 0, 0, 0, 0, 0, 0),
(11, -1106.52, -1615.13, 75.8772, 0, 0, 0, 0, 0, 0),
(12, -1103.66, -1614.94, 75.8572, 0, 0, 0, 0, 0, 0),
(13, -1100.62, -1614.58, 75.8372, 0, 0, 0, 0, 0, 0),
(14, -1098.12, -1614.67, 75.8272, 0, 0, 0, 0, 0, 0),
(15, -1097.8, -1627.62, 75.8372, 0, 0, 0, 0, 0, 0),
(16, -1100.65, -1627.45, 75.8372, 0, 0, 0, 0, 0, 0),
(17, -1103.78, -1627.42, 75.8772, 0, 0, 0, 0, 0, 0),
(18, -1106.81, -1627.54, 75.8272, 0, 0, 0, 0, 0, 0),
(19, -1110.06, -1627.65, 75.8239, 0, 0, 0, 0, 0, 0),
(20, -1113.31, -1627.6, 75.8439, 0, 0, 0, 0, 0, 0),
(21, -1116.19, -1627.55, 75.8339, 0, 0, 0, 0, 0, 0),
(22, -1118.83, -1627.58, 75.8439, 0, 0, 0, 0, 0, 0),
(23, -1120.42, -1619.32, 75.7439, 0, 0, 0, 0, 0, 0),
(24, -1116.86, -1639.9, 75.8072, 0, 0, 0, 0, 0, 0),
(25, -1116.79, -1637.9, 75.7572, 0, 0, 0, 0, 0, 0),
(26, -1116.83, -1635.84, 75.8372, 0, 0, 0, 0, 0, 0),
(27, -1114.16, -1634.67, 75.8472, 0, 0, 0, 0, 0, 0),
(28, -1111.7, -1634.46, 75.8272, 0, 0, 0, 0, 0, 0),
(29, -1108.71, -1634.39, 75.8072, 0, 0, 0, 0, 0, 0),
(30, -1105.89, -1634.5, 75.8972, 0, 0, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_object`
--

CREATE TABLE `vehicle_object` (
  `id` int(11) NOT NULL,
  `model` int(11) DEFAULT NULL,
  `toggle` int(11) DEFAULT 0,
  `color` varchar(24) DEFAULT NULL,
  `vehicle` int(11) DEFAULT NULL,
  `type` tinyint(4) DEFAULT NULL,
  `x` float DEFAULT NULL,
  `y` float DEFAULT NULL,
  `z` float DEFAULT NULL,
  `rx` float DEFAULT NULL,
  `ry` float DEFAULT NULL,
  `rz` float DEFAULT NULL,
  `text` varchar(32) DEFAULT 'Unknowns',
  `font` varchar(24) DEFAULT NULL,
  `fontcolor` int(11) DEFAULT NULL,
  `fontsize` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vehicle_object`
--

INSERT INTO `vehicle_object` (`id`, `model`, `toggle`, `color`, `vehicle`, `type`, `x`, `y`, `z`, `rx`, `ry`, `rz`, `text`, `font`, `fontcolor`, `fontsize`) VALUES
(9, 1164, 0, '0', 24, 1, 0.099975, -0.999877, 0.399872, 0, 0, 0, '', '', 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_storage`
--

CREATE TABLE `vehicle_storage` (
  `vID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `voucher`
--

CREATE TABLE `voucher` (
  `VoucherID` int(11) DEFAULT NULL,
  `VoucherCode` varchar(50) DEFAULT NULL,
  `VoucherFee` int(11) DEFAULT 0,
  `VoucherTime` int(11) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warehouse`
--

CREATE TABLE `warehouse` (
  `warehouseID` int(11) NOT NULL,
  `warehouseName` varchar(64) DEFAULT '-',
  `warehousePrice` int(11) DEFAULT 0,
  `warehouseX` float DEFAULT 0,
  `warehouseY` float DEFAULT 0,
  `warehouseZ` float DEFAULT 0,
  `warehouseInterior` int(11) DEFAULT NULL,
  `warehouseWorld` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warninglogs`
--

CREATE TABLE `warninglogs` (
  `pID` int(11) DEFAULT -1,
  `WarnType` int(11) DEFAULT 0,
  `WarnTime` bigint(20) DEFAULT 0,
  `WarnSender` varchar(64) DEFAULT NULL,
  `WarnReason` varchar(64) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `warrants`
--

CREATE TABLE `warrants` (
  `WarrantsID` int(11) NOT NULL,
  `ID` int(11) NOT NULL DEFAULT -1,
  `Date` varchar(64) NOT NULL DEFAULT 'N/A',
  `Reason` varchar(128) NOT NULL DEFAULT 'N/A',
  `Issuer` varchar(64) NOT NULL DEFAULT 'N/A'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weaponsettings`
--

CREATE TABLE `weaponsettings` (
  `Owner` int(11) NOT NULL,
  `WeaponID` tinyint(4) NOT NULL,
  `PosX` float DEFAULT -0.116,
  `PosY` float DEFAULT 0.189,
  `PosZ` float DEFAULT 0.088,
  `RotX` float DEFAULT 0,
  `RotY` float DEFAULT 44.5,
  `RotZ` float DEFAULT 0,
  `Bone` tinyint(4) DEFAULT 1,
  `Hidden` tinyint(4) DEFAULT 0
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `weaponsettings`
--

INSERT INTO `weaponsettings` (`Owner`, `WeaponID`, `PosX`, `PosY`, `PosZ`, `RotX`, `RotY`, `RotZ`, `Bone`, `Hidden`) VALUES
(999, 24, -0.025, 0.089, 0.025, 153, -2.5, 1.8, 5, 0),
(1011, 26, -0.316, -0.111, 0.288, 0, 84.5, 0, 1, 0),
(1011, 24, -0.216, -0.111, 0.288, 0, 84.5, 0, 1, 0),
(1017, 24, -0.116, 0.189, 0.088, 0, 44.5, 0, 1, 1),
(1013, 34, -0.116, 0.189, -0.012, 0, 44.5, 0, 1, 0),
(1013, 24, -0.116, 0.189, 0.188, 80, 4.5, 190, 1, 0),
(999, 23, -0.116, 0.189, 0.088, 0, 44.5, 0, 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `weapon_factions`
--

CREATE TABLE `weapon_factions` (
  `Owner_ID` int(11) NOT NULL,
  `Slot` int(11) NOT NULL,
  `Weapon` int(11) DEFAULT 0,
  `Ammo` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `weeds`
--

CREATE TABLE `weeds` (
  `ID` int(11) NOT NULL,
  `Type` int(11) DEFAULT 0,
  `Time` int(11) DEFAULT 0,
  `PosX` float DEFAULT 0,
  `PosY` float DEFAULT 0,
  `PosZ` float DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `weeds`
--

INSERT INTO `weeds` (`ID`, `Type`, `Time`, `PosX`, `PosY`, `PosZ`) VALUES
(15043, 3, 0, 0, 0, 0),
(34424, 0, 0, 0, 0, 0),
(41585, 0, 0, 0, 0, 0),
(42052, 0, 0, 0, 0, 0),
(49612, 0, 0, 0, 0, 0),
(52817, 0, 0, 0, 0, 0),
(52818, 0, 0, 0, 0, 0),
(52819, 0, 0, 0, 0, 0),
(54556, 0, 0, 0, 0, 0),
(74689, 0, 0, 0, 0, 0),
(85271, 2, 0, -304.362, -1346.11, 8.23365),
(85272, 2, 0, -306.355, -1348.71, 8.43384),
(85298, 2, 0, -295.363, -1352.94, 8.04112),
(85299, 2, 0, -299.199, -1352.72, 8.09745),
(85325, 3, 0, -320.248, -1402.7, 13.617),
(85326, 3, 0, -317.677, -1402.6, 13.608),
(85327, 3, 0, -314.413, -1402.35, 13.586),
(85328, 3, 0, -312.204, -1402.26, 13.578),
(85329, 3, 0, -309.857, -1402.13, 13.5666),
(85330, 3, 0, -306.943, -1402.03, 13.5584),
(85331, 3, 0, -298.55, -1406.45, 13.3195),
(85332, 3, 0, -302.096, -1406.9, 13.7381),
(85333, 3, 0, -305.109, -1406.86, 13.8341),
(85334, 3, 0, -309.178, -1406.79, 13.8373),
(85335, 3, 0, -312.016, -1406.84, 13.8434),
(85336, 3, 0, -316.396, -1406.67, 13.8429),
(85337, 3, 0, -321.79, -1406.53, 13.8452),
(85338, 3, 0, -319.45, -1406.95, 13.8591),
(85339, 3, 0, -319.303, -1408.92, 13.9396),
(85340, 3, 0, -312.541, -1409.21, 13.9417),
(85341, 3, 0, -316.514, -1409.01, 13.9393),
(85342, 3, 0, -322.133, -1409.14, 13.9529),
(85343, 2, 0, -302.151, -1409.2, 13.813),
(85344, 3, 0, -324.019, -1412.88, 14.1101),
(85345, 3, 0, -323.851, -1414.38, 14.195),
(85346, 3, 0, -320.771, -1414.34, 14.1651),
(85347, 3, 0, -314.161, -1412.63, 14.0842);

-- --------------------------------------------------------

--
-- Table structure for table `whatsapp_chats`
--

CREATE TABLE `whatsapp_chats` (
  `ID` int(11) DEFAULT NULL,
  `chatTimestamp` varchar(64) DEFAULT '-',
  `chatSender` varchar(64) DEFAULT '-',
  `chatMessage` varchar(128) DEFAULT '-'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `workshop_safe`
--

CREATE TABLE `workshop_safe` (
  `ID` int(11) NOT NULL,
  `RepairKit` int(11) DEFAULT 0,
  `ToolsKit` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `workshop_storage`
--

CREATE TABLE `workshop_storage` (
  `PID` int(11) DEFAULT 0,
  `ID` int(11) NOT NULL,
  `Item` varchar(64) NOT NULL DEFAULT '-',
  `Model` int(11) DEFAULT 0,
  `Quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `workshop_storage`
--

INSERT INTO `workshop_storage` (`PID`, `ID`, `Item`, `Model`, `Quantity`) VALUES
(0, 4, 'Tools Kit', 19918, 622),
(0, 5, 'Repair Kit', 19921, 652),
(0, 6, 'Hiu', 1608, 150);

-- --------------------------------------------------------

--
-- Table structure for table `yellowpages`
--

CREATE TABLE `yellowpages` (
  `ID` int(11) DEFAULT 1,
  `YellowDate` varchar(64) DEFAULT '-',
  `YellowFrom` varchar(64) DEFAULT '-',
  `YellowPhone` varchar(64) DEFAULT '-',
  `YellowText` varchar(128) DEFAULT '-'
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `yellowpages`
--

INSERT INTO `yellowpages` (`ID`, `YellowDate`, `YellowFrom`, `YellowPhone`, `YellowText`) VALUES
(1, '2026/01/25 19:47:22', 'Idk See', '081281860366', 'hyy');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `actors`
--
ALTER TABLE `actors`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `atms`
--
ALTER TABLE `atms`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `barn`
--
ALTER TABLE `barn`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bike_rentals`
--
ALTER TABLE `bike_rentals`
  ADD PRIMARY KEY (`RentID`);

--
-- Indexes for table `business`
--
ALTER TABLE `business`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `buttons`
--
ALTER TABLE `buttons`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `capres`
--
ALTER TABLE `capres`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `charges`
--
ALTER TABLE `charges`
  ADD PRIMARY KEY (`ChargesID`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`contactID`);

--
-- Indexes for table `doors`
--
ALTER TABLE `doors`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `dropped`
--
ALTER TABLE `dropped`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `Dynamic_Apartment`
--
ALTER TABLE `Dynamic_Apartment`
  ADD PRIMARY KEY (`rID`);

--
-- Indexes for table `ems_safe`
--
ALTER TABLE `ems_safe`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `ems_storage`
--
ALTER TABLE `ems_storage`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `factiongarage`
--
ALTER TABLE `factiongarage`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `families`
--
ALTER TABLE `families`
  ADD PRIMARY KEY (`F_ID`);

--
-- Indexes for table `families_garage`
--
ALTER TABLE `families_garage`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `farm`
--
ALTER TABLE `farm`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `gate`
--
ALTER TABLE `gate`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `government_safe`
--
ALTER TABLE `government_safe`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `house`
--
ALTER TABLE `house`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `house_garage`
--
ALTER TABLE `house_garage`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `hunting`
--
ALTER TABLE `hunting`
  ADD PRIMARY KEY (`DeerID`);

--
-- Indexes for table `iconmaps`
--
ALTER TABLE `iconmaps`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `icons`
--
ALTER TABLE `icons`
  ADD PRIMARY KEY (`iconID`);

--
-- Indexes for table `illegal_safe`
--
ALTER TABLE `illegal_safe`
  ADD PRIMARY KEY (`fItemID`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`invID`);

--
-- Indexes for table `invoices`
--
ALTER TABLE `invoices`
  ADD PRIMARY KEY (`invoiceID`);

--
-- Indexes for table `label_fivem`
--
ALTER TABLE `label_fivem`
  ADD PRIMARY KEY (`LabelID`);

--
-- Indexes for table `loglogin`
--
ALTER TABLE `loglogin`
  ADD PRIMARY KEY (`no`);

--
-- Indexes for table `lounges_safe`
--
ALTER TABLE `lounges_safe`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `market`
--
ALTER TABLE `market`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `objects`
--
ALTER TABLE `objects`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `objecttext`
--
ALTER TABLE `objecttext`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `online_players`
--
ALTER TABLE `online_players`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `playerucp`
--
ALTER TABLE `playerucp`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `player_bans`
--
ALTER TABLE `player_bans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `player_characters`
--
ALTER TABLE `player_characters`
  ADD PRIMARY KEY (`pID`) USING BTREE;

--
-- Indexes for table `player_factionvehicle`
--
ALTER TABLE `player_factionvehicle`
  ADD PRIMARY KEY (`vID`);

--
-- Indexes for table `player_flatstorage`
--
ALTER TABLE `player_flatstorage`
  ADD PRIMARY KEY (`rsItemID`);

--
-- Indexes for table `player_housestorage`
--
ALTER TABLE `player_housestorage`
  ADD PRIMARY KEY (`hsItemID`);

--
-- Indexes for table `player_inventory`
--
ALTER TABLE `player_inventory`
  ADD PRIMARY KEY (`itemID`);

--
-- Indexes for table `player_vehicles`
--
ALTER TABLE `player_vehicles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `police_locker`
--
ALTER TABLE `police_locker`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `public_garage`
--
ALTER TABLE `public_garage`
  ADD PRIMARY KEY (`pgID`);

--
-- Indexes for table `reports`
--
ALTER TABLE `reports`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `rider_safe`
--
ALTER TABLE `rider_safe`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `slotmachine`
--
ALTER TABLE `slotmachine`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `speedcameras`
--
ALTER TABLE `speedcameras`
  ADD PRIMARY KEY (`speedID`);

--
-- Indexes for table `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`tagId`);

--
-- Indexes for table `toys`
--
ALTER TABLE `toys`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `trans_safe`
--
ALTER TABLE `trans_safe`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `trash`
--
ALTER TABLE `trash`
  ADD PRIMARY KEY (`ID`) USING BTREE;

--
-- Indexes for table `uranium`
--
ALTER TABLE `uranium`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `vehicle_object`
--
ALTER TABLE `vehicle_object`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vehicle_storage`
--
ALTER TABLE `vehicle_storage`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `warehouse`
--
ALTER TABLE `warehouse`
  ADD PRIMARY KEY (`warehouseID`);

--
-- Indexes for table `warrants`
--
ALTER TABLE `warrants`
  ADD PRIMARY KEY (`WarrantsID`);

--
-- Indexes for table `weaponsettings`
--
ALTER TABLE `weaponsettings`
  ADD PRIMARY KEY (`Owner`,`WeaponID`),
  ADD UNIQUE KEY `Owner` (`Owner`,`WeaponID`);

--
-- Indexes for table `weapon_factions`
--
ALTER TABLE `weapon_factions`
  ADD PRIMARY KEY (`Owner_ID`,`Slot`);

--
-- Indexes for table `weeds`
--
ALTER TABLE `weeds`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `workshop_safe`
--
ALTER TABLE `workshop_safe`
  ADD PRIMARY KEY (`ID`);

--
-- Indexes for table `workshop_storage`
--
ALTER TABLE `workshop_storage`
  ADD PRIMARY KEY (`ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `actors`
--
ALTER TABLE `actors`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `capres`
--
ALTER TABLE `capres`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `charges`
--
ALTER TABLE `charges`
  MODIFY `ChargesID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `contactID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dropped`
--
ALTER TABLE `dropped`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `ems_safe`
--
ALTER TABLE `ems_safe`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `government_safe`
--
ALTER TABLE `government_safe`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `icons`
--
ALTER TABLE `icons`
  MODIFY `iconID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `illegal_safe`
--
ALTER TABLE `illegal_safe`
  MODIFY `fItemID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `inventory`
--
ALTER TABLE `inventory`
  MODIFY `invID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1614;

--
-- AUTO_INCREMENT for table `invoices`
--
ALTER TABLE `invoices`
  MODIFY `invoiceID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `loglogin`
--
ALTER TABLE `loglogin`
  MODIFY `no` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `objecttext`
--
ALTER TABLE `objecttext`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `playerucp`
--
ALTER TABLE `playerucp`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `player_bans`
--
ALTER TABLE `player_bans`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player_characters`
--
ALTER TABLE `player_characters`
  MODIFY `pID` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `player_factionvehicle`
--
ALTER TABLE `player_factionvehicle`
  MODIFY `vID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player_flatstorage`
--
ALTER TABLE `player_flatstorage`
  MODIFY `rsItemID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player_housestorage`
--
ALTER TABLE `player_housestorage`
  MODIFY `hsItemID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player_inventory`
--
ALTER TABLE `player_inventory`
  MODIFY `itemID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `player_vehicles`
--
ALTER TABLE `player_vehicles`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `police_locker`
--
ALTER TABLE `police_locker`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `reports`
--
ALTER TABLE `reports`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `speedcameras`
--
ALTER TABLE `speedcameras`
  MODIFY `speedID` int(12) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `tags`
--
ALTER TABLE `tags`
  MODIFY `tagId` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2295;

--
-- AUTO_INCREMENT for table `toys`
--
ALTER TABLE `toys`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `trans_safe`
--
ALTER TABLE `trans_safe`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1086;

--
-- AUTO_INCREMENT for table `vehicle_object`
--
ALTER TABLE `vehicle_object`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `vehicle_storage`
--
ALTER TABLE `vehicle_storage`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `warrants`
--
ALTER TABLE `warrants`
  MODIFY `WarrantsID` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `weeds`
--
ALTER TABLE `weeds`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=85348;

--
-- AUTO_INCREMENT for table `workshop_safe`
--
ALTER TABLE `workshop_safe`
  MODIFY `ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
