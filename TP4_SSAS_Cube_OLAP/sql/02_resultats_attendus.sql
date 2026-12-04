/* =====================================================================
   TP4 - Question 25 : les 3 rapports calculés en SQL
   Le cube doit afficher EXACTEMENT les mêmes chiffres.
   Si un chiffre diffère : le cube n'est pas à jour (le retraiter).
   ===================================================================== */
USE DataDW;
GO

-- a) Montant total par catégorie de produits
--    Attendu : Informatique 37200 · Mobilier 16100 · Fournitures 1564 (total 54864)
SELECT RTRIM(p.category) AS categorie, SUM(f.amount) AS montant
FROM dbo.FactVentes f
JOIN dbo.DimProduit p ON p.dim_prod_key = f.dim_prod_key
GROUP BY p.category
ORDER BY montant DESC;

-- b) Montant total par mois et par région (10 lignes)
SELECT t.mois, RTRIM(r.region) AS region, SUM(f.amount) AS montant
FROM dbo.FactVentes f
JOIN dbo.DimTime   t ON t.dim_time_key   = f.dim_time_key
JOIN dbo.DimRegion r ON r.dim_region_key = f.dim_region_key
GROUP BY t.mois, r.region
ORDER BY t.mois, r.region;

-- b bis) Sous-total par mois - Attendu : 1 -> 14905 · 2 -> 17005 · 3 -> 22954
SELECT t.mois, SUM(f.amount) AS montant
FROM dbo.FactVentes f
JOIN dbo.DimTime t ON t.dim_time_key = f.dim_time_key
GROUP BY t.mois
ORDER BY t.mois;

-- c) Montant par année, mois, région, employé, catégorie et produit (20 lignes)
SELECT t.[year] AS annee, t.mois, RTRIM(r.region) AS region, RTRIM(r.employee) AS employe,
       RTRIM(p.category) AS categorie, RTRIM(p.libelle) AS produit, SUM(f.amount) AS montant
FROM dbo.FactVentes f
JOIN dbo.DimTime    t ON t.dim_time_key   = f.dim_time_key
JOIN dbo.DimRegion  r ON r.dim_region_key = f.dim_region_key
JOIN dbo.DimProduit p ON p.dim_prod_key   = f.dim_prod_key
GROUP BY t.[year], t.mois, r.region, r.employee, p.category, p.libelle
ORDER BY annee, t.mois, region, employe, categorie, produit;
