/* =====================================================================
   TP3 SSIS - Script 99 : Vérification finale
   À exécuter après les deux packages.
   ===================================================================== */

-- 1) Staging : copie conforme de GestionDB
USE GestionDBStaging;
SELECT 'Vendeur' AS table_staging, COUNT(*) AS nb_lignes, 10 AS attendu FROM dbo.Vendeur
UNION ALL SELECT 'Produit',       COUNT(*), 10 FROM dbo.Produit
UNION ALL SELECT 'Region',        COUNT(*), 10 FROM dbo.Region
UNION ALL SELECT 'Commande',      COUNT(*), 10 FROM dbo.Commande
UNION ALL SELECT 'LigneCommande', COUNT(*), 20 FROM dbo.LigneCommande;
GO

-- 2) Data Warehouse : nombre de lignes
USE DataDW;
SELECT 'DimProduit' AS table_dw, COUNT(*) AS nb_lignes, 10 AS attendu FROM dbo.DimProduit
UNION ALL SELECT 'DimRegion',  COUNT(*), 10 FROM dbo.DimRegion
UNION ALL SELECT 'DimTime',    COUNT(*), 10 FROM dbo.DimTime
UNION ALL SELECT 'FactVentes', COUNT(*), 20 FROM dbo.FactVentes;
GO

-- 3) Les clés générées (attendu : 1..10 / 101, 202 ... 1010 / 20250105 ...)
SELECT dim_prod_key, RTRIM(libelle) AS libelle, RTRIM(category) AS category FROM dbo.DimProduit ORDER BY dim_prod_key;
SELECT dim_region_key, RTRIM(employee) AS employee, RTRIM(region) AS region FROM dbo.DimRegion ORDER BY dim_region_key;
SELECT * FROM dbo.DimTime ORDER BY dim_time_key;
GO

-- 4) Les totaux doivent être identiques à ceux de la source GestionDB
SELECT 'DataDW' AS origine, SUM(quantity) AS quantite_totale, SUM(amount) AS chiffre_affaires
FROM dbo.FactVentes
UNION ALL
SELECT 'GestionDB', SUM(quantity), SUM(quantity * unit_price)
FROM GestionDB.dbo.LigneCommande;
-- Attendu : 58 et 54864 sur les deux lignes
GO

-- 5) La récompense : chiffre d'affaires par mois et par catégorie
SELECT t.[year] AS annee, t.mois, RTRIM(p.category) AS categorie, SUM(f.amount) AS chiffre_affaires
FROM dbo.FactVentes f
JOIN dbo.DimTime    t ON t.dim_time_key = f.dim_time_key
JOIN dbo.DimProduit p ON p.dim_prod_key = f.dim_prod_key
GROUP BY t.[year], t.mois, p.category
ORDER BY t.[year], t.mois, chiffre_affaires DESC;
GO
