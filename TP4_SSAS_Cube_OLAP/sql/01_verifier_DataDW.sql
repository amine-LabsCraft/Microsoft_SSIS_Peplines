/* =====================================================================
   TP4 - Étape 0 : vérifier que le Data Warehouse est prêt
   À exécuter sur localhost\SQLEXPRESS
   Le cube lit DataDW : s'il est vide, le cube sera vide.
   ===================================================================== */
USE DataDW;
GO

-- 1) Les 4 tables et leur nombre de lignes
--    Attendu : DimProduit 10 · DimRegion 10 · DimTime 10 · FactVentes 20
SELECT 'DimProduit' AS table_dw, COUNT(*) AS nb_lignes FROM dbo.DimProduit
UNION ALL SELECT 'DimRegion',  COUNT(*) FROM dbo.DimRegion
UNION ALL SELECT 'DimTime',    COUNT(*) FROM dbo.DimTime
UNION ALL SELECT 'FactVentes', COUNT(*) FROM dbo.FactVentes;

-- 2) Totaux de la table de faits
--    Attendu : quantite 58 · montant 54864 (identiques au TP3)
SELECT SUM(quantity) AS quantite_totale, SUM(amount) AS montant_total
FROM dbo.FactVentes;

-- 3) Les clés étrangères (le Data Source View les transforme en liens)
--    Attendu : 3 lignes, de FactVentes vers chaque dimension
SELECT fk.name AS cle_etrangere,
       OBJECT_NAME(fk.parent_object_id)     AS table_faits,
       OBJECT_NAME(fk.referenced_object_id) AS dimension
FROM sys.foreign_keys AS fk
ORDER BY dimension;

/* Si les comptes sont à 0 : relancer le package import_data_into_dw.dtsx du TP3
   (F5 dans Visual Studio), puis réexécuter ce script. */
