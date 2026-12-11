
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `infraorgit` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `infraorgit`;
DROP TABLE IF EXISTS `__EFMigrationsHistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `__EFMigrationsHistory` (
  `MigrationId` varchar(150) NOT NULL,
  `ProductVersion` varchar(32) NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `AcmeAccounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AcmeAccounts` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `DirectoryUrl` varchar(500) NOT NULL,
  `Email` varchar(200) NOT NULL,
  `EncryptedAccountKey` longtext NOT NULL,
  `KeyVersion` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_AcmeAccounts_DirectoryUrl_Email` (`DirectoryUrl`,`Email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `AcmeChallenges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AcmeChallenges` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `AcmeOrderId` int NOT NULL,
  `Domain` varchar(200) NOT NULL,
  `Type` varchar(20) NOT NULL DEFAULT 'Dns01',
  `Token` varchar(500) NOT NULL,
  `KeyAuthorization` varchar(500) NOT NULL,
  `TxtRecordName` varchar(300) NOT NULL,
  `TxtRecordValue` varchar(500) NOT NULL,
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `Error` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AcmeChallenges_AcmeOrderId` (`AcmeOrderId`),
  CONSTRAINT `FK_AcmeChallenges_AcmeOrders_AcmeOrderId` FOREIGN KEY (`AcmeOrderId`) REFERENCES `AcmeOrders` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `AcmeOrders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AcmeOrders` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CertificateId` int NOT NULL,
  `AcmeAccountId` int NOT NULL,
  `DirectoryUrl` varchar(500) NOT NULL,
  `Email` varchar(200) NOT NULL,
  `Domains` varchar(1000) NOT NULL,
  `ChallengeType` varchar(20) NOT NULL DEFAULT 'Dns01',
  `Status` varchar(20) NOT NULL DEFAULT 'Pending',
  `OrderUrl` varchar(500) DEFAULT NULL,
  `EncryptedPrivateKey` longtext,
  `PrivateKeyKeyVersion` int NOT NULL,
  `KeyAlgorithm` varchar(20) DEFAULT NULL,
  `Error` varchar(500) DEFAULT NULL,
  `CompletedAt` datetime(6) DEFAULT NULL,
  `LastAttemptAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AcmeOrders_AcmeAccountId` (`AcmeAccountId`),
  KEY `IX_AcmeOrders_CertificateId` (`CertificateId`),
  KEY `IX_AcmeOrders_Status` (`Status`),
  KEY `IX_AcmeOrders_Status_CreatedAt` (`Status`,`CreatedAt`),
  CONSTRAINT `FK_AcmeOrders_AcmeAccounts_AcmeAccountId` FOREIGN KEY (`AcmeAccountId`) REFERENCES `AcmeAccounts` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_AcmeOrders_Certificates_CertificateId` FOREIGN KEY (`CertificateId`) REFERENCES `Certificates` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApiTokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApiTokens` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `Name` varchar(200) NOT NULL,
  `TokenHash` varchar(64) NOT NULL,
  `Scopes` varchar(500) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `ExpiresAt` datetime(6) DEFAULT NULL,
  `LastUsedAt` datetime(6) DEFAULT NULL,
  `RevokedAt` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ApiTokens_TokenHash` (`TokenHash`),
  KEY `IX_ApiTokens_UserId` (`UserId`),
  CONSTRAINT `FK_ApiTokens_Users_UserId` FOREIGN KEY (`UserId`) REFERENCES `Users` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationActions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationActions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `Label` varchar(100) NOT NULL,
  `Order` int NOT NULL,
  `CommandTemplateId` int DEFAULT NULL,
  `CustomScript` longtext,
  `ParameterValuesJson` json NOT NULL,
  `RequiresConfirmation` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `RequiresSudo` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  KEY `IX_ApplicationActions_ApplicationId` (`ApplicationId`),
  KEY `IX_ApplicationActions_CommandTemplateId` (`CommandTemplateId`),
  KEY `IX_ApplicationActions_Order` (`Order`),
  CONSTRAINT `FK_ApplicationActions_Applications_ApplicationId` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ApplicationActions_CommandTemplates_CommandTemplateId` FOREIGN KEY (`CommandTemplateId`) REFERENCES `CommandTemplates` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationApiCalls`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationApiCalls` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Username` varchar(100) NOT NULL,
  `ApplicationVersionApiId` int DEFAULT NULL,
  `EnvironmentDefinitionId` int NOT NULL,
  `Method` varchar(10) NOT NULL,
  `Url` varchar(1000) NOT NULL,
  `QueryJson` longtext,
  `RequestBody` longtext,
  `Status` int DEFAULT NULL,
  `ContentType` varchar(200) DEFAULT NULL,
  `Reason` varchar(200) DEFAULT NULL,
  `DurationMs` bigint NOT NULL,
  `ResponseBody` longtext,
  `ResponseSizeBytes` bigint NOT NULL,
  `Truncated` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `Binary` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  KEY `IX_ApplicationApiCalls_ApplicationVersionApiId` (`ApplicationVersionApiId`),
  KEY `IX_ApplicationApiCalls_EnvironmentDefinitionId` (`EnvironmentDefinitionId`),
  KEY `IX_ApplicationApiCalls_Username_CreatedAt` (`Username`,`CreatedAt`),
  CONSTRAINT `FK_ApplicationApiCalls_ApplicationVersionApis_ApplicationVersio~` FOREIGN KEY (`ApplicationVersionApiId`) REFERENCES `ApplicationVersionApis` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_ApplicationApiCalls_EnvironmentDefinitions_EnvironmentDefini~` FOREIGN KEY (`EnvironmentDefinitionId`) REFERENCES `EnvironmentDefinitions` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationApiKeys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationApiKeys` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `Name` varchar(200) NOT NULL,
  `Location` varchar(10) NOT NULL,
  `EncryptedValue` varchar(1000) NOT NULL,
  `KeyVersion` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `EnvironmentDefinitionId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ApplicationApiKeys_ApplicationId_EnvironmentDefinitionId_Nam~` (`ApplicationId`,`EnvironmentDefinitionId`,`Name`,`Location`),
  KEY `IX_ApplicationApiKeys_EnvironmentDefinitionId` (`EnvironmentDefinitionId`),
  CONSTRAINT `FK_ApplicationApiKeys_Applications_ApplicationId` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ApplicationApiKeys_EnvironmentDefinitions_EnvironmentDefinit~` FOREIGN KEY (`EnvironmentDefinitionId`) REFERENCES `EnvironmentDefinitions` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_ApplicationApiKeys_Location` CHECK ((`Location` in (_utf8mb4'Header',_utf8mb4'Query')))
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationApiQueryParams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationApiQueryParams` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationApiId` int NOT NULL,
  `Name` varchar(200) NOT NULL,
  `ParamType` varchar(20) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ApplicationApiQueryParams_ApplicationApiId` (`ApplicationApiId`),
  CONSTRAINT `FK_ApplicationApiQueryParams_ApplicationVersionApis_Application~` FOREIGN KEY (`ApplicationApiId`) REFERENCES `ApplicationVersionApis` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_ApplicationApiQueryParams_ParamType` CHECK ((`ParamType` in (_utf8mb4'Int',_utf8mb4'String',_utf8mb4'Bool',_utf8mb4'DateTime',_utf8mb4'Double',_utf8mb4'Decimal')))
) ENGINE=InnoDB AUTO_INCREMENT=1285 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationEnvironments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationEnvironments` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `EnvironmentDefinitionId` int NOT NULL,
  `Hostname` varchar(300) DEFAULT NULL,
  `IgnoreSslErrors` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ApplicationEnvironments_ApplicationId_EnvironmentDefinitionId` (`ApplicationId`,`EnvironmentDefinitionId`),
  KEY `IX_ApplicationEnvironments_EnvironmentDefinitionId` (`EnvironmentDefinitionId`),
  CONSTRAINT `FK_ApplicationEnvironments_Applications_ApplicationId` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ApplicationEnvironments_EnvironmentDefinitions_EnvironmentDe~` FOREIGN KEY (`EnvironmentDefinitionId`) REFERENCES `EnvironmentDefinitions` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=135 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationProject`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationProject` (
  `ApplicationsId` int NOT NULL,
  `ProjectsId` int NOT NULL,
  PRIMARY KEY (`ApplicationsId`,`ProjectsId`),
  KEY `IX_ApplicationProject_ProjectsId` (`ProjectsId`),
  CONSTRAINT `FK_ApplicationProject_Applications_ApplicationsId` FOREIGN KEY (`ApplicationsId`) REFERENCES `Applications` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ApplicationProject_Projects_ProjectsId` FOREIGN KEY (`ProjectsId`) REFERENCES `Projects` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Applications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Applications` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `Description` varchar(200) NOT NULL,
  `BasePath` varchar(50) NOT NULL,
  `ListeningOnPort` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `Type` varchar(20) NOT NULL DEFAULT 'Backend',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Applications_Name` (`Name`),
  KEY `IX_Applications_Type` (`Type`),
  CONSTRAINT `FK_Applications_ApplicationTypes_Type` FOREIGN KEY (`Type`) REFERENCES `ApplicationTypes` (`Name`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=271 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationTypes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationTypes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(20) NOT NULL,
  `Label` varchar(50) NOT NULL,
  `SortOrder` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `AK_ApplicationTypes_Name` (`Name`),
  UNIQUE KEY `IX_ApplicationTypes_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationVersionApis`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationVersionApis` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationVersionId` int NOT NULL,
  `Url` varchar(200) NOT NULL,
  `RequestTypeEnum` varchar(10) NOT NULL,
  `Description` varchar(200) NOT NULL,
  `Body` longtext,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ApplicationVersionApis_ApplicationVersionId` (`ApplicationVersionId`),
  CONSTRAINT `FK_ApplicationVersionApis_ApplicationVersions_ApplicationVersio~` FOREIGN KEY (`ApplicationVersionId`) REFERENCES `ApplicationVersions` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_ApplicationVersionApis_RequestTypeEnum` CHECK ((`RequestTypeEnum` in (_utf8mb4'GET',_utf8mb4'POST',_utf8mb4'PUT',_utf8mb4'PATCH',_utf8mb4'DELETE')))
) ENGINE=InnoDB AUTO_INCREMENT=2199 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ApplicationVersions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ApplicationVersions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ApplicationId` int NOT NULL,
  `VersionNumber` varchar(25) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ApplicationVersions_ApplicationId_VersionNumber` (`ApplicationId`,`VersionNumber`),
  CONSTRAINT `FK_ApplicationVersions_Applications_ApplicationId` FOREIGN KEY (`ApplicationId`) REFERENCES `Applications` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=263 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `AuditEvents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `AuditEvents` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `OccurredAt` datetime(6) NOT NULL,
  `Kind` varchar(30) NOT NULL,
  `ActorUserId` int DEFAULT NULL,
  `ActorUsername` varchar(100) NOT NULL,
  `ClientId` varchar(100) DEFAULT NULL,
  `Action` varchar(100) NOT NULL,
  `TargetType` varchar(30) DEFAULT NULL,
  `TargetId` int DEFAULT NULL,
  `ServerId` int DEFAULT NULL,
  `TargetHost` varchar(300) DEFAULT NULL,
  `TargetPort` int DEFAULT NULL,
  `LocalPort` int DEFAULT NULL,
  `Outcome` varchar(20) NOT NULL,
  `ErrorCode` varchar(100) DEFAULT NULL,
  `DurationMs` int NOT NULL,
  `CorrelationId` varchar(100) DEFAULT NULL,
  `DetailJson` longtext,
  `Hash` varchar(64) DEFAULT NULL,
  `PrevHash` varchar(64) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_AuditEvents_ActorUsername_OccurredAt` (`ActorUsername`,`OccurredAt`),
  KEY `IX_AuditEvents_Kind_OccurredAt` (`Kind`,`OccurredAt`),
  KEY `IX_AuditEvents_OccurredAt` (`OccurredAt`),
  CONSTRAINT `CK_AuditEvents_Hash` CHECK (((`Hash` is null) or (char_length(`Hash`) = 64))),
  CONSTRAINT `CK_AuditEvents_Kind` CHECK ((`Kind` in (_utf8mb4'McpToolCall',_utf8mb4'TunnelStart',_utf8mb4'TunnelStop',_utf8mb4'TunnelError',_utf8mb4'ClientCheck',_utf8mb4'CredentialDownload',_utf8mb4'FileTransfer',_utf8mb4'AdminChange'))),
  CONSTRAINT `CK_AuditEvents_Outcome` CHECK ((`Outcome` in (_utf8mb4'Ok',_utf8mb4'Error',_utf8mb4'Denied')))
) ENGINE=InnoDB AUTO_INCREMENT=293 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CertificateDeployments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CertificateDeployments` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CertificateId` int NOT NULL,
  `CertificateVersionId` int DEFAULT NULL,
  `Kind` varchar(20) NOT NULL,
  `HaproxyInstanceId` int DEFAULT NULL,
  `ServerId` int DEFAULT NULL,
  `Path` varchar(500) DEFAULT NULL,
  `KeyPath` varchar(500) DEFAULT NULL,
  `StorageName` varchar(200) DEFAULT NULL,
  `ConfigPath` varchar(500) DEFAULT NULL,
  `Status` varchar(20) NOT NULL,
  `LastError` varchar(500) DEFAULT NULL,
  `LastDeployedAt` datetime(6) DEFAULT NULL,
  `LastDeployedBy` varchar(100) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_CertificateDeployments_CertificateId` (`CertificateId`),
  KEY `IX_CertificateDeployments_CertificateVersionId` (`CertificateVersionId`),
  KEY `IX_CertificateDeployments_HaproxyInstanceId` (`HaproxyInstanceId`),
  KEY `IX_CertificateDeployments_Kind_Status` (`Kind`,`Status`),
  KEY `IX_CertificateDeployments_ServerId` (`ServerId`),
  CONSTRAINT `FK_CertificateDeployments_Certificates_CertificateId` FOREIGN KEY (`CertificateId`) REFERENCES `Certificates` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_CertificateDeployments_CertificateVersions_CertificateVersio~` FOREIGN KEY (`CertificateVersionId`) REFERENCES `CertificateVersions` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateDeployments_HaproxyInstances_HaproxyInstanceId` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateDeployments_Servers_ServerId` FOREIGN KEY (`ServerId`) REFERENCES `Servers` (`Id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CertificateKeyExportTokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CertificateKeyExportTokens` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CertificateId` int NOT NULL,
  `UserName` varchar(200) NOT NULL,
  `TokenHash` varchar(64) NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `UsedAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_CertificateKeyExportTokens_TokenHash` (`TokenHash`),
  KEY `IX_CertificateKeyExportTokens_CertificateId` (`CertificateId`),
  KEY `IX_CertificateKeyExportTokens_ExpiresAt` (`ExpiresAt`),
  CONSTRAINT `FK_CertificateKeyExportTokens_Certificates_CertificateId` FOREIGN KEY (`CertificateId`) REFERENCES `Certificates` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CertificateKeys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CertificateKeys` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CertificateId` int NOT NULL,
  `CertificateVersionId` int NOT NULL,
  `Ciphertext` longtext NOT NULL,
  `KeyVersion` int NOT NULL,
  `Purpose` varchar(20) NOT NULL DEFAULT 'Deploy',
  `RetainUntil` datetime(6) DEFAULT NULL,
  `CreatedBy` varchar(100) DEFAULT NULL,
  `LastAccessedAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_CertificateKeys_CertificateVersionId_Purpose` (`CertificateVersionId`,`Purpose`),
  KEY `IX_CertificateKeys_CertificateId` (`CertificateId`),
  KEY `IX_CertificateKeys_RetainUntil` (`RetainUntil`),
  CONSTRAINT `FK_CertificateKeys_Certificates_CertificateId` FOREIGN KEY (`CertificateId`) REFERENCES `Certificates` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_CertificateKeys_CertificateVersions_CertificateVersionId` FOREIGN KEY (`CertificateVersionId`) REFERENCES `CertificateVersions` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Certificates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Certificates` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `Source` varchar(20) NOT NULL,
  `Status` varchar(20) NOT NULL,
  `Subject` varchar(500) NOT NULL,
  `Issuer` varchar(500) NOT NULL,
  `SerialNumber` varchar(100) NOT NULL,
  `Thumbprint` varchar(64) NOT NULL,
  `NotBefore` datetime(6) DEFAULT NULL,
  `NotAfter` datetime(6) DEFAULT NULL,
  `SubjectAlternativeNames` varchar(1000) NOT NULL,
  `KeyAlgorithm` varchar(20) NOT NULL,
  `HasPrivateKey` tinyint(1) NOT NULL,
  `Owner` varchar(200) DEFAULT NULL,
  `Notes` varchar(1000) DEFAULT NULL,
  `AutoRenew` tinyint(1) NOT NULL,
  `RenewalDays` int NOT NULL DEFAULT '30',
  `EnvironmentLabel` varchar(200) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Certificates_Thumbprint` (`Thumbprint`),
  CONSTRAINT `CK_Certificates_Source` CHECK ((`Source` in (_utf8mb4'Discovered',_utf8mb4'Imported',_utf8mb4'Acme',_utf8mb4'Generated'))),
  CONSTRAINT `CK_Certificates_Status` CHECK ((`Status` in (_utf8mb4'Valid',_utf8mb4'Expiring',_utf8mb4'Expired',_utf8mb4'Unknown')))
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CertificateTargets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CertificateTargets` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CertificateId` int DEFAULT NULL,
  `ServedCertificateId` int DEFAULT NULL,
  `Host` varchar(200) NOT NULL,
  `Port` int NOT NULL,
  `Source` varchar(30) NOT NULL,
  `SourceServerId` int DEFAULT NULL,
  `ProviderEnvironmentId` int DEFAULT NULL,
  `EnvironmentLabel` varchar(200) DEFAULT NULL,
  `ProxyRouteId` int DEFAULT NULL,
  `ApplicationEnvironmentId` int DEFAULT NULL,
  `HaproxyInstanceId` int DEFAULT NULL,
  `MatchStatus` varchar(20) NOT NULL,
  `CheckStatus` varchar(20) NOT NULL,
  `LastCheckedAt` datetime(6) DEFAULT NULL,
  `LastError` varchar(500) DEFAULT NULL,
  `ServedThumbprint` varchar(64) DEFAULT NULL,
  `ServedIssuer` varchar(500) DEFAULT NULL,
  `ServedNotBefore` datetime(6) DEFAULT NULL,
  `ServedNotAfter` datetime(6) DEFAULT NULL,
  `ServedSubjectAlternativeNames` varchar(1000) DEFAULT NULL,
  `ServedPem` longtext,
  `IsActive` tinyint(1) NOT NULL DEFAULT '1',
  `LastSeenAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_CertificateTargets_Host_Port` (`Host`,`Port`),
  KEY `IX_CertificateTargets_ApplicationEnvironmentId` (`ApplicationEnvironmentId`),
  KEY `IX_CertificateTargets_CertificateId` (`CertificateId`),
  KEY `IX_CertificateTargets_CheckStatus` (`CheckStatus`),
  KEY `IX_CertificateTargets_HaproxyInstanceId` (`HaproxyInstanceId`),
  KEY `IX_CertificateTargets_ProviderEnvironmentId` (`ProviderEnvironmentId`),
  KEY `IX_CertificateTargets_ProxyRouteId` (`ProxyRouteId`),
  KEY `IX_CertificateTargets_ServedCertificateId` (`ServedCertificateId`),
  KEY `IX_CertificateTargets_SourceServerId` (`SourceServerId`),
  CONSTRAINT `FK_CertificateTargets_ApplicationEnvironments_ApplicationEnviro~` FOREIGN KEY (`ApplicationEnvironmentId`) REFERENCES `ApplicationEnvironments` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateTargets_Certificates_CertificateId` FOREIGN KEY (`CertificateId`) REFERENCES `Certificates` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateTargets_Certificates_ServedCertificateId` FOREIGN KEY (`ServedCertificateId`) REFERENCES `Certificates` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateTargets_HaproxyInstances_HaproxyInstanceId` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateTargets_ProviderEnvironments_ProviderEnvironmentId` FOREIGN KEY (`ProviderEnvironmentId`) REFERENCES `ProviderEnvironments` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateTargets_ProxyRoutes_ProxyRouteId` FOREIGN KEY (`ProxyRouteId`) REFERENCES `ProxyRoutes` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_CertificateTargets_Servers_SourceServerId` FOREIGN KEY (`SourceServerId`) REFERENCES `Servers` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `CK_CertificateTargets_CheckStatus` CHECK ((`CheckStatus` in (_utf8mb4'Ok',_utf8mb4'Expiring',_utf8mb4'Expired',_utf8mb4'Untrusted',_utf8mb4'HostnameMismatch',_utf8mb4'Unreachable',_utf8mb4'NoCertificate',_utf8mb4'Unknown'))),
  CONSTRAINT `CK_CertificateTargets_MatchStatus` CHECK ((`MatchStatus` in (_utf8mb4'Managed',_utf8mb4'Unmanaged',_utf8mb4'Mismatch',_utf8mb4'Unknown'))),
  CONSTRAINT `CK_CertificateTargets_Source` CHECK ((`Source` in (_utf8mb4'ProxyRoute',_utf8mb4'ApplicationEnvironment',_utf8mb4'HaproxyRoute',_utf8mb4'Manual')))
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CertificateVersions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CertificateVersions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `CertificateId` int NOT NULL,
  `Pem` longtext NOT NULL,
  `Thumbprint` varchar(64) NOT NULL,
  `NotBefore` datetime(6) DEFAULT NULL,
  `NotAfter` datetime(6) DEFAULT NULL,
  `Issuer` varchar(500) NOT NULL,
  `Subject` varchar(500) NOT NULL,
  `Source` varchar(20) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_CertificateVersions_CertificateId_Thumbprint` (`CertificateId`,`Thumbprint`),
  CONSTRAINT `FK_CertificateVersions_Certificates_CertificateId` FOREIGN KEY (`CertificateId`) REFERENCES `Certificates` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_CertificateVersions_Source` CHECK ((`Source` in (_utf8mb4'Discovered',_utf8mb4'Imported',_utf8mb4'Acme',_utf8mb4'Generated')))
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ClientEvents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ClientEvents` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EventId` varchar(100) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `Kind` varchar(50) NOT NULL,
  `OccurredAt` datetime(6) NOT NULL,
  `ReceivedAt` datetime(6) NOT NULL,
  `ServerId` int DEFAULT NULL,
  `TargetHost` varchar(255) DEFAULT NULL,
  `TargetPort` int DEFAULT NULL,
  `LocalPort` int DEFAULT NULL,
  `Outcome` varchar(20) NOT NULL,
  `ErrorCode` varchar(100) DEFAULT NULL,
  `DurationMs` int NOT NULL,
  `DetailJson` varchar(4000) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ClientEvents_Username_EventId` (`Username`,`EventId`),
  KEY `IX_ClientEvents_OccurredAt` (`OccurredAt`),
  KEY `IX_ClientEvents_ServerId` (`ServerId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CommandExecutions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CommandExecutions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Username` varchar(100) NOT NULL,
  `ServerId` int NOT NULL,
  `ServerName` varchar(200) NOT NULL,
  `Kind` varchar(20) NOT NULL,
  `Label` varchar(200) NOT NULL,
  `Script` longtext NOT NULL,
  `ExitCode` int DEFAULT NULL,
  `Output` longtext NOT NULL,
  `StartedAt` datetime(6) NOT NULL,
  `EndedAt` datetime(6) DEFAULT NULL,
  `IdempotencyKey` varchar(100) DEFAULT NULL,
  `RequiresSudo` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_CommandExecutions_IdempotencyKey` (`IdempotencyKey`),
  KEY `IX_CommandExecutions_ServerId` (`ServerId`),
  KEY `IX_CommandExecutions_StartedAt` (`StartedAt`),
  CONSTRAINT `CK_CommandExecutions_Kind` CHECK ((`Kind` in (_utf8mb4'Action',_utf8mb4'Reachability',_utf8mb4'Console',_utf8mb4'Query')))
) ENGINE=InnoDB AUTO_INCREMENT=433 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `CommandTemplates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `CommandTemplates` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `Description` varchar(500) NOT NULL,
  `Script` longtext NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `RequiresSudo` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_CommandTemplates_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ConnectionPolicies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ConnectionPolicies` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Mode` varchar(20) NOT NULL DEFAULT 'Auto',
  `UpdatedBy` varchar(100) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  CONSTRAINT `CK_ConnectionPolicies_Mode` CHECK ((`Mode` in (_utf8mb4'Server',_utf8mb4'Client',_utf8mb4'Auto')))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `DesktopDevices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DesktopDevices` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `PublicKeyPem` longtext NOT NULL,
  `Fingerprint` varchar(64) NOT NULL,
  `LastSeenAt` datetime(6) NOT NULL,
  `RevokedAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_DesktopDevices_UserId_Fingerprint` (`UserId`,`Fingerprint`),
  CONSTRAINT `FK_DesktopDevices_Users_UserId` FOREIGN KEY (`UserId`) REFERENCES `Users` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `DiagramEdges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DiagramEdges` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `DiagramId` int NOT NULL,
  `ProxyConnectionId` int NOT NULL,
  `TargetNodeType` varchar(30) NOT NULL,
  `TargetEntityId` int NOT NULL,
  `SourceHandle` varchar(50) DEFAULT NULL,
  `TargetHandle` varchar(50) DEFAULT NULL,
  `BendX` double DEFAULT NULL,
  `BendY` double DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_DiagramEdges_DiagramId_ProxyConnectionId_TargetNodeType_Targ~` (`DiagramId`,`ProxyConnectionId`,`TargetNodeType`,`TargetEntityId`),
  CONSTRAINT `FK_DiagramEdges_Diagrams_DiagramId` FOREIGN KEY (`DiagramId`) REFERENCES `Diagrams` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_DiagramEdges_TargetNodeType` CHECK ((`TargetNodeType` in (_utf8mb4'Provider',_utf8mb4'ProviderEnvironment',_utf8mb4'Server',_utf8mb4'ServerApplication')))
) ENGINE=InnoDB AUTO_INCREMENT=211 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `DiagramNodes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DiagramNodes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `DiagramId` int NOT NULL,
  `NodeType` varchar(30) NOT NULL,
  `EntityId` int NOT NULL,
  `X` double NOT NULL,
  `Y` double NOT NULL,
  `Width` double DEFAULT NULL,
  `Height` double DEFAULT NULL,
  `Collapsed` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `EntityKey` varchar(200) NOT NULL DEFAULT '',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_DiagramNodes_DiagramId_NodeType_EntityId_EntityKey` (`DiagramId`,`NodeType`,`EntityId`,`EntityKey`),
  CONSTRAINT `FK_DiagramNodes_Diagrams_DiagramId` FOREIGN KEY (`DiagramId`) REFERENCES `Diagrams` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_DiagramNodes_NodeType` CHECK ((`NodeType` in (_utf8mb4'Provider',_utf8mb4'ProviderEnvironment',_utf8mb4'Server',_utf8mb4'ServerApplication',_utf8mb4'VirtualHost')))
) ENGINE=InnoDB AUTO_INCREMENT=15185 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Diagrams`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Diagrams` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `IsDefault` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `DiagramScopeItems`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DiagramScopeItems` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `DiagramId` int NOT NULL,
  `ScopeType` varchar(30) NOT NULL,
  `EntityId` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_DiagramScopeItems_DiagramId_ScopeType_EntityId` (`DiagramId`,`ScopeType`,`EntityId`),
  CONSTRAINT `FK_DiagramScopeItems_Diagrams_DiagramId` FOREIGN KEY (`DiagramId`) REFERENCES `Diagrams` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_DiagramScopeItems_ScopeType` CHECK ((`ScopeType` in (_utf8mb4'Provider',_utf8mb4'ProviderEnvironment',_utf8mb4'Project')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `DownloadTickets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `DownloadTickets` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `TokenHash` varchar(64) NOT NULL,
  `UserId` int NOT NULL,
  `ServerId` int NOT NULL,
  `Path` varchar(1024) NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `ConsumedAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_DownloadTickets_TokenHash` (`TokenHash`),
  KEY `IX_DownloadTickets_ExpiresAt_ConsumedAt` (`ExpiresAt`,`ConsumedAt`),
  KEY `IX_DownloadTickets_ServerId` (`ServerId`),
  KEY `IX_DownloadTickets_UserId` (`UserId`),
  CONSTRAINT `FK_DownloadTickets_Servers_ServerId` FOREIGN KEY (`ServerId`) REFERENCES `Servers` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_DownloadTickets_Users_UserId` FOREIGN KEY (`UserId`) REFERENCES `Users` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `EnvironmentDefinitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `EnvironmentDefinitions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Description` varchar(250) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_EnvironmentDefinitions_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=92 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Groups` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Groups_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `GroupUser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `GroupUser` (
  `GroupsId` int NOT NULL,
  `UsersId` int NOT NULL,
  PRIMARY KEY (`GroupsId`,`UsersId`),
  KEY `IX_GroupUser_UsersId` (`UsersId`),
  CONSTRAINT `FK_GroupUser_Groups_GroupsId` FOREIGN KEY (`GroupsId`) REFERENCES `Groups` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_GroupUser_Users_UsersId` FOREIGN KEY (`UsersId`) REFERENCES `Users` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyCertificateSnapshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyCertificateSnapshots` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `HaproxyInstanceId` int NOT NULL,
  `StorageName` varchar(200) NOT NULL,
  `Path` varchar(500) NOT NULL,
  `Domains` varchar(1000) NOT NULL,
  `Issuer` varchar(500) NOT NULL,
  `NotBefore` datetime(6) DEFAULT NULL,
  `NotAfter` datetime(6) DEFAULT NULL,
  `Size` bigint NOT NULL,
  `CollectedAt` datetime(6) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyCertificateSnapshots_HaproxyInstanceId_StorageName` (`HaproxyInstanceId`,`StorageName`),
  CONSTRAINT `FK_HaproxyCertificateSnapshots_HaproxyInstances_HaproxyInstance~` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyClusters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyClusters` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ProviderEnvironmentId` int NOT NULL,
  `Name` varchar(64) NOT NULL,
  `Mode` varchar(20) NOT NULL,
  `Vip` varchar(200) DEFAULT NULL,
  `Notes` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyClusters_ProviderEnvironmentId_Name` (`ProviderEnvironmentId`,`Name`),
  CONSTRAINT `FK_HaproxyClusters_ProviderEnvironments_ProviderEnvironmentId` FOREIGN KEY (`ProviderEnvironmentId`) REFERENCES `ProviderEnvironments` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_HaproxyClusters_Mode` CHECK ((`Mode` in (_utf8mb4'active-active',_utf8mb4'active-passive')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyInstances`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyInstances` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ServerId` int NOT NULL,
  `ServerApplicationId` int DEFAULT NULL,
  `Name` varchar(64) NOT NULL,
  `BaseUrl` varchar(300) NOT NULL,
  `Transport` varchar(20) NOT NULL,
  `ApiHost` varchar(200) NOT NULL,
  `ApiPort` int NOT NULL,
  `ApiVersion` varchar(10) NOT NULL,
  `Username` varchar(100) DEFAULT NULL,
  `EncryptedPassword` longtext,
  `PasswordKeyVersion` int DEFAULT NULL,
  `StatsUsername` varchar(100) DEFAULT NULL,
  `EncryptedStatsPassword` longtext,
  `StatsPasswordKeyVersion` int DEFAULT NULL,
  `CaPem` longtext,
  `AllowSelfSigned` tinyint(1) NOT NULL,
  `MonitoringChoice` varchar(10) NOT NULL,
  `MonitoringChangedAt` datetime(6) DEFAULT NULL,
  `MonitoringChangedBy` varchar(100) DEFAULT NULL,
  `DiscoverySource` varchar(10) NOT NULL,
  `DiscoveryStatus` varchar(20) NOT NULL,
  `DetectedVersion` varchar(200) DEFAULT NULL,
  `DetectedConfigPath` varchar(300) DEFAULT NULL,
  `LastSeenAt` datetime(6) DEFAULT NULL,
  `LastTestAt` datetime(6) DEFAULT NULL,
  `LastTestStatus` varchar(20) DEFAULT NULL,
  `LastTestDetail` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `ConfigurationVersion` int DEFAULT NULL,
  `EffectiveApiVersion` varchar(10) DEFAULT NULL,
  `LastRefreshAt` datetime(6) DEFAULT NULL,
  `LastRefreshDetail` varchar(500) DEFAULT NULL,
  `LastRefreshStatus` varchar(20) DEFAULT NULL,
  `ClusterId` int DEFAULT NULL,
  `StatsBaseUrl` varchar(300) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyInstances_ServerId` (`ServerId`),
  KEY `IX_HaproxyInstances_ServerApplicationId` (`ServerApplicationId`),
  KEY `IX_HaproxyInstances_ClusterId` (`ClusterId`),
  CONSTRAINT `FK_HaproxyInstances_HaproxyClusters_ClusterId` FOREIGN KEY (`ClusterId`) REFERENCES `HaproxyClusters` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_HaproxyInstances_ServerApplications_ServerApplicationId` FOREIGN KEY (`ServerApplicationId`) REFERENCES `ServerApplications` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_HaproxyInstances_Servers_ServerId` FOREIGN KEY (`ServerId`) REFERENCES `Servers` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_HaproxyInstances_ApiVersion` CHECK ((`ApiVersion` in (_utf8mb4'auto',_utf8mb4'v2',_utf8mb4'v3',_utf8mb4'stats'))),
  CONSTRAINT `CK_HaproxyInstances_DiscoverySource` CHECK ((`DiscoverySource` in (_utf8mb4'Auto',_utf8mb4'Manual'))),
  CONSTRAINT `CK_HaproxyInstances_DiscoveryStatus` CHECK ((`DiscoveryStatus` in (_utf8mb4'Found',_utf8mb4'Inactive',_utf8mb4'CredentialsRequired',_utf8mb4'Unreachable',_utf8mb4'Ready'))),
  CONSTRAINT `CK_HaproxyInstances_MonitoringChoice` CHECK ((`MonitoringChoice` in (_utf8mb4'Undecided',_utf8mb4'Enabled',_utf8mb4'Disabled'))),
  CONSTRAINT `CK_HaproxyInstances_Transport` CHECK ((`Transport` in (_utf8mb4'Direct',_utf8mb4'SshForward',_utf8mb4'DesktopRelay')))
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyMetricSamples`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyMetricSamples` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `HaproxyInstanceId` int NOT NULL,
  `ResolutionMinutes` int NOT NULL,
  `Bucket` datetime(6) NOT NULL,
  `Kind` varchar(10) NOT NULL,
  `Proxy` varchar(100) NOT NULL,
  `Server` varchar(200) NOT NULL,
  `Status` varchar(50) NOT NULL,
  `CheckStatus` varchar(50) DEFAULT NULL,
  `Req` bigint NOT NULL,
  `H1xx` bigint NOT NULL,
  `H2xx` bigint NOT NULL,
  `H3xx` bigint NOT NULL,
  `H4xx` bigint NOT NULL,
  `H5xx` bigint NOT NULL,
  `HOther` bigint NOT NULL,
  `Bin` bigint NOT NULL,
  `Bout` bigint NOT NULL,
  `Econ` bigint NOT NULL,
  `Eresp` bigint NOT NULL,
  `Dreq` bigint NOT NULL,
  `Dresp` bigint NOT NULL,
  `CliAbrt` bigint NOT NULL,
  `SrvAbrt` bigint NOT NULL,
  `ConnTot` bigint NOT NULL,
  `Dcon` bigint NOT NULL,
  `Dses` bigint NOT NULL,
  `Lbtot` bigint NOT NULL,
  `Wretr` bigint NOT NULL,
  `Wredis` bigint NOT NULL,
  `Scur` bigint NOT NULL,
  `Smax` bigint NOT NULL,
  `Slim` bigint NOT NULL,
  `Qcur` bigint NOT NULL,
  `Qmax` bigint NOT NULL,
  `Rate` bigint NOT NULL,
  `RateMax` bigint NOT NULL,
  `ReqRate` bigint NOT NULL,
  `ReqRateMax` bigint NOT NULL,
  `ConnRate` bigint NOT NULL,
  `ConnRateMax` bigint NOT NULL,
  `Rtime` bigint NOT NULL,
  `Ctime` bigint NOT NULL,
  `Ttime` bigint NOT NULL,
  `Qtime` bigint NOT NULL,
  `Downtime` bigint NOT NULL,
  `Lastsess` bigint NOT NULL,
  `Weight` bigint NOT NULL,
  `CheckHealth` bigint NOT NULL,
  `Chkfail` bigint NOT NULL,
  `Chkdown` bigint NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyMetricSamples_HaproxyInstanceId_ResolutionMinutes_Buc~` (`HaproxyInstanceId`,`ResolutionMinutes`,`Bucket`,`Kind`,`Proxy`,`Server`),
  KEY `IX_HaproxyMetricSamples_HaproxyInstanceId_Bucket` (`HaproxyInstanceId`,`Bucket`),
  CONSTRAINT `FK_HaproxyMetricSamples_HaproxyInstances_HaproxyInstanceId` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=286168 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyProcessMetricSamples`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyProcessMetricSamples` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `HaproxyInstanceId` int NOT NULL,
  `ResolutionMinutes` int NOT NULL,
  `Bucket` datetime(6) NOT NULL,
  `Uptime` bigint NOT NULL,
  `CurrConns` bigint NOT NULL,
  `CumConns` bigint NOT NULL,
  `CurrSslConns` bigint NOT NULL,
  `CumSslConns` bigint NOT NULL,
  `MaxConn` bigint NOT NULL,
  `SessRate` bigint NOT NULL,
  `ConnRate` bigint NOT NULL,
  `Tasks` bigint NOT NULL,
  `RunQueue` bigint NOT NULL,
  `IdlePct` bigint NOT NULL,
  `MaxMemoryMb` bigint NOT NULL,
  `Threads` bigint NOT NULL,
  `ActivePeers` bigint NOT NULL,
  `ConnectedPeers` bigint NOT NULL,
  `FailedResolutions` bigint NOT NULL,
  `DroppedLogs` bigint NOT NULL,
  `BytesOutRate` bigint NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyProcessMetricSamples_HaproxyInstanceId_ResolutionMinu~` (`HaproxyInstanceId`,`ResolutionMinutes`,`Bucket`),
  CONSTRAINT `FK_HaproxyProcessMetricSamples_HaproxyInstances_HaproxyInstance~` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5819 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyProtocolMetricSamples`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyProtocolMetricSamples` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `HaproxyInstanceId` int NOT NULL,
  `ResolutionMinutes` int NOT NULL,
  `Bucket` datetime(6) NOT NULL,
  `Kind` varchar(10) NOT NULL,
  `Proxy` varchar(100) NOT NULL,
  `Server` varchar(200) NOT NULL,
  `H2Req` bigint NOT NULL,
  `H2Sess` bigint NOT NULL,
  `H3Req` bigint NOT NULL,
  `H3Sess` bigint NOT NULL,
  `H2OpenConnections` bigint NOT NULL,
  `H2BackendOpenStreams` bigint NOT NULL,
  `H2ConnErrors` bigint NOT NULL,
  `H2StreamErrors` bigint NOT NULL,
  `QuicHandshakeFail` bigint NOT NULL,
  `QuicDroppedPkt` bigint NOT NULL,
  `QuicLostPkt` bigint NOT NULL,
  `QuicSentPkt` bigint NOT NULL,
  `QuicRetryError` bigint NOT NULL,
  `QuicTooShortDgram` bigint NOT NULL,
  `QuicRxbufFull` bigint NOT NULL,
  `QuicSocketFull` bigint NOT NULL,
  `H3VersionFallback` bigint NOT NULL,
  `H3ProtocolErrors` bigint NOT NULL,
  `QuicTransportErrors` bigint NOT NULL,
  `QpackEncoderErrors` bigint NOT NULL,
  `QpackDecoderErrors` bigint NOT NULL,
  `SslFailedHandshake` bigint NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyProtocolMetricSamples_HaproxyInstanceId_ResolutionMin~` (`HaproxyInstanceId`,`ResolutionMinutes`,`Bucket`,`Kind`,`Proxy`,`Server`),
  CONSTRAINT `FK_HaproxyProtocolMetricSamples_HaproxyInstances_HaproxyInstanc~` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyRouteSnapshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyRouteSnapshots` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `HaproxyInstanceId` int NOT NULL,
  `Frontend` varchar(100) NOT NULL,
  `Bind` varchar(200) NOT NULL,
  `Host` varchar(200) NOT NULL,
  `Path` varchar(255) NOT NULL,
  `Backend` varchar(100) NOT NULL,
  `IsDefault` tinyint(1) NOT NULL,
  `RawCondition` varchar(500) DEFAULT NULL,
  `ConfigurationVersion` int DEFAULT NULL,
  `CollectedAt` datetime(6) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `Mode` varchar(10) NOT NULL DEFAULT '',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyRouteSnapshots_HaproxyInstanceId_Frontend_Host_Path_B~` (`HaproxyInstanceId`,`Frontend`,`Host`,`Path`,`Backend`),
  CONSTRAINT `FK_HaproxyRouteSnapshots_HaproxyInstances_HaproxyInstanceId` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=98123 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `HaproxyServerSnapshots`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `HaproxyServerSnapshots` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `HaproxyInstanceId` int NOT NULL,
  `Backend` varchar(100) NOT NULL,
  `Server` varchar(200) NOT NULL,
  `Address` varchar(300) NOT NULL,
  `Status` varchar(50) NOT NULL,
  `CheckStatus` varchar(50) DEFAULT NULL,
  `Weight` int DEFAULT NULL,
  `CollectedAt` datetime(6) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `Backup` tinyint(1) NOT NULL DEFAULT '0',
  `Check` varchar(50) DEFAULT NULL,
  `Configured` tinyint(1) NOT NULL DEFAULT '1',
  `Runtime` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_HaproxyServerSnapshots_HaproxyInstanceId_Backend_Server` (`HaproxyInstanceId`,`Backend`,`Server`),
  CONSTRAINT `FK_HaproxyServerSnapshots_HaproxyInstances_HaproxyInstanceId` FOREIGN KEY (`HaproxyInstanceId`) REFERENCES `HaproxyInstances` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=115208 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `McpAgentPermissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `McpAgentPermissions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Action` varchar(50) NOT NULL,
  `EnvironmentDefinitionId` int DEFAULT NULL,
  `AgentId` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_McpAgentPermissions_Action_EnvironmentDefinitionId` (`Action`,`EnvironmentDefinitionId`),
  KEY `IX_McpAgentPermissions_AgentId` (`AgentId`),
  KEY `IX_McpAgentPermissions_EnvironmentDefinitionId` (`EnvironmentDefinitionId`),
  CONSTRAINT `FK_McpAgentPermissions_EnvironmentDefinitions_EnvironmentDefini~` FOREIGN KEY (`EnvironmentDefinitionId`) REFERENCES `EnvironmentDefinitions` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_McpAgentPermissions_McpAgents_AgentId` FOREIGN KEY (`AgentId`) REFERENCES `McpAgents` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_McpAgentPermissions_Action` CHECK ((`Action` in (_utf8mb4'reachability.run',_utf8mb4'actions.run',_utf8mb4'*')))
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `McpAgents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `McpAgents` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `ClientKey` varchar(200) NOT NULL,
  `Name` varchar(200) NOT NULL,
  `Status` varchar(20) NOT NULL,
  `ApprovedAt` datetime(6) DEFAULT NULL,
  `ApprovedByUserId` int DEFAULT NULL,
  `LastSeenAt` datetime(6) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_McpAgents_UserId_ClientKey` (`UserId`,`ClientKey`),
  KEY `IX_McpAgents_ApprovedByUserId` (`ApprovedByUserId`),
  KEY `IX_McpAgents_Status` (`Status`),
  CONSTRAINT `FK_McpAgents_Users_ApprovedByUserId` FOREIGN KEY (`ApprovedByUserId`) REFERENCES `Users` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `FK_McpAgents_Users_UserId` FOREIGN KEY (`UserId`) REFERENCES `Users` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_McpAgents_Status` CHECK ((`Status` in (_utf8mb4'Pending',_utf8mb4'Approved',_utf8mb4'Denied')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `McpGrants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `McpGrants` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int DEFAULT NULL,
  `GroupId` int DEFAULT NULL,
  `Action` varchar(50) NOT NULL,
  `EnvironmentDefinitionId` int DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_McpGrants_Action_EnvironmentDefinitionId` (`Action`,`EnvironmentDefinitionId`),
  KEY `IX_McpGrants_EnvironmentDefinitionId` (`EnvironmentDefinitionId`),
  KEY `IX_McpGrants_GroupId` (`GroupId`),
  KEY `IX_McpGrants_UserId` (`UserId`),
  CONSTRAINT `FK_McpGrants_EnvironmentDefinitions_EnvironmentDefinitionId` FOREIGN KEY (`EnvironmentDefinitionId`) REFERENCES `EnvironmentDefinitions` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_McpGrants_Groups_GroupId` FOREIGN KEY (`GroupId`) REFERENCES `Groups` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_McpGrants_Users_UserId` FOREIGN KEY (`UserId`) REFERENCES `Users` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_McpGrants_Action` CHECK ((`Action` in (_utf8mb4'reachability.run',_utf8mb4'actions.run',_utf8mb4'*'))),
  CONSTRAINT `CK_McpGrants_Subject` CHECK ((((`UserId` is null) + (`GroupId` is null)) = 1))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `McpPermissionRequests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `McpPermissionRequests` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `AgentId` int NOT NULL,
  `Action` varchar(50) NOT NULL,
  `EnvironmentDefinitionId` int DEFAULT NULL,
  `Reason` varchar(500) DEFAULT NULL,
  `Status` varchar(20) NOT NULL,
  `DecidedAt` datetime(6) DEFAULT NULL,
  `DecidedByUserId` int DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_McpPermissionRequests_AgentId_Status` (`AgentId`,`Status`),
  KEY `IX_McpPermissionRequests_DecidedByUserId` (`DecidedByUserId`),
  KEY `IX_McpPermissionRequests_EnvironmentDefinitionId` (`EnvironmentDefinitionId`),
  CONSTRAINT `FK_McpPermissionRequests_EnvironmentDefinitions_EnvironmentDefi~` FOREIGN KEY (`EnvironmentDefinitionId`) REFERENCES `EnvironmentDefinitions` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_McpPermissionRequests_McpAgents_AgentId` FOREIGN KEY (`AgentId`) REFERENCES `McpAgents` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_McpPermissionRequests_Users_DecidedByUserId` FOREIGN KEY (`DecidedByUserId`) REFERENCES `Users` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `CK_McpPermissionRequests_Status` CHECK ((`Status` in (_utf8mb4'Pending',_utf8mb4'Approved',_utf8mb4'Denied')))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `MenuRole`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MenuRole` (
  `MenuId` int NOT NULL,
  `RolesId` int NOT NULL,
  PRIMARY KEY (`MenuId`,`RolesId`),
  KEY `IX_MenuRole_RolesId` (`RolesId`),
  CONSTRAINT `FK_MenuRole_Menus_MenuId` FOREIGN KEY (`MenuId`) REFERENCES `Menus` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_MenuRole_Roles_RolesId` FOREIGN KEY (`RolesId`) REFERENCES `Roles` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Menus`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Menus` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(50) NOT NULL,
  `Path` varchar(200) NOT NULL,
  `IsActive` tinyint(1) NOT NULL,
  `HideBackButton` tinyint(1) NOT NULL,
  `IsVisible` tinyint(1) NOT NULL,
  `Order` int DEFAULT NULL,
  `ParentId` int DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Menus_ParentId` (`ParentId`),
  CONSTRAINT `FK_Menus_Menus_ParentId` FOREIGN KEY (`ParentId`) REFERENCES `Menus` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Projects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Projects` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `Description` varchar(500) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Projects_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ProviderEnvironmentGroupRoles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProviderEnvironmentGroupRoles` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ProviderEnvironmentId` int NOT NULL,
  `GroupId` int NOT NULL,
  `RoleId` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ProviderEnvironmentGroupRoles_ProviderEnvironmentId_GroupId_~` (`ProviderEnvironmentId`,`GroupId`,`RoleId`),
  KEY `IX_ProviderEnvironmentGroupRoles_GroupId` (`GroupId`),
  KEY `IX_ProviderEnvironmentGroupRoles_RoleId` (`RoleId`),
  CONSTRAINT `FK_ProviderEnvironmentGroupRoles_Groups_GroupId` FOREIGN KEY (`GroupId`) REFERENCES `Groups` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ProviderEnvironmentGroupRoles_ProviderEnvironments_ProviderE~` FOREIGN KEY (`ProviderEnvironmentId`) REFERENCES `ProviderEnvironments` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ProviderEnvironmentGroupRoles_Roles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `Roles` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ProviderEnvironments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProviderEnvironments` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ProviderId` int NOT NULL,
  `EnvironmentDefinitionId` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ProviderEnvironments_ProviderId_EnvironmentDefinitionId` (`ProviderId`,`EnvironmentDefinitionId`),
  KEY `IX_ProviderEnvironments_EnvironmentDefinitionId` (`EnvironmentDefinitionId`),
  CONSTRAINT `FK_ProviderEnvironments_EnvironmentDefinitions_EnvironmentDefin~` FOREIGN KEY (`EnvironmentDefinitionId`) REFERENCES `EnvironmentDefinitions` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_ProviderEnvironments_Providers_ProviderId` FOREIGN KEY (`ProviderId`) REFERENCES `Providers` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=115 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Providers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Providers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Providers_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=216 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ProxyConnections`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProxyConnections` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `SourceServerId` int NOT NULL,
  `TargetServerId` int NOT NULL,
  `Direction` varchar(20) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ProxyConnections_SourceServerId` (`SourceServerId`),
  KEY `IX_ProxyConnections_TargetServerId` (`TargetServerId`),
  CONSTRAINT `FK_ProxyConnections_Servers_SourceServerId` FOREIGN KEY (`SourceServerId`) REFERENCES `Servers` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_ProxyConnections_Servers_TargetServerId` FOREIGN KEY (`TargetServerId`) REFERENCES `Servers` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_ProxyConnections_DifferentServers` CHECK ((`SourceServerId` <> `TargetServerId`)),
  CONSTRAINT `CK_ProxyConnections_Direction` CHECK ((`Direction` in (_utf8mb4'Outgoing',_utf8mb4'Incoming')))
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ProxyRoutes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ProxyRoutes` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ProxyConnectionId` int NOT NULL,
  `Route` varchar(200) NOT NULL,
  `MappedTo` varchar(50) DEFAULT NULL,
  `TargetServerApplicationId` int DEFAULT NULL,
  `TargetProxyConnectionId` int DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `ListenPort` int DEFAULT NULL,
  `VirtualHost` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ProxyRoutes_ProxyConnectionId_VirtualHost_ListenPort_Route` (`ProxyConnectionId`,`VirtualHost`,`ListenPort`,`Route`),
  KEY `IX_ProxyRoutes_TargetProxyConnectionId` (`TargetProxyConnectionId`),
  KEY `IX_ProxyRoutes_TargetServerApplicationId` (`TargetServerApplicationId`),
  CONSTRAINT `FK_ProxyRoutes_ProxyConnections_ProxyConnectionId` FOREIGN KEY (`ProxyConnectionId`) REFERENCES `ProxyConnections` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_ProxyRoutes_ProxyConnections_TargetProxyConnectionId` FOREIGN KEY (`TargetProxyConnectionId`) REFERENCES `ProxyConnections` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_ProxyRoutes_ServerApplications_TargetServerApplicationId` FOREIGN KEY (`TargetServerApplicationId`) REFERENCES `ServerApplications` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=314 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ReachabilityTests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ReachabilityTests` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ServerId` int DEFAULT NULL,
  `Hostname` varchar(200) NOT NULL,
  `Port` int NOT NULL,
  `Description` varchar(200) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ReachabilityTests_ServerId` (`ServerId`),
  CONSTRAINT `FK_ReachabilityTests_Servers_ServerId` FOREIGN KEY (`ServerId`) REFERENCES `Servers` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_ReachabilityTests_Port` CHECK ((`Port` between 1 and 65535))
) ENGINE=InnoDB AUTO_INCREMENT=363 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Roles` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Label` varchar(100) NOT NULL,
  `ScopeEnum` varchar(20) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Roles_Name` (`Name`)
) ENGINE=InnoDB AUTO_INCREMENT=60 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `RoleUser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `RoleUser` (
  `RolesId` int NOT NULL,
  `UsersId` int NOT NULL,
  PRIMARY KEY (`RolesId`,`UsersId`),
  KEY `IX_RoleUser_UsersId` (`UsersId`),
  CONSTRAINT `FK_RoleUser_Roles_RolesId` FOREIGN KEY (`RolesId`) REFERENCES `Roles` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_RoleUser_Users_UsersId` FOREIGN KEY (`UsersId`) REFERENCES `Users` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ServerActions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServerActions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Label` varchar(100) NOT NULL,
  `Order` int NOT NULL,
  `CommandTemplateId` int DEFAULT NULL,
  `CustomScript` longtext,
  `ParameterValuesJson` json NOT NULL,
  `RequiresConfirmation` tinyint(1) NOT NULL,
  `RequiresSudo` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_ServerActions_CommandTemplateId` (`CommandTemplateId`),
  KEY `IX_ServerActions_Order` (`Order`),
  CONSTRAINT `FK_ServerActions_CommandTemplates_CommandTemplateId` FOREIGN KEY (`CommandTemplateId`) REFERENCES `CommandTemplates` (`Id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ServerApplicationDependencies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServerApplicationDependencies` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `SourceServerApplicationId` int NOT NULL,
  `Url` varchar(500) NOT NULL,
  `Description` varchar(200) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ServerApplicationDependencies_SourceServerApplicationId_Url` (`SourceServerApplicationId`,`Url`),
  CONSTRAINT `FK_ServerApplicationDependencies_ServerApplications_SourceServe~` FOREIGN KEY (`SourceServerApplicationId`) REFERENCES `ServerApplications` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=108 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ServerApplications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServerApplications` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ServerId` int NOT NULL,
  `ApplicationVersionId` int NOT NULL,
  `ExposedPort` int NOT NULL,
  `ProxyRouteId` int DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `ComposeDirectory` varchar(300) DEFAULT NULL,
  `ContainerImage` varchar(300) DEFAULT NULL,
  `ContainerName` varchar(200) DEFAULT NULL,
  `HaRole` varchar(20) DEFAULT NULL,
  `HostPort` int DEFAULT NULL,
  `Runtime` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ServerApplications_ProxyRouteId` (`ProxyRouteId`),
  KEY `IX_ServerApplications_ApplicationVersionId` (`ApplicationVersionId`),
  KEY `IX_ServerApplications_ServerId` (`ServerId`),
  CONSTRAINT `FK_ServerApplications_ApplicationVersions_ApplicationVersionId` FOREIGN KEY (`ApplicationVersionId`) REFERENCES `ApplicationVersions` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_ServerApplications_ProxyRoutes_ProxyRouteId` FOREIGN KEY (`ProxyRouteId`) REFERENCES `ProxyRoutes` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_ServerApplications_Servers_ServerId` FOREIGN KEY (`ServerId`) REFERENCES `Servers` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_ServerApplications_HaRole` CHECK ((`HaRole` in (_utf8mb4'Primary',_utf8mb4'Secondary'))),
  CONSTRAINT `CK_ServerApplications_Runtime` CHECK ((`Runtime` in (_utf8mb4'Container',_utf8mb4'Native')))
) ENGINE=InnoDB AUTO_INCREMENT=322 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ServerCredentials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServerCredentials` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(200) NOT NULL,
  `Username` varchar(200) NOT NULL,
  `AuthType` varchar(20) NOT NULL,
  `EncryptedSecret` longtext NOT NULL,
  `EncryptedPassphrase` longtext,
  `KeyVersion` int NOT NULL,
  `NeedsReauth` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `EncryptedSudoSecret` longtext,
  `SudoKeyVersion` int DEFAULT NULL,
  `AllowOffline` tinyint(1) NOT NULL DEFAULT '0',
  `OwnerUserId` int DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ServerCredentials_Name` (`Name`),
  KEY `IX_ServerCredentials_OwnerUserId` (`OwnerUserId`),
  CONSTRAINT `FK_ServerCredentials_Users_OwnerUserId` FOREIGN KEY (`OwnerUserId`) REFERENCES `Users` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_ServerCredentials_AuthType` CHECK ((`AuthType` in (_utf8mb4'Password',_utf8mb4'PrivateKey')))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ServerMetricSamples`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServerMetricSamples` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ServerId` int NOT NULL,
  `CapturedAtUtc` datetime(6) NOT NULL,
  `ResolutionMinutes` int NOT NULL,
  `Bucket` datetime(6) NOT NULL,
  `CpuPercent` double NOT NULL,
  `CpuCores` int NOT NULL,
  `MemoryTotalMb` bigint NOT NULL,
  `MemoryUsedMb` bigint NOT NULL,
  `SwapTotalMb` bigint NOT NULL,
  `SwapUsedMb` bigint NOT NULL,
  `DiskTotalGb` double NOT NULL,
  `DiskUsedGb` double NOT NULL,
  `Load1` double NOT NULL,
  `Load5` double NOT NULL,
  `Load15` double NOT NULL,
  `UptimeSeconds` bigint NOT NULL,
  `ProcessCount` int NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_ServerMetricSamples_ServerId_ResolutionMinutes_Bucket` (`ServerId`,`ResolutionMinutes`,`Bucket`),
  KEY `IX_ServerMetricSamples_ResolutionMinutes_Bucket` (`ResolutionMinutes`,`Bucket`),
  CONSTRAINT `FK_ServerMetricSamples_Servers_ServerId` FOREIGN KEY (`ServerId`) REFERENCES `Servers` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=86438 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Servers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Servers` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ProviderEnvironmentId` int NOT NULL,
  `Name` varchar(200) NOT NULL,
  `IpAddress` varchar(200) NOT NULL,
  `Hostname` varchar(200) NOT NULL,
  `SshPort` int NOT NULL DEFAULT '22',
  `CredentialId` int DEFAULT NULL,
  `HostKeyFingerprint` varchar(100) DEFAULT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `JumpServerId` int DEFAULT NULL,
  `CpuCores` int DEFAULT NULL,
  `DiskGb` int DEFAULT NULL,
  `HaNode` varchar(20) DEFAULT NULL,
  `ManagedBy` varchar(100) DEFAULT NULL,
  `MemoryGb` int DEFAULT NULL,
  `OperatingSystem` varchar(100) DEFAULT NULL,
  `PublicIpAddress` varchar(45) DEFAULT NULL,
  `FileTransferCredentialId` int DEFAULT NULL,
  `FileTransferPort` int DEFAULT NULL,
  `FileTransferProtocol` varchar(10) DEFAULT NULL,
  `OsEolDate` datetime(6) DEFAULT NULL,
  `OsName` varchar(100) DEFAULT NULL,
  `OsUpdateCheckedAt` datetime(6) DEFAULT NULL,
  `OsUpdateDetail` varchar(300) DEFAULT NULL,
  `OsUpdateLtsOnly` tinyint(1) DEFAULT NULL,
  `OsUpdateStatus` varchar(20) DEFAULT NULL,
  `OsUpdateTarget` varchar(50) DEFAULT NULL,
  `OsUpdateTargetLts` tinyint(1) DEFAULT NULL,
  `OsVersion` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Servers_ProviderEnvironmentId` (`ProviderEnvironmentId`),
  KEY `IX_Servers_CredentialId` (`CredentialId`),
  KEY `IX_Servers_JumpServerId` (`JumpServerId`),
  KEY `IX_Servers_FileTransferCredentialId` (`FileTransferCredentialId`),
  CONSTRAINT `FK_Servers_ProviderEnvironments_ProviderEnvironmentId` FOREIGN KEY (`ProviderEnvironmentId`) REFERENCES `ProviderEnvironments` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_Servers_ServerCredentials_CredentialId` FOREIGN KEY (`CredentialId`) REFERENCES `ServerCredentials` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_Servers_ServerCredentials_FileTransferCredentialId` FOREIGN KEY (`FileTransferCredentialId`) REFERENCES `ServerCredentials` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `FK_Servers_Servers_JumpServerId` FOREIGN KEY (`JumpServerId`) REFERENCES `Servers` (`Id`) ON DELETE RESTRICT,
  CONSTRAINT `CK_Servers_FileTransferProtocol` CHECK (((`FileTransferProtocol` is null) or (`FileTransferProtocol` in (_utf8mb4'Sftp',_utf8mb4'Ftp',_utf8mb4'Ftps'))))
) ENGINE=InnoDB AUTO_INCREMENT=193 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `ServerUpdatePolicies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ServerUpdatePolicies` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Enabled` tinyint(1) NOT NULL,
  `LtsOnly` tinyint(1) NOT NULL,
  `UpdatedBy` longtext NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Sessions` (
  `Id` varchar(64) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `Payload` longtext NOT NULL,
  `ExpiresAt` datetime(6) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `IX_Sessions_ExpiresAt` (`ExpiresAt`),
  KEY `IX_Sessions_Username` (`Username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Translations` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `EntityType` varchar(50) NOT NULL,
  `EntityId` int NOT NULL,
  `Field` varchar(50) NOT NULL,
  `Language` varchar(10) NOT NULL,
  `Value` varchar(200) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Translations_EntityType_EntityId_Field_Language` (`EntityType`,`EntityId`,`Field`,`Language`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `TunnelServices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TunnelServices` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `ServerId` int NOT NULL,
  `Name` varchar(100) NOT NULL,
  `Mode` varchar(10) NOT NULL,
  `TargetHost` varchar(255) NOT NULL DEFAULT '127.0.0.1',
  `TargetPort` int DEFAULT NULL,
  `LocalPort` int DEFAULT NULL,
  `RemotePort` int DEFAULT NULL,
  `Kind` varchar(10) NOT NULL DEFAULT 'Tcp',
  `OpenPath` varchar(200) DEFAULT NULL,
  `AutoStart` tinyint(1) NOT NULL,
  `Enabled` tinyint(1) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_TunnelServices_ServerId_Name` (`ServerId`,`Name`),
  CONSTRAINT `FK_TunnelServices_Servers_ServerId` FOREIGN KEY (`ServerId`) REFERENCES `Servers` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `CK_TunnelServices_Kind` CHECK ((`Kind` in (_utf8mb4'Tcp',_utf8mb4'Http',_utf8mb4'Https'))),
  CONSTRAINT `CK_TunnelServices_Mode` CHECK ((`Mode` in (_utf8mb4'Local',_utf8mb4'Dynamic',_utf8mb4'Remote')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `TunnelSessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `TunnelSessions` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `SessionKey` varchar(100) NOT NULL,
  `UserId` int NOT NULL,
  `ActorUsername` varchar(100) NOT NULL,
  `ClientId` varchar(100) DEFAULT NULL,
  `ServerId` int NOT NULL,
  `ServerApplicationId` int DEFAULT NULL,
  `LocalPort` int DEFAULT NULL,
  `TargetHost` varchar(255) NOT NULL,
  `TargetPort` int DEFAULT NULL,
  `StartedAt` datetime(6) NOT NULL,
  `LastSeenAt` datetime(6) NOT NULL,
  `EndedAt` datetime(6) DEFAULT NULL,
  `Outcome` varchar(20) NOT NULL,
  `ErrorCode` varchar(100) DEFAULT NULL,
  `Mode` varchar(10) NOT NULL DEFAULT 'Local',
  `RemotePort` int DEFAULT NULL,
  `TunnelServiceId` int DEFAULT NULL,
  `Transport` varchar(10) NOT NULL DEFAULT 'Client',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_TunnelSessions_UserId_SessionKey` (`UserId`,`SessionKey`),
  KEY `IX_TunnelSessions_ActorUsername` (`ActorUsername`),
  KEY `IX_TunnelSessions_Outcome_LastSeenAt` (`Outcome`,`LastSeenAt`),
  KEY `IX_TunnelSessions_ServerId` (`ServerId`),
  KEY `IX_TunnelSessions_ServerApplicationId` (`ServerApplicationId`),
  KEY `IX_TunnelSessions_TunnelServiceId` (`TunnelServiceId`),
  CONSTRAINT `FK_TunnelSessions_TunnelServices_TunnelServiceId` FOREIGN KEY (`TunnelServiceId`) REFERENCES `TunnelServices` (`Id`) ON DELETE SET NULL,
  CONSTRAINT `CK_TunnelSessions_Mode` CHECK ((`Mode` in (_utf8mb4'Local',_utf8mb4'Dynamic',_utf8mb4'Remote'))),
  CONSTRAINT `CK_TunnelSessions_Outcome` CHECK ((`Outcome` in (_utf8mb4'Active',_utf8mb4'Stopped',_utf8mb4'Error',_utf8mb4'Stale'))),
  CONSTRAINT `CK_TunnelSessions_Transport` CHECK ((`Transport` in (_utf8mb4'Client',_utf8mb4'Server')))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
DROP TABLE IF EXISTS `Users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `Users` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Surname` varchar(100) NOT NULL,
  `Username` varchar(100) NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UpdatedAt` datetime(6) NOT NULL,
  `Version` int NOT NULL,
  `Theme` varchar(10) NOT NULL DEFAULT 'system',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `IX_Users_Username` (`Username`),
  CONSTRAINT `CK_Users_Theme` CHECK ((`Theme` in (_utf8mb4'light',_utf8mb4'dark',_utf8mb4'system')))
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

LOCK TABLES `__EFMigrationsHistory` WRITE;
/*!40000 ALTER TABLE `__EFMigrationsHistory` DISABLE KEYS */;
REPLACE INTO `__EFMigrationsHistory` VALUES ('20261025215632_InitialIdentity','10.0.12'),('20261025223138_Inventory','10.0.12'),('20261025230904_TopologyAndDiagrams','10.0.12'),('20261025232519_RemoteManagement','10.0.12'),('20261026222721_SharedSessions','10.0.12'),('20261027181558_AddServerJumpHost','10.0.12'),('20261028143828_ApplicationHostnameAndApiKeys','10.0.12'),('20261028150357_ApplicationIgnoreSslErrors','10.0.12'),('20261028160404_ApplicationEnvironmentsAndApiCalls','10.0.12'),('20261028163304_ApplicationApiCallBinary','10.0.12'),('20261029085250_ApplicationIsFrontend','10.0.12'),('20261029105835_Translations','10.0.12'),('20261029145806_ApplicationTypes','10.0.12'),('20261029163319_InventoryDetails','10.0.12'),('20261103112700_AddFileTransfer','10.0.12'),('20261109113804_McpFoundation','10.0.12'),('20261110090600_McpGrants','10.0.12'),('20261110220056_AddTunnelSessions','10.0.12'),('20261111085400_AddTunnelServices','10.0.12'),('20261111144424_ScrubApplicationApiCallUrls','10.0.12'),('20261111162949_ExpandAuditKinds','10.0.12'),('20261111191925_AddAuditHashChain','10.0.12'),('20261111212502_McpApprovals','10.0.12'),('20261112155150_AddDownloadTickets','10.0.12'),('20261112231450_AddUserTheme','10.0.12'),('20261113213926_AddConnectionPolicy','10.0.12'),('20261115171619_McpAgentPermissions','10.0.12'),('20261116100050_UpdateMcpAgentsMenu','10.0.12'),('20261117173509_SudoCommands','10.0.12'),('20261118092910_ClientEvents','10.0.12'),('20261118093034_ClientCheckAuditKind','10.0.12'),('20261118110802_CredentialDistribution','10.0.12'),('20261119154436_ApplicationTypeHAProxy','10.0.12'),('20261119172736_ApplicationTypesConfig','10.0.12'),('20261120130042_CommandExecutionQueryKind','10.0.12'),('20261120130200_DatabaseVendorTypes','10.0.12'),('20261120145534_ServerOsUpdates','10.0.12'),('20261125143155_HaproxyInstances','10.0.12'),('20261125145020_HaproxySnapshots','10.0.12'),('20261125150048_HaproxyMenu','10.0.12'),('20261125151951_HaproxyMetrics','10.0.12'),('20261125153518_HaproxyClusters','10.0.12'),('20261125155331_HaproxyProtocolMetrics','10.0.12'),('20261126093702_HaproxyRouteMode','10.0.12'),('20261130213658_Certificates','10.0.12'),('20261130214333_CertificatesMenu','10.0.12'),('20261130221915_CertificateKeys','10.0.12'),('20261130223316_CertificateDeployments','10.0.12'),('20261130225357_AcmeOrders','10.0.12'),('20261201002202_CertificateKeyExportTokens','10.0.12'),('20261202141622_DiagramVirtualHostsAndDependencies','10.0.12'),('20261202141638_DiagramNodesEntityKeyIndex','10.0.12'),('20261202151835_HostMetrics','10.0.12'),('20261203090714_TokensMenu','10.0.12'),('20261207150112_HaproxyServerRuntimeFlags','10.0.12'),('20261208135902_ServerActions','10.0.12');
/*!40000 ALTER TABLE `__EFMigrationsHistory` ENABLE KEYS */;
UNLOCK TABLES;
