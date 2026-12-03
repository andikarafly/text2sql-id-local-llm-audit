CREATE DATABASE  IF NOT EXISTS `db_audit_pengadaan` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_audit_pengadaan`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_audit_pengadaan
-- ------------------------------------------------------
-- Server version	8.4.3

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `detail_penawaran_item`
--

DROP TABLE IF EXISTS `detail_penawaran_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_penawaran_item` (
  `id_detail_penawaran` int NOT NULL AUTO_INCREMENT,
  `id_penawaran` int NOT NULL,
  `id_item_paket` int NOT NULL,
  `id_paket` int NOT NULL,
  `harga_penawaran_satuan` decimal(18,2) NOT NULL,
  PRIMARY KEY (`id_detail_penawaran`),
  UNIQUE KEY `uq_detail_penawaran_item` (`id_penawaran`,`id_item_paket`),
  KEY `fk_detail_penawaran_paket` (`id_penawaran`,`id_paket`),
  KEY `fk_detail_item_paket` (`id_item_paket`,`id_paket`),
  CONSTRAINT `fk_detail_item_paket` FOREIGN KEY (`id_item_paket`, `id_paket`) REFERENCES `item_paket_tender` (`id_item_paket`, `id_paket`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_detail_penawaran_paket` FOREIGN KEY (`id_penawaran`, `id_paket`) REFERENCES `penawaran_vendor` (`id_penawaran`, `id_paket`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_detail_harga_positif` CHECK ((`harga_penawaran_satuan` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_penawaran_item`
--

LOCK TABLES `detail_penawaran_item` WRITE;
/*!40000 ALTER TABLE `detail_penawaran_item` DISABLE KEYS */;
INSERT INTO `detail_penawaran_item` VALUES (1,1,1,1,184500000.00),(2,1,2,1,119500000.00),(3,1,3,1,109000000.00),(4,1,4,1,50000000.00),(5,2,1,1,184750000.00),(6,2,2,1,119750000.00),(7,2,3,1,110000000.00),(8,2,4,1,50000000.00),(9,3,1,1,185000000.00),(10,3,2,1,119500000.00),(11,3,3,1,110000000.00),(12,3,4,1,50000000.00),(13,4,5,2,17800000.00),(14,4,6,2,45000000.00),(15,5,5,2,16500000.00),(16,5,6,2,42500000.00),(17,6,7,3,109000000.00),(18,6,8,3,50000000.00),(19,7,9,4,28000000.00),(20,7,10,4,13500000.00),(21,7,11,4,95000000.00),(22,8,9,4,29000000.00),(23,8,10,4,14000000.00),(24,8,11,4,95000000.00),(25,9,9,4,29000000.00),(26,9,10,4,14000000.00),(27,9,11,4,95000000.00),(28,10,9,4,29000000.00),(29,10,10,4,14500000.00),(30,10,11,4,97500000.00),(31,11,9,4,28000000.00),(32,11,10,4,13000000.00),(33,11,11,4,95000000.00),(34,12,9,4,31000000.00),(35,12,10,4,15500000.00),(36,12,11,4,102500000.00),(37,13,12,5,145000000.00),(38,13,13,5,23000000.00),(39,14,12,5,147500000.00),(40,14,13,5,23500000.00),(41,15,12,5,147500000.00),(42,15,13,5,24000000.00),(43,16,12,5,140000000.00),(44,16,13,5,23000000.00),(45,17,12,5,155000000.00),(46,17,13,5,25000000.00),(47,18,14,6,850000000.00),(48,18,15,6,570000000.00),(49,19,14,6,890000000.00),(50,19,15,6,595000000.00),(51,20,14,6,895000000.00),(52,20,15,6,595000000.00),(53,21,14,6,800000000.00),(54,21,15,6,550000000.00),(55,22,14,6,920000000.00),(56,22,15,6,620000000.00),(57,23,16,7,330000000.00),(58,23,17,7,240000000.00),(59,24,16,7,340000000.00),(60,24,17,7,245000000.00),(61,25,16,7,335000000.00),(62,25,17,7,245000000.00),(63,26,16,7,345000000.00),(64,26,17,7,250000000.00),(65,27,18,8,18500000.00),(66,27,19,8,19000000.00),(67,28,18,8,19000000.00),(68,28,19,8,19000000.00),(69,29,18,8,19500000.00),(70,29,19,8,19000000.00),(71,30,18,8,19500000.00),(72,30,19,8,20000000.00),(73,31,20,9,175000000.00),(74,31,21,9,115000000.00),(75,32,22,10,19000000.00),(76,32,23,10,28000000.00),(77,33,22,10,19600000.00),(78,33,23,10,29000000.00),(79,34,24,11,720000000.00),(80,34,25,11,510000000.00),(81,35,24,11,670000000.00),(82,35,25,11,480000000.00),(83,36,24,11,675000000.00),(84,36,25,11,485000000.00),(85,37,24,11,650000000.00),(86,37,25,11,450000000.00),(87,38,26,12,240000000.00),(88,38,27,12,145000000.00),(89,39,26,12,230000000.00),(90,39,27,12,140000000.00),(91,40,26,12,245000000.00),(92,40,27,12,150000000.00),(93,41,28,13,210000000.00),(94,41,29,13,155000000.00),(95,42,28,13,190000000.00),(96,42,29,13,145000000.00),(97,43,28,13,195000000.00),(98,43,29,13,145000000.00),(99,44,34,16,177500000.00),(100,44,35,16,115000000.00),(101,44,36,16,42500000.00),(102,45,34,16,182500000.00),(103,45,35,16,120000000.00),(104,45,36,16,45000000.00),(105,46,34,16,184000000.00),(106,46,35,16,120000000.00),(107,46,36,16,45000000.00);
/*!40000 ALTER TABLE `detail_penawaran_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_paket_tender`
--

DROP TABLE IF EXISTS `item_paket_tender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_paket_tender` (
  `id_item_paket` int NOT NULL AUTO_INCREMENT,
  `id_paket` int NOT NULL,
  `id_barang` int NOT NULL,
  `kuantitas` int NOT NULL,
  `harga_satuan_hps` decimal(18,2) NOT NULL,
  `spesifikasi_teknis` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id_item_paket`),
  UNIQUE KEY `uq_item_paket_barang` (`id_paket`,`id_barang`),
  UNIQUE KEY `uq_item_id_paket` (`id_item_paket`,`id_paket`),
  KEY `fk_item_barang` (`id_barang`),
  CONSTRAINT `fk_item_barang` FOREIGN KEY (`id_barang`) REFERENCES `katalog_barang` (`id_barang`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_item_paket` FOREIGN KEY (`id_paket`) REFERENCES `paket_tender` (`id_paket`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_item_hps_positif` CHECK ((`harga_satuan_hps` > 0)),
  CONSTRAINT `chk_item_kuantitas_positif` CHECK ((`kuantitas` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_paket_tender`
--

LOCK TABLES `item_paket_tender` WRITE;
/*!40000 ALTER TABLE `item_paket_tender` DISABLE KEYS */;
INSERT INTO `item_paket_tender` VALUES (1,1,1,4,185000000.00,'Intel Xeon Silver Dual Socket, 128GB ECC RAM, 4TB NVMe RAID'),(2,1,2,2,120000000.00,'48 Port 10GbE SFP+, Dual Redundant Power Supply'),(3,1,3,2,110000000.00,'Throughput IPS 10 Gbps, Lisensi Security Bundle 3 Tahun'),(4,1,6,1,50000000.00,'Instalasi struktur kabel UTP/FO, pelabelan, dan uji fungsi'),(5,2,4,20,18000000.00,'Core i7 Gen-14, 16GB RAM, 512GB SSD, Layar 24 Inci'),(6,2,5,2,45000000.00,'Kapasitas 10kVA Online Double Conversion'),(7,3,3,2,110000000.00,'Appliance Firewall HA Cluster'),(8,3,6,2,50000000.00,'Konfigurasi kebijakan zero-trust dan migrasi VLAN'),(9,4,7,5,30000000.00,'Storage SAN Dual Controller 48TB NVMe'),(10,4,8,10,15000000.00,'Access Point Wi-Fi 6E PoE++ Indoor'),(11,4,9,2,100000000.00,'Genset Silent 100kVA ATS Panel'),(12,5,10,4,150000000.00,'Patient Monitor 15 Inci ECG SpO2 NIBP'),(13,5,11,10,25000000.00,'Infusion Pump Dual Channel Akurasi 2%'),(14,6,19,1,900000000.00,'Pengaspalan Hotmix AC-WC Tebal 5cm 2.5km'),(15,6,20,1,600000000.00,'Drainase Precast U-Ditch 80x80cm K-350'),(16,7,15,1,350000000.00,'Penyusunan Dokumen Masterplan SPBE 5 Tahun'),(17,7,16,1,250000000.00,'Pendampingan dan Pre-Audit ISO/IEC 27001:2022'),(18,8,12,20,20000000.00,'Kamera ANPR 4K IR 50m IP67'),(19,8,13,10,20000000.00,'Controller ATCS 8-Phase Fiber Optic'),(20,9,23,1,180000000.00,'Layanan Kebersihan 12 Bulan 15 Personel'),(21,9,24,1,120000000.00,'Pengangkutan Limbah B3 Berizin KLHK'),(22,10,14,5,20000000.00,'Laptop Core i7 Gen-14 32GB 1TB SSD'),(23,10,25,2,30000000.00,'Preventive Maintenance Data Center Semesteran'),(24,11,21,1,700000000.00,'Rehabilitasi Atap, Plafon, dan Fasad Gedung'),(25,11,22,1,500000000.00,'Perkuatan Gelagar Baja dan Abutment Jembatan'),(26,12,26,1,250000000.00,'Event Organizer Festival Budaya 3 Hari'),(27,12,27,1,150000000.00,'Produksi 10 Video Promosi 4K dan Kampanye Medsos'),(28,13,17,1,200000000.00,'Blueprint Arsitektur Data Satu Data Daerah'),(29,13,18,1,150000000.00,'Kajian Manajemen Risiko TI ISO 31000'),(30,14,10,2,150000000.00,'Patient Monitor Portable IGD'),(31,14,11,4,25000000.00,'Infusion Pump Standar IGD'),(32,15,28,1,90000000.00,'Pelatihan dan Sertifikasi BNSP 30 ASN'),(33,15,6,1,50000000.00,'Instalasi Rack dan Pengkabelan Lab Komputer'),(34,16,1,2,185000000.00,'Server Rackmount 2U Dual Xeon 128GB RAM'),(35,16,2,1,120000000.00,'Core Switch Layer 3 48-Port SFP+'),(36,16,5,2,45000000.00,'Smart UPS Modular 10kVA');
/*!40000 ALTER TABLE `item_paket_tender` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_item_paket_after_insert` AFTER INSERT ON `item_paket_tender` FOR EACH ROW BEGIN
    UPDATE paket_tender
    SET total_hps = (
        SELECT SUM(kuantitas * harga_satuan_hps)
        FROM item_paket_tender
        WHERE id_paket = NEW.id_paket
    )
    WHERE id_paket = NEW.id_paket;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_item_paket_after_update` AFTER UPDATE ON `item_paket_tender` FOR EACH ROW BEGIN
    UPDATE paket_tender
    SET total_hps = (
        SELECT SUM(kuantitas * harga_satuan_hps)
        FROM item_paket_tender
        WHERE id_paket = NEW.id_paket
    )
    WHERE id_paket = NEW.id_paket;

    IF OLD.id_paket <> NEW.id_paket THEN
        UPDATE paket_tender
        SET total_hps = COALESCE((
            SELECT SUM(kuantitas * harga_satuan_hps)
            FROM item_paket_tender
            WHERE id_paket = OLD.id_paket
        ), total_hps)
        WHERE id_paket = OLD.id_paket;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_item_paket_after_delete` AFTER DELETE ON `item_paket_tender` FOR EACH ROW BEGIN
    UPDATE paket_tender
    SET total_hps = COALESCE((
        SELECT SUM(kuantitas * harga_satuan_hps)
        FROM item_paket_tender
        WHERE id_paket = OLD.id_paket
    ), total_hps)
    WHERE id_paket = OLD.id_paket;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `katalog_barang`
--

DROP TABLE IF EXISTS `katalog_barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `katalog_barang` (
  `id_barang` int NOT NULL AUTO_INCREMENT,
  `kode_barang` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_barang` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` enum('Barang','Jasa Konsultansi','Pekerjaan Konstruksi','Jasa Lainnya') COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga_acuan_standar` decimal(18,2) NOT NULL,
  PRIMARY KEY (`id_barang`),
  UNIQUE KEY `kode_barang` (`kode_barang`),
  CONSTRAINT `chk_katalog_harga_positif` CHECK ((`harga_acuan_standar` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `katalog_barang`
--

LOCK TABLES `katalog_barang` WRITE;
/*!40000 ALTER TABLE `katalog_barang` DISABLE KEYS */;
INSERT INTO `katalog_barang` VALUES (1,'BRG-SRV-001','Server Rackmount 2U Dual Xeon','Barang','Unit',190000000.00),(2,'BRG-NET-002','Core Switch Layer 3 48-Port SFP+','Barang','Unit',125000000.00),(3,'BRG-SEC-003','Next-Gen Firewall Appliance','Barang','Unit',115000000.00),(4,'BRG-WKS-004','PC Workstation All-in-One Core i7','Barang','Unit',18000000.00),(5,'BRG-UPS-005','Smart UPS Modular 10kVA','Barang','Unit',45000000.00),(6,'JSA-INS-006','Jasa Instalasi dan Konfigurasi Rack','Jasa Lainnya','Paket',50000000.00),(7,'BRG-STR-007','Storage SAN Enterprise 48TB NVMe','Barang','Unit',32000000.00),(8,'BRG-APW-008','Access Point Wi-Fi 6E Enterprise','Barang','Unit',15500000.00),(9,'BRG-GEN-009','Generator Set Silent 100kVA','Barang','Unit',105000000.00),(10,'BRG-MED-010','Patient Monitor Multiparameter ICU','Barang','Unit',155000000.00),(11,'BRG-MED-011','Infusion Pump Digital Dual Channel','Barang','Unit',26000000.00),(12,'BRG-CCTV-012','Kamera CCTV ANPR Lalu Lintas 4K','Barang','Unit',21000000.00),(13,'BRG-TRK-013','Panel Kendali ATCS Simpang Jalan','Barang','Unit',21500000.00),(14,'BRG-LPT-014','Laptop Bisnis Core i7 32GB RAM','Barang','Unit',21000000.00),(15,'KSL-IT-015','Jasa Konsultansi Masterplan SPBE','Jasa Konsultansi','Paket',360000000.00),(16,'KSL-AUD-016','Jasa Konsultansi Audit Keamanan ISO 27001','Jasa Konsultansi','Paket',260000000.00),(17,'KSL-SYS-017','Jasa Konsultansi Perancangan Arsitektur Data','Jasa Konsultansi','Paket',210000000.00),(18,'KSL-MAN-018','Jasa Konsultansi Manajemen Risiko TI','Jasa Konsultansi','Paket',155000000.00),(19,'KNS-JLN-019','Pekerjaan Pengaspalan Jalan Hotmix AC-WC','Pekerjaan Konstruksi','Paket',920000000.00),(20,'KNS-DRN-020','Pekerjaan Pembangunan Saluran Drainase U-Ditch','Pekerjaan Konstruksi','Paket',620000000.00),(21,'KNS-GDG-021','Pekerjaan Rehabilitasi Gedung Pelayanan Publik','Pekerjaan Konstruksi','Paket',720000000.00),(22,'KNS-JMB-022','Pekerjaan Perkuatan Struktur Jembatan Kota','Pekerjaan Konstruksi','Paket',520000000.00),(23,'JSA-KBR-023','Jasa Pengelolaan Kebersihan Fasilitas Umum','Jasa Lainnya','Paket',185000000.00),(24,'JSA-SMP-024','Jasa Pengangkutan dan Pemilahan Limbah B3','Jasa Lainnya','Paket',125000000.00),(25,'JSA-MNT-025','Jasa Pemeliharaan Preventif Data Center','Jasa Lainnya','Paket',32000000.00),(26,'JSA-EVT-026','Jasa Penyelenggaraan Festival Budaya Daerah','Jasa Lainnya','Paket',260000000.00),(27,'JSA-PRM-027','Jasa Produksi Konten Promosi Digital Pariwisata','Jasa Lainnya','Paket',155000000.00),(28,'JSA-TRN-028','Jasa Pelatihan Sertifikasi Kompetensi ASN','Jasa Lainnya','Paket',95000000.00);
/*!40000 ALTER TABLE `katalog_barang` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `paket_tender`
--

DROP TABLE IF EXISTS `paket_tender`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `paket_tender` (
  `id_paket` int NOT NULL AUTO_INCREMENT,
  `id_unit` int NOT NULL,
  `kode_tender` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_paket` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `metode_pengadaan` enum('Tender Terbuka','Seleksi','Penunjukan Langsung','Pengadaan Langsung') COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_buka` date NOT NULL,
  `tanggal_tutup` date NOT NULL,
  `total_hps` decimal(18,2) NOT NULL,
  `status_tender` enum('Perencanaan','Pengumuman','Evaluasi','Selesai','Batal') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Perencanaan',
  PRIMARY KEY (`id_paket`),
  UNIQUE KEY `kode_tender` (`kode_tender`),
  KEY `fk_paket_unit` (`id_unit`),
  CONSTRAINT `fk_paket_unit` FOREIGN KEY (`id_unit`) REFERENCES `unit_kerja` (`id_unit`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_paket_hps_positif` CHECK ((`total_hps` > 0)),
  CONSTRAINT `chk_paket_jadwal` CHECK ((`tanggal_tutup` >= `tanggal_buka`))
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `paket_tender`
--

LOCK TABLES `paket_tender` WRITE;
/*!40000 ALTER TABLE `paket_tender` DISABLE KEYS */;
INSERT INTO `paket_tender` VALUES (1,1,'TND-2026-001','Pengadaan Infrastruktur Data Center','Tender Terbuka','2026-02-01','2026-02-15',1250000000.00,'Selesai'),(2,2,'TND-2026-002','Pengadaan Workstation Layanan Publik RSUD','Tender Terbuka','2026-03-01','2026-03-14',450000000.00,'Selesai'),(3,3,'TND-2026-003','Upgrade Keamanan Jaringan Keuangan Daerah','Seleksi','2026-04-01','2026-04-12',320000000.00,'Selesai'),(4,1,'TND-2025-001','Pengadaan Storage dan Jaringan Wi-Fi Kantor Terpadu','Tender Terbuka','2025-03-01','2025-03-20',500000000.00,'Selesai'),(5,2,'TND-2025-002','Pengadaan Alat Kesehatan Ruang ICU RSUD','Tender Terbuka','2025-04-10','2025-04-28',850000000.00,'Selesai'),(6,4,'TND-2025-003','Peningkatan Jalan dan Drainase Kawasan Timur','Tender Terbuka','2025-05-05','2025-05-25',1500000000.00,'Selesai'),(7,5,'TND-2025-004','Konsultansi Masterplan SPBE dan Audit ISO 27001','Seleksi','2025-06-01','2025-06-18',600000000.00,'Selesai'),(8,6,'TND-2025-005','Pengadaan Sistem CCTV ANPR dan ATCS Lalu Lintas','Tender Terbuka','2025-07-01','2025-07-20',600000000.00,'Selesai'),(9,7,'TND-2024-001','Jasa Pengelolaan Kebersihan dan Limbah B3 Terpadu','Penunjukan Langsung','2024-08-01','2024-08-10',300000000.00,'Selesai'),(10,1,'TND-2024-002','Pengadaan Laptop Operasional dan Pemeliharaan DC','Pengadaan Langsung','2024-09-05','2024-09-12',160000000.00,'Selesai'),(11,4,'TND-2026-004','Rehabilitasi Gedung Pelayanan dan Perkuatan Jembatan','Tender Terbuka','2026-05-01','2026-05-20',1200000000.00,'Evaluasi'),(12,8,'TND-2026-005','Penyelenggaraan Festival Budaya dan Promosi Digital','Tender Terbuka','2026-05-10','2026-05-28',400000000.00,'Batal'),(13,1,'TND-2026-006','Konsultansi Arsitektur Data dan Manajemen Risiko TI','Seleksi','2026-06-01','2026-06-18',350000000.00,'Evaluasi'),(14,2,'TND-2026-007','Pengadaan Peralatan Medis Tambahan IGD','Tender Terbuka','2026-07-01','2026-07-20',400000000.00,'Perencanaan'),(15,5,'TND-2026-008','Pelatihan Sertifikasi ASN dan Instalasi Lab Komputer','Pengadaan Langsung','2026-07-10','2026-07-18',140000000.00,'Pengumuman'),(16,1,'TND-2025-006','Perluasan Kapasitas Server dan UPS Data Center','Tender Terbuka','2025-10-01','2025-10-20',580000000.00,'Selesai');
/*!40000 ALTER TABLE `paket_tender` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penawaran_vendor`
--

DROP TABLE IF EXISTS `penawaran_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `penawaran_vendor` (
  `id_penawaran` int NOT NULL AUTO_INCREMENT,
  `id_paket` int NOT NULL,
  `id_vendor` int NOT NULL,
  `waktu_submit` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `total_harga_penawaran` decimal(18,2) NOT NULL,
  `skor_teknis` decimal(5,2) NOT NULL DEFAULT '0.00',
  `skor_harga` decimal(5,2) NOT NULL DEFAULT '0.00',
  `status_evaluasi` enum('Terdaftar','Lulus Administrasi','Gugur Teknis','Lulus Evaluasi','Diskualifikasi') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Terdaftar',
  `is_pemenang` tinyint(1) NOT NULL DEFAULT '0',
  `pemenang_per_paket` int GENERATED ALWAYS AS (if((`is_pemenang` = 1),`id_paket`,NULL)) STORED,
  PRIMARY KEY (`id_penawaran`),
  UNIQUE KEY `uq_penawaran_paket_vendor` (`id_paket`,`id_vendor`),
  UNIQUE KEY `uq_penawaran_id_paket` (`id_penawaran`,`id_paket`),
  UNIQUE KEY `uq_satu_pemenang_per_paket` (`pemenang_per_paket`),
  KEY `fk_penawaran_vendor` (`id_vendor`),
  CONSTRAINT `fk_penawaran_paket` FOREIGN KEY (`id_paket`) REFERENCES `paket_tender` (`id_paket`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `fk_penawaran_vendor` FOREIGN KEY (`id_vendor`) REFERENCES `vendor` (`id_vendor`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_pemenang_lulus_evaluasi` CHECK (((`is_pemenang` = 0) or (`status_evaluasi` = _utf8mb4'Lulus Evaluasi'))),
  CONSTRAINT `chk_penawaran_is_pemenang` CHECK ((`is_pemenang` in (0,1))),
  CONSTRAINT `chk_penawaran_skor_harga` CHECK ((`skor_harga` between 0.00 and 100.00)),
  CONSTRAINT `chk_penawaran_skor_teknis` CHECK ((`skor_teknis` between 0.00 and 100.00)),
  CONSTRAINT `chk_penawaran_total_positif` CHECK ((`total_harga_penawaran` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penawaran_vendor`
--

LOCK TABLES `penawaran_vendor` WRITE;
/*!40000 ALTER TABLE `penawaran_vendor` DISABLE KEYS */;
INSERT INTO `penawaran_vendor` (`id_penawaran`, `id_paket`, `id_vendor`, `waktu_submit`, `total_harga_penawaran`, `skor_teknis`, `skor_harga`, `status_evaluasi`, `is_pemenang`) VALUES (1,1,1,'2026-02-14 09:15:20',1245000000.00,92.50,95.00,'Lulus Evaluasi',1),(2,1,2,'2026-02-14 09:18:45',1248500000.00,84.00,88.00,'Lulus Evaluasi',0),(3,1,3,'2026-02-14 09:22:10',1249000000.00,80.00,85.00,'Gugur Teknis',0),(4,2,1,'2026-03-12 14:10:00',446000000.00,90.00,94.00,'Lulus Evaluasi',1),(5,2,4,'2026-03-13 11:05:00',415000000.00,88.50,96.00,'Gugur Teknis',0),(6,3,1,'2026-04-10 16:00:00',318000000.00,91.00,93.00,'Lulus Evaluasi',1),(7,4,10,'2025-03-18 10:00:00',465000000.00,91.00,94.00,'Lulus Evaluasi',1),(8,4,4,'2025-03-18 11:15:00',475000000.00,86.00,90.00,'Lulus Evaluasi',0),(9,4,16,'2025-03-18 13:30:00',475000000.00,86.00,90.00,'Lulus Evaluasi',0),(10,4,13,'2025-03-19 09:05:00',485000000.00,82.00,85.00,'Lulus Administrasi',0),(11,4,5,'2025-03-19 14:20:00',460000000.00,70.00,95.00,'Diskualifikasi',0),(12,4,3,'2025-03-19 15:45:00',515000000.00,78.00,60.00,'Gugur Teknis',0),(13,5,6,'2025-04-25 09:30:00',810000000.00,94.00,92.00,'Lulus Evaluasi',1),(14,5,14,'2025-04-26 10:15:00',825000000.00,87.00,89.00,'Lulus Evaluasi',0),(15,5,15,'2025-04-26 10:20:00',830000000.00,85.00,88.00,'Lulus Evaluasi',0),(16,5,12,'2025-04-27 11:00:00',790000000.00,65.00,96.00,'Diskualifikasi',0),(17,5,10,'2025-04-27 16:00:00',870000000.00,80.00,55.00,'Gugur Teknis',0),(18,6,7,'2025-05-22 08:45:00',1420000000.00,93.00,91.00,'Lulus Evaluasi',1),(19,6,8,'2025-05-23 09:10:00',1485000000.00,84.00,82.00,'Lulus Evaluasi',0),(20,6,9,'2025-05-23 09:14:00',1490000000.00,83.00,81.00,'Lulus Evaluasi',0),(21,6,17,'2025-05-24 13:00:00',1350000000.00,60.00,95.00,'Diskualifikasi',0),(22,6,13,'2025-05-24 15:30:00',1540000000.00,75.00,50.00,'Gugur Teknis',0),(23,7,11,'2025-06-15 10:00:00',570000000.00,92.00,90.00,'Lulus Evaluasi',1),(24,7,16,'2025-06-15 10:05:00',585000000.00,85.00,86.00,'Lulus Evaluasi',0),(25,7,4,'2025-06-16 14:00:00',580000000.00,88.00,88.00,'Lulus Evaluasi',0),(26,7,10,'2025-06-17 09:30:00',595000000.00,79.00,80.00,'Gugur Teknis',0),(27,8,4,'2025-07-17 11:00:00',560000000.00,91.50,93.50,'Lulus Evaluasi',1),(28,8,10,'2025-07-18 09:20:00',570000000.00,89.00,91.00,'Lulus Evaluasi',0),(29,8,13,'2025-07-18 14:40:00',580000000.00,84.00,87.00,'Lulus Evaluasi',0),(30,8,3,'2025-07-19 10:10:00',590000000.00,76.00,82.00,'Gugur Teknis',0),(31,9,14,'2024-08-08 10:00:00',290000000.00,90.00,92.00,'Lulus Evaluasi',1),(32,10,4,'2024-09-10 09:00:00',151000000.00,90.50,94.00,'Lulus Evaluasi',1),(33,10,16,'2024-09-11 11:00:00',156000000.00,85.00,89.00,'Lulus Evaluasi',0),(34,11,7,'2026-05-18 09:00:00',1230000000.00,80.00,58.00,'Lulus Administrasi',0),(35,11,8,'2026-05-18 10:30:00',1150000000.00,88.00,90.00,'Lulus Evaluasi',0),(36,11,9,'2026-05-18 10:35:00',1160000000.00,87.00,89.00,'Lulus Evaluasi',0),(37,11,17,'2026-05-19 13:15:00',1100000000.00,0.00,0.00,'Terdaftar',0),(38,12,18,'2026-05-25 10:00:00',385000000.00,86.00,90.00,'Lulus Administrasi',0),(39,12,12,'2026-05-26 11:30:00',370000000.00,50.00,92.00,'Diskualifikasi',0),(40,12,15,'2026-05-27 14:00:00',395000000.00,0.00,0.00,'Terdaftar',0),(41,13,11,'2026-06-15 09:45:00',365000000.00,88.00,62.00,'Lulus Administrasi',0),(42,13,16,'2026-06-16 11:20:00',335000000.00,89.00,91.00,'Lulus Evaluasi',0),(43,13,10,'2026-06-17 15:00:00',340000000.00,0.00,0.00,'Terdaftar',0),(44,16,10,'2025-10-17 09:00:00',555000000.00,93.00,94.00,'Lulus Evaluasi',1),(45,16,1,'2025-10-18 10:15:00',575000000.00,90.00,88.00,'Lulus Evaluasi',0),(46,16,3,'2025-10-19 14:30:00',578000000.00,82.00,85.00,'Gugur Teknis',0);
/*!40000 ALTER TABLE `penawaran_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengurus_vendor`
--

DROP TABLE IF EXISTS `pengurus_vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengurus_vendor` (
  `id_pengurus` int NOT NULL AUTO_INCREMENT,
  `id_vendor` int NOT NULL,
  `nik_ktp` char(16) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_lengkap` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` enum('Direktur Utama','Direktur','Komisaris Utama','Komisaris','Pemilik Manfaat') COLLATE utf8mb4_unicode_ci NOT NULL,
  `persentase_saham` decimal(5,2) NOT NULL DEFAULT '0.00',
  PRIMARY KEY (`id_pengurus`),
  UNIQUE KEY `uq_pengurus_vendor_nik` (`id_vendor`,`nik_ktp`),
  KEY `idx_pengurus_nik` (`nik_ktp`),
  CONSTRAINT `fk_pengurus_vendor` FOREIGN KEY (`id_vendor`) REFERENCES `vendor` (`id_vendor`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `chk_pengurus_nik_16digit` CHECK (regexp_like(`nik_ktp`,_utf8mb4'^[0-9]{16}$')),
  CONSTRAINT `chk_pengurus_saham_range` CHECK ((`persentase_saham` between 0.00 and 100.00))
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengurus_vendor`
--

LOCK TABLES `pengurus_vendor` WRITE;
/*!40000 ALTER TABLE `pengurus_vendor` DISABLE KEYS */;
INSERT INTO `pengurus_vendor` VALUES (1,1,'3578011205800001','Budi Santoso','Direktur Utama',70.00),(2,1,'3578012208850002','Rina Kartika','Komisaris',30.00),(3,2,'3578021503900003','Dedi Kurniawan','Direktur Utama',100.00),(4,3,'3578011205800001','Budi Santoso','Komisaris Utama',65.00),(5,3,'3578041011820004','Agus Setiawan','Direktur Utama',35.00),(6,4,'3374010506790005','Wahyu Hidayat','Direktur Utama',100.00),(7,5,'3573011807840006','Hendra Kusuma','Direktur Utama',100.00),(8,2,'3578022004910007','Siti Rahayu','Komisaris',0.00),(9,4,'3374011109830008','Eko Prasetyo','Direktur',0.00),(10,5,'3573012502860009','Dewi Anggraini','Pemilik Manfaat',0.00),(11,6,'3273011405780010','Dr. Iwan Setiawan','Direktur Utama',60.00),(12,6,'3273011808820011','Maya Kusuma','Direktur',25.00),(13,6,'3273010203750012','H. Ridwan Kamiluddin','Komisaris Utama',15.00),(14,7,'3174011001760013','Ir. Teguh Santosa','Direktur Utama',55.00),(15,7,'3174012207800014','Lina Marlina','Komisaris',45.00),(16,8,'3471011506810015','Slamet Riyadi','Direktur Utama',75.00),(17,8,'3471012809850016','Nugroho Wibowo','Pemilik Manfaat',25.00),(18,9,'3471011506810015','Slamet Riyadi','Komisaris Utama',60.00),(19,9,'3471020411880017','Bayu Aji','Direktur Utama',40.00),(20,10,'7371011203830018','Andi Baso','Direktur Utama',80.00),(21,10,'7371011907870019','Nurul Hikmah','Direktur',20.00),(22,11,'1271010804790020','Pardamean Siregar','Direktur Utama',50.00),(23,11,'1271011610840021','Rina Nasution','Komisaris',50.00),(24,12,'5171012105820022','I Made Putra','Direktur Utama',100.00),(25,12,'5171013008860023','Ni Luh Sari','Direktur',0.00),(26,13,'6471010902770024','Rahmat Hidayat','Direktur Utama',70.00),(27,13,'6471011406810025','Yuniarti','Komisaris Utama',30.00),(28,14,'3275011703800026','Darmawan Putra','Direktur Utama',65.00),(29,14,'3275012309840027','Fitriani','Direktur',35.00),(30,15,'3275021105850028','Joko Susilo','Direktur Utama',100.00),(31,15,'3275021912890029','Sari Indah','Komisaris',0.00),(32,16,'1271010804790020','Pardamean Siregar','Pemilik Manfaat',40.00),(33,16,'3374020708820030','Tri Wahyudi','Direktur Utama',60.00),(34,17,'3578051301790031','Mulyono','Direktur Utama',80.00),(35,17,'3578052604830032','Sri Wahyuni','Komisaris',20.00),(36,18,'3273021807860033','Raka Permana','Direktur Utama',55.00),(37,18,'3273022911900034','Gita Savitri','Direktur',45.00),(38,19,'3174020506800035','Anton Wijaya','Direktur Utama',100.00),(39,19,'3174021409840036','Vina Melati','Komisaris',0.00),(40,20,'3471032203870037','Dimas Anggara','Direktur Utama',70.00),(41,20,'3471030810910038','Putri Handayani','Komisaris Utama',30.00);
/*!40000 ALTER TABLE `pengurus_vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `temuan_audit`
--

DROP TABLE IF EXISTS `temuan_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temuan_audit` (
  `id_temuan` int NOT NULL AUTO_INCREMENT,
  `id_paket` int NOT NULL,
  `id_vendor_terlapor` int DEFAULT NULL,
  `kode_red_flag` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uraian_temuan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tingkat_risiko` enum('Rendah','Sedang','Tinggi','Kritis') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Sedang',
  `status_tindak_lanjut` enum('Baru','Dalam Pemeriksaan','Terverifikasi','Selesai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Baru',
  `tanggal_temuan` date NOT NULL,
  `dicatat_oleh` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT (current_user()),
  PRIMARY KEY (`id_temuan`),
  KEY `fk_temuan_paket` (`id_paket`),
  KEY `fk_temuan_vendor` (`id_vendor_terlapor`),
  KEY `idx_temuan_risiko_status` (`tingkat_risiko`,`status_tindak_lanjut`),
  CONSTRAINT `fk_temuan_paket` FOREIGN KEY (`id_paket`) REFERENCES `paket_tender` (`id_paket`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_temuan_vendor` FOREIGN KEY (`id_vendor_terlapor`) REFERENCES `vendor` (`id_vendor`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `temuan_audit`
--

LOCK TABLES `temuan_audit` WRITE;
/*!40000 ALTER TABLE `temuan_audit` DISABLE KEYS */;
INSERT INTO `temuan_audit` VALUES (1,1,2,'RF-01-ALAMAT','CV Mitra Sinar Abadi memiliki alamat kantor (Jl. Raya Darmo No. 88, Surabaya) dan nomor telepon (031-5678999) yang sama persis dengan peserta pemenang PT Sinar Teknologi Nusantara pada paket TND-2026-001.','Kritis','Dalam Pemeriksaan','2026-02-25','usr_auditor@localhost'),(2,1,3,'RF-02-PENGURUS','Ditemukan afiliasi pengurus rangkap atas nama Budi Santoso (NIK 3578011205800001) yang menjabat Direktur Utama di PT Sinar Teknologi Nusantara (70% saham) sekaligus Komisaris Utama di PT Garda Digital Mandiri (65% saham) pada paket TND-2026-001.','Tinggi','Terverifikasi','2026-02-26','usr_auditor@localhost'),(3,1,NULL,'RF-03-HPS','Seluruh tiga penawaran yang masuk pada paket TND-2026-001 berada pada rentang 99.60% hingga 99.92% dari nilai Total HPS (Rp 1.250.000.000), mengindikasikan rincian HPS telah bocor sebelum penutupan lelang.','Tinggi','Dalam Pemeriksaan','2026-02-27','usr_auditor@localhost'),(4,3,1,'RF-04-MONOPOLI','PT Sinar Teknologi Nusantara memenangkan seluruh 3 paket tender lintas satuan kerja (TND-2026-001, TND-2026-002, dan TND-2026-003) dengan tingkat kemenangan 100%.','Sedang','Baru','2026-04-18','usr_auditor@localhost'),(5,4,5,'RF-05-BLACKLIST','CV Karya Jaringan Terpadu yang berstatus daftar hitam tetap mendaftar dan mengajukan penawaran pada paket TND-2025-001.','Tinggi','Selesai','2025-03-22','Rudi Hartono, S.E., Ak.'),(6,4,NULL,'RF-06-SKORKEMBAR','Ditemukan dua peserta (PT Solusi Integrasi Prima dan PT Jateng Teknologi Cerdas) dengan harga dan skor evaluasi identik; perlu verifikasi kertas kerja pokja.','Rendah','Selesai','2025-03-25','Dewi Lestari, M.Ak.'),(7,5,14,'RF-01-TELEPON','PT Bekasi Prima Logistik dan CV Patriot Sarana Utama menggunakan nomor telepon kantor identik (021-8844550) serta mengirim penawaran berselang 5 menit pada TND-2025-002.','Kritis','Terverifikasi','2025-05-02','Fajar Nugroho, CFE'),(8,5,12,'RF-05-BLACKLIST','CV Dewata Indah Lestari yang masuk daftar hitam mengajukan penawaran di bawah 93% HPS pada paket TND-2025-002 dan telah didiskualifikasi.','Tinggi','Selesai','2025-05-03','Rudi Hartono, S.E., Ak.'),(9,6,8,'RF-01-ALAMAT','CV Pilar Bangun Persada dan PT Jogja Karya Infrastruktur berbagi alamat kantor identik di Jl. Malioboro No. 112, Yogyakarta pada paket konstruksi TND-2025-003.','Kritis','Terverifikasi','2025-05-30','Fajar Nugroho, CFE'),(10,6,9,'RF-02-PENGURUS','Pengurus atas nama Slamet Riyadi (NIK 3471011506810015) tercatat sebagai Direktur Utama di CV Pilar Bangun Persada sekaligus Komisaris Utama di PT Jogja Karya Infrastruktur.','Kritis','Dalam Pemeriksaan','2025-05-30','Fajar Nugroho, CFE'),(11,6,17,'RF-05-BLACKLIST','CV Surya Abadi Konstruksi tetap mengunggah dokumen penawaran meski berstatus blacklist pada paket TND-2025-003.','Sedang','Selesai','2025-06-01','Nadia Putri, S.H.'),(12,7,11,'RF-02-PENGURUS','Pardamean Siregar (NIK 1271010804790020) terdeteksi sebagai Direktur Utama di PT Andalas Konsultan Mandiri sekaligus Pemilik Manfaat di PT Jateng Teknologi Cerdas pada paket TND-2025-004.','Tinggi','Terverifikasi','2025-06-25','Dewi Lestari, M.Ak.'),(13,8,NULL,'RF-07-SPESIFIKASI','Spesifikasi teknis kamera ANPR pada paket TND-2025-005 mengarah pada satu merek tertentu sehingga mempersempit persaingan.','Sedang','Selesai','2025-07-28','Nadia Putri, S.H.'),(14,9,NULL,'RF-08-METODE','Penggunaan metode Penunjukan Langsung pada paket TND-2024-001 belum dilengkapi justifikasi keadaan darurat yang memadai dari PPK.','Sedang','Selesai','2024-08-20','Rudi Hartono, S.E., Ak.'),(15,11,8,'RF-01-ALAMAT','Indikasi persekongkolan berulang antara CV Pilar Bangun Persada dan PT Jogja Karya Infrastruktur yang kembali ikut bersama pada paket TND-2026-004.','Kritis','Baru','2026-05-22','Fajar Nugroho, CFE'),(16,11,17,'RF-05-BLACKLIST','Sistem menerima pendaftaran CV Surya Abadi Konstruksi yang masih berstatus blacklist pada paket TND-2026-004; perlu pengecekan integrasi daftar hitam.','Tinggi','Dalam Pemeriksaan','2026-05-23','Dewi Lestari, M.Ak.'),(17,12,NULL,'RF-09-BATAL','Pembatalan paket TND-2026-005 setelah penutupan penawaran disebabkan perubahan alokasi anggaran mendadak tanpa berita acara rapat yang lengkap.','Rendah','Dalam Pemeriksaan','2026-06-02','Nadia Putri, S.H.'),(18,13,11,'RF-10-OVERHPS','Penawaran PT Andalas Konsultan Mandiri melebihi total HPS paket TND-2026-006 namun belum langsung digugurkan pada tahap awal evaluasi.','Sedang','Baru','2026-06-20','Rudi Hartono, S.E., Ak.'),(19,16,1,'RF-03-HPS','Penawaran PT Sinar Teknologi Nusantara dan PT Garda Digital Mandiri pada paket TND-2025-006 berada di atas 99% nilai HPS.','Tinggi','Terverifikasi','2025-10-28','Dewi Lestari, M.Ak.'),(20,2,NULL,'RF-11-DOKUMEN','Kelengkapan arsip berita acara serah terima hasil pekerjaan paket TND-2026-002 belum diunggah sepenuhnya ke repositori audit.','Rendah','Baru','2026-04-05','Nadia Putri, S.H.');
/*!40000 ALTER TABLE `temuan_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `unit_kerja`
--

DROP TABLE IF EXISTS `unit_kerja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `unit_kerja` (
  `id_unit` int NOT NULL AUTO_INCREMENT,
  `kode_unit` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_unit` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_kepala` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pagu_tahunan` decimal(18,2) NOT NULL,
  PRIMARY KEY (`id_unit`),
  UNIQUE KEY `kode_unit` (`kode_unit`),
  CONSTRAINT `chk_unit_pagu_positif` CHECK ((`pagu_tahunan` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `unit_kerja`
--

LOCK TABLES `unit_kerja` WRITE;
/*!40000 ALTER TABLE `unit_kerja` DISABLE KEYS */;
INSERT INTO `unit_kerja` VALUES (1,'UK-KOM-01','Dinas Komunikasi dan Informatika','Dr. Hendra Wijaya, M.T.',15000000000.00),(2,'UK-KES-02','Dinas Kesehatan Kota','dr. Siti Aminah, M.Kes.',25000000000.00),(3,'UK-KEU-03','Badan Pengelolaan Keuangan Daerah','Ir. Bambang Prakoso, M.M.',10000000000.00),(4,'UK-PUPR-04','Dinas Pekerjaan Umum dan Penataan Ruang','Ir. Gunawan Wibisono, M.T.',45000000000.00),(5,'UK-DIK-05','Dinas Pendidikan dan Kebudayaan','Dra. Ratna Sari Dewi, M.Pd.',30000000000.00),(6,'UK-HUB-06','Dinas Perhubungan Kota','Drs. Arifin Hakim, M.Si.',18000000000.00),(7,'UK-LHK-07','Dinas Lingkungan Hidup dan Kebersihan','Ir. Lestari Ningrum, M.Ling.',12000000000.00),(8,'UK-PAR-08','Dinas Pariwisata dan Ekonomi Kreatif','Bagus Pratama, S.Sos., M.M.',9500000000.00);
/*!40000 ALTER TABLE `unit_kerja` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_evaluasi_penawaran_hps`
--

DROP TABLE IF EXISTS `v_evaluasi_penawaran_hps`;
/*!50001 DROP VIEW IF EXISTS `v_evaluasi_penawaran_hps`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_evaluasi_penawaran_hps` AS SELECT 
 1 AS `id_penawaran`,
 1 AS `kode_tender`,
 1 AS `nama_paket`,
 1 AS `id_vendor`,
 1 AS `nama_vendor`,
 1 AS `total_hps`,
 1 AS `total_harga_penawaran`,
 1 AS `selisih_terhadap_hps`,
 1 AS `rasio_terhadap_hps_persen`,
 1 AS `skor_teknis`,
 1 AS `skor_harga`,
 1 AS `status_evaluasi`,
 1 AS `is_pemenang`,
 1 AS `indikator_kewajaran_harga`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_nota_penawaran_vendor`
--

DROP TABLE IF EXISTS `v_nota_penawaran_vendor`;
/*!50001 DROP VIEW IF EXISTS `v_nota_penawaran_vendor`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_nota_penawaran_vendor` AS SELECT 
 1 AS `id_detail_penawaran`,
 1 AS `kode_tender`,
 1 AS `nama_vendor`,
 1 AS `kode_barang`,
 1 AS `nama_barang`,
 1 AS `kuantitas`,
 1 AS `harga_satuan_hps`,
 1 AS `harga_penawaran_satuan`,
 1 AS `selisih_satuan_hps`,
 1 AS `subtotal_penawaran_item`,
 1 AS `total_harga_penawaran`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_nota_rincian_hps_tender`
--

DROP TABLE IF EXISTS `v_nota_rincian_hps_tender`;
/*!50001 DROP VIEW IF EXISTS `v_nota_rincian_hps_tender`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_nota_rincian_hps_tender` AS SELECT 
 1 AS `id_paket`,
 1 AS `kode_tender`,
 1 AS `nama_paket`,
 1 AS `satuan_kerja`,
 1 AS `status_tender`,
 1 AS `id_item_paket`,
 1 AS `kode_barang`,
 1 AS `nama_barang`,
 1 AS `satuan`,
 1 AS `spesifikasi_teknis`,
 1 AS `kuantitas`,
 1 AS `harga_satuan_hps`,
 1 AS `subtotal_hps_item`,
 1 AS `total_hps_paket`,
 1 AS `persentase_porsi_hps`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_profil_vendor_publik`
--

DROP TABLE IF EXISTS `v_profil_vendor_publik`;
/*!50001 DROP VIEW IF EXISTS `v_profil_vendor_publik`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_profil_vendor_publik` AS SELECT 
 1 AS `id_vendor`,
 1 AS `npwp`,
 1 AS `nama_vendor`,
 1 AS `kota`,
 1 AS `nama_bank`,
 1 AS `nomor_rekening_masked`,
 1 AS `status_blacklist`,
 1 AS `nama_pengurus`,
 1 AS `jabatan`,
 1 AS `persentase_saham`,
 1 AS `nik_ktp_masked`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_ringkasan_temuan_audit`
--

DROP TABLE IF EXISTS `v_ringkasan_temuan_audit`;
/*!50001 DROP VIEW IF EXISTS `v_ringkasan_temuan_audit`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_ringkasan_temuan_audit` AS SELECT 
 1 AS `id_temuan`,
 1 AS `kode_tender`,
 1 AS `nama_paket`,
 1 AS `pihak_terlapor`,
 1 AS `kode_red_flag`,
 1 AS `tingkat_risiko`,
 1 AS `status_tindak_lanjut`,
 1 AS `uraian_temuan`,
 1 AS `tanggal_temuan`,
 1 AS `dicatat_oleh`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `vendor`
--

DROP TABLE IF EXISTS `vendor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vendor` (
  `id_vendor` int NOT NULL AUTO_INCREMENT,
  `npwp` char(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_vendor` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_kantor` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kota` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telepon` varchar(25) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor_rekening` varchar(35) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_bank` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_blacklist` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id_vendor`),
  UNIQUE KEY `npwp` (`npwp`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_vendor_alamat` (`alamat_kantor`),
  KEY `idx_vendor_telepon` (`telepon`),
  KEY `idx_vendor_rekening` (`nomor_rekening`),
  CONSTRAINT `chk_vendor_blacklist` CHECK ((`status_blacklist` in (0,1)))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vendor`
--

LOCK TABLES `vendor` WRITE;
/*!40000 ALTER TABLE `vendor` DISABLE KEYS */;
INSERT INTO `vendor` VALUES (1,'01.234.567.8-601.000','PT Sinar Teknologi Nusantara','Jl. Raya Darmo No. 88, Surabaya','Surabaya','031-5678999','info@sinarteknologi.co.id','1400098765432','Bank Mandiri',0),(2,'02.345.678.9-601.000','CV Mitra Sinar Abadi','Jl. Raya Darmo No. 88, Surabaya','Surabaya','031-5678999','admin@mitrasinar.co.id','1400011223344','Bank Mandiri',0),(3,'03.456.789.0-612.000','PT Garda Digital Mandiri','Jl. Ahmad Yani No. 120, Surabaya','Surabaya','031-8291000','kontak@gardadigital.id','0881234567','BCA',0),(4,'04.567.890.1-504.000','PT Solusi Integrasi Prima','Jl. Pemuda No. 45, Semarang','Semarang','024-3546789','tender@solusiprima.co.id','00987654321','BNI',0),(5,'05.678.901.2-401.000','CV Karya Jaringan Terpadu','Jl. Soekarno Hatta No. 19, Malang','Malang','0341-491234','karyajaringan@gmail.com','7788990011','BRI',1),(6,'06.789.012.3-421.000','PT Nusantara Medika Sejahtera','Jl. Asia Afrika No. 40, Bandung','Bandung','022-4231100','tender@nusantaramedika.co.id','1300055443322','Bank Mandiri',0),(7,'07.890.123.4-012.000','PT Cipta Konstruksi Utama','Jl. TB Simatupang Kav. 18, Jakarta Selatan','Jakarta Selatan','021-7889012','kontak@ciptakonstruksi.co.id','0201122334455','BNI',0),(8,'08.901.234.5-541.000','CV Pilar Bangun Persada','Jl. Malioboro No. 112, Yogyakarta','Yogyakarta','0274-512300','admin@pilarbangun.id','0378899001','BCA',0),(9,'09.012.345.6-541.000','PT Jogja Karya Infrastruktur','Jl. Malioboro No. 112, Yogyakarta','Yogyakarta','0274-512399','info@jogjakarya.co.id','0378899002','BCA',0),(10,'10.123.456.7-801.000','PT Celebes Solusi Digital','Jl. Pettarani No. 55, Makassar','Makassar','0411-445566','sales@celebessolusi.id','1520099887766','Bank Mandiri',0),(11,'11.234.567.8-121.000','PT Andalas Konsultan Mandiri','Jl. Sudirman No. 210, Medan','Medan','061-4567890','hello@andalaskonsultan.co.id','005544332211','BRI',0),(12,'12.345.678.9-901.000','CV Dewata Indah Lestari','Jl. Sunset Road No. 77, Denpasar','Denpasar','0361-889900','dewataindah@mail.id','0409988776','BCA',1),(13,'13.456.789.0-721.000','PT Borneo Energi Sistem','Jl. Jenderal Sudirman No. 33, Balikpapan','Balikpapan','0542-731234','info@borneoenergi.co.id','1490011223344','Bank Mandiri',0),(14,'14.567.890.1-432.000','PT Bekasi Prima Logistik','Jl. Ahmad Yani No. 15, Bekasi','Bekasi','021-8844550','ops@bekasiprima.co.id','0192837465','BNI',0),(15,'15.678.901.2-432.000','CV Patriot Sarana Utama','Jl. Cut Meutia No. 90, Bekasi','Bekasi','021-8844550','admin@patriotsarana.id','0192837499','BNI',0),(16,'16.789.012.3-504.000','PT Jateng Teknologi Cerdas','Jl. Pandanaran No. 62, Semarang','Semarang','024-8312200','tender@jatengcerdas.co.id','00887766554','BRI',0),(17,'17.890.123.4-601.000','CV Surya Abadi Konstruksi','Jl. Basuki Rahmat No. 14, Surabaya','Surabaya','031-5341122','suryaabadi.kns@mail.id','1400077665544','Bank Mandiri',1),(18,'18.901.234.5-421.000','PT Parahyangan Kreatif Media','Jl. Braga No. 28, Bandung','Bandung','022-4209988','halo@parahyangankreatif.id','0112233445','Bank BJB',0),(19,'19.012.345.6-012.000','CV Sinar Palsu Niaga','Jl. Fatmawati No. 5, Jakarta Selatan','Jakarta Selatan','021-7501122','sinarpalsu@mail.id','0209988771','BCA',1),(20,'20.123.456.7-541.000','PT Mataram Inovasi Baru','Jl. Kaliurang KM 7, Yogyakarta','Yogyakarta','0274-881234','kontak@mataraminovasi.co.id','1370044556677','Bank Mandiri',0);
/*!40000 ALTER TABLE `vendor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `v_evaluasi_penawaran_hps`
--

/*!50001 DROP VIEW IF EXISTS `v_evaluasi_penawaran_hps`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_evaluasi_penawaran_hps` AS select `pv`.`id_penawaran` AS `id_penawaran`,`pt`.`kode_tender` AS `kode_tender`,`pt`.`nama_paket` AS `nama_paket`,`v`.`id_vendor` AS `id_vendor`,`v`.`nama_vendor` AS `nama_vendor`,`pt`.`total_hps` AS `total_hps`,`pv`.`total_harga_penawaran` AS `total_harga_penawaran`,(`pt`.`total_hps` - `pv`.`total_harga_penawaran`) AS `selisih_terhadap_hps`,round(((`pv`.`total_harga_penawaran` / `pt`.`total_hps`) * 100),2) AS `rasio_terhadap_hps_persen`,`pv`.`skor_teknis` AS `skor_teknis`,`pv`.`skor_harga` AS `skor_harga`,`pv`.`status_evaluasi` AS `status_evaluasi`,`pv`.`is_pemenang` AS `is_pemenang`,(case when ((`pv`.`total_harga_penawaran` / `pt`.`total_hps`) >= 0.98) then 'RED FLAG: Mendekati HPS (>=98%)' when ((`pv`.`total_harga_penawaran` / `pt`.`total_hps`) < 0.80) then 'RED FLAG: Terlalu Rendah (<80%)' else 'Wajar' end) AS `indikator_kewajaran_harga` from ((`penawaran_vendor` `pv` join `paket_tender` `pt` on((`pv`.`id_paket` = `pt`.`id_paket`))) join `vendor` `v` on((`pv`.`id_vendor` = `v`.`id_vendor`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_nota_penawaran_vendor`
--

/*!50001 DROP VIEW IF EXISTS `v_nota_penawaran_vendor`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_nota_penawaran_vendor` AS select `dpi`.`id_detail_penawaran` AS `id_detail_penawaran`,`pt`.`kode_tender` AS `kode_tender`,`v`.`nama_vendor` AS `nama_vendor`,`kb`.`kode_barang` AS `kode_barang`,`kb`.`nama_barang` AS `nama_barang`,`ipt`.`kuantitas` AS `kuantitas`,`ipt`.`harga_satuan_hps` AS `harga_satuan_hps`,`dpi`.`harga_penawaran_satuan` AS `harga_penawaran_satuan`,(`ipt`.`harga_satuan_hps` - `dpi`.`harga_penawaran_satuan`) AS `selisih_satuan_hps`,(`ipt`.`kuantitas` * `dpi`.`harga_penawaran_satuan`) AS `subtotal_penawaran_item`,`pv`.`total_harga_penawaran` AS `total_harga_penawaran` from (((((`detail_penawaran_item` `dpi` join `penawaran_vendor` `pv` on(((`dpi`.`id_penawaran` = `pv`.`id_penawaran`) and (`dpi`.`id_paket` = `pv`.`id_paket`)))) join `paket_tender` `pt` on((`dpi`.`id_paket` = `pt`.`id_paket`))) join `vendor` `v` on((`pv`.`id_vendor` = `v`.`id_vendor`))) join `item_paket_tender` `ipt` on(((`dpi`.`id_item_paket` = `ipt`.`id_item_paket`) and (`dpi`.`id_paket` = `ipt`.`id_paket`)))) join `katalog_barang` `kb` on((`ipt`.`id_barang` = `kb`.`id_barang`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_nota_rincian_hps_tender`
--

/*!50001 DROP VIEW IF EXISTS `v_nota_rincian_hps_tender`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_nota_rincian_hps_tender` AS select `pt`.`id_paket` AS `id_paket`,`pt`.`kode_tender` AS `kode_tender`,`pt`.`nama_paket` AS `nama_paket`,`uk`.`nama_unit` AS `satuan_kerja`,`pt`.`status_tender` AS `status_tender`,`ipt`.`id_item_paket` AS `id_item_paket`,`kb`.`kode_barang` AS `kode_barang`,`kb`.`nama_barang` AS `nama_barang`,`kb`.`satuan` AS `satuan`,`ipt`.`spesifikasi_teknis` AS `spesifikasi_teknis`,`ipt`.`kuantitas` AS `kuantitas`,`ipt`.`harga_satuan_hps` AS `harga_satuan_hps`,(`ipt`.`kuantitas` * `ipt`.`harga_satuan_hps`) AS `subtotal_hps_item`,`pt`.`total_hps` AS `total_hps_paket`,round((((`ipt`.`kuantitas` * `ipt`.`harga_satuan_hps`) / `pt`.`total_hps`) * 100),2) AS `persentase_porsi_hps` from (((`paket_tender` `pt` join `unit_kerja` `uk` on((`pt`.`id_unit` = `uk`.`id_unit`))) join `item_paket_tender` `ipt` on((`pt`.`id_paket` = `ipt`.`id_paket`))) join `katalog_barang` `kb` on((`ipt`.`id_barang` = `kb`.`id_barang`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_profil_vendor_publik`
--

/*!50001 DROP VIEW IF EXISTS `v_profil_vendor_publik`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_profil_vendor_publik` AS select `v`.`id_vendor` AS `id_vendor`,`v`.`npwp` AS `npwp`,`v`.`nama_vendor` AS `nama_vendor`,`v`.`kota` AS `kota`,`v`.`nama_bank` AS `nama_bank`,concat('****-****-',right(`v`.`nomor_rekening`,4)) AS `nomor_rekening_masked`,`v`.`status_blacklist` AS `status_blacklist`,`pv`.`nama_lengkap` AS `nama_pengurus`,`pv`.`jabatan` AS `jabatan`,`pv`.`persentase_saham` AS `persentase_saham`,concat(left(`pv`.`nik_ktp`,4),'********',right(`pv`.`nik_ktp`,4)) AS `nik_ktp_masked` from (`vendor` `v` join `pengurus_vendor` `pv` on((`v`.`id_vendor` = `pv`.`id_vendor`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_ringkasan_temuan_audit`
--

/*!50001 DROP VIEW IF EXISTS `v_ringkasan_temuan_audit`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_ringkasan_temuan_audit` AS select `ta`.`id_temuan` AS `id_temuan`,`pt`.`kode_tender` AS `kode_tender`,`pt`.`nama_paket` AS `nama_paket`,coalesce(`v`.`nama_vendor`,'Seluruh Peserta / Evaluasi Paket Internal') AS `pihak_terlapor`,`ta`.`kode_red_flag` AS `kode_red_flag`,`ta`.`tingkat_risiko` AS `tingkat_risiko`,`ta`.`status_tindak_lanjut` AS `status_tindak_lanjut`,`ta`.`uraian_temuan` AS `uraian_temuan`,`ta`.`tanggal_temuan` AS `tanggal_temuan`,`ta`.`dicatat_oleh` AS `dicatat_oleh` from ((`temuan_audit` `ta` join `paket_tender` `pt` on((`ta`.`id_paket` = `pt`.`id_paket`))) left join `vendor` `v` on((`ta`.`id_vendor_terlapor` = `v`.`id_vendor`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 22:56:02
