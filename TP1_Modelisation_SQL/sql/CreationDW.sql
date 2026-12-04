-- Attention : ce script supprime puis recrée la base DataDW.
USE master;
GO

DROP DATABASE IF EXISTS DataDW;
GO

CREATE DATABASE DataDW;
GO

USE DataDW;
GO

-- 2. Création des tables de dimensions

-- Table DimProduit
CREATE TABLE DimProduit (
    dim_prod_key NUMERIC(18, 0) NOT NULL,
    libelle NCHAR(100) NULL,
    category NCHAR(30) NULL,
    CONSTRAINT PK_DimProduit PRIMARY KEY (dim_prod_key)
);
GO

-- Table DimRegion
CREATE TABLE DimRegion (
    dim_region_key NUMERIC(18, 0) NOT NULL,
    employee NCHAR(40) NULL,
    region NCHAR(50) NULL,
    CONSTRAINT PK_DimRegion PRIMARY KEY (dim_region_key)
);
GO

-- Table DimTime
CREATE TABLE DimTime (
    dim_time_key NUMERIC(18, 0) NOT NULL,
    [year] SMALLINT NULL,
    mois SMALLINT NULL,
    jour SMALLINT NULL,
    CONSTRAINT PK_DimTime PRIMARY KEY (dim_time_key)
);
GO

-- 3. Création de la table de faits (FactVentes / FacVentes)
-- Avec clé primaire composite et clés étrangères vers les 3 dimensions
CREATE TABLE FactVentes (
    dim_time_key NUMERIC(18, 0) NOT NULL,
    dim_prod_key NUMERIC(18, 0) NOT NULL,
    dim_region_key NUMERIC(18, 0) NOT NULL,
    quantity NUMERIC(5, 0) NULL,
    amount NUMERIC(18, 0) NULL,
    
    -- Clé primaire composite sur les 3 clés de dimensions
    CONSTRAINT PK_FactVentes PRIMARY KEY (dim_time_key, dim_prod_key, dim_region_key),
    
    -- Relations (Clés étrangères pour le schéma en étoile)
    CONSTRAINT FK_FactVentes_DimTime FOREIGN KEY (dim_time_key) 
        REFERENCES DimTime (dim_time_key),
    CONSTRAINT FK_FactVentes_DimProduit FOREIGN KEY (dim_prod_key) 
        REFERENCES DimProduit (dim_prod_key),
    CONSTRAINT FK_FactVentes_DimRegion FOREIGN KEY (dim_region_key) 
        REFERENCES DimRegion (dim_region_key)
);
GO
