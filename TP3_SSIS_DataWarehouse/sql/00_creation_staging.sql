/* =====================================================================
   TP3 SSIS - Script 00 : base intermédiaire GestionDBStaging
   Crée la base et ses cinq tables, vides et sans clé étrangère, avec la
   structure attendue par les packages. Aucune table existante n'est modifiée.
   ===================================================================== */
USE master;
GO
IF DB_ID('GestionDBStaging') IS NULL
    CREATE DATABASE GestionDBStaging;
GO
USE GestionDBStaging;
GO

IF OBJECT_ID('dbo.Vendeur') IS NULL
CREATE TABLE dbo.Vendeur (
    emp_id   NVARCHAR(10) NULL,
    emp_name NVARCHAR(40) NULL
);

IF OBJECT_ID('dbo.Region') IS NULL
CREATE TABLE dbo.Region (
    reg_id   NVARCHAR(10) NULL,
    reg_name NVARCHAR(20) NULL
);

-- emp_id et emp_name ne servent pas, mais le package les attend dans la table.
IF OBJECT_ID('dbo.Produit') IS NULL
CREATE TABLE dbo.Produit (
    prod_id   NVARCHAR(10)  NULL,
    prod_name NVARCHAR(100) NULL,
    category  NVARCHAR(30)  NULL,
    emp_id    NVARCHAR(10)  NULL,
    emp_name  NVARCHAR(40)  NULL
);

IF OBJECT_ID('dbo.Commande') IS NULL
CREATE TABLE dbo.Commande (
    reg_id   NVARCHAR(10)  NULL,
    ord_id   NUMERIC(10,0) NULL,
    emp_id   NVARCHAR(10)  NULL,
    ord_date NVARCHAR(10)  NULL
);

IF OBJECT_ID('dbo.LigneCommande') IS NULL
CREATE TABLE dbo.LigneCommande (
    ord_id     NUMERIC(10,0) NULL,
    prod_id    NVARCHAR(10)  NULL,
    quantity   NUMERIC(2,0)  NULL,
    unit_price NUMERIC(10,0) NULL
);
GO
