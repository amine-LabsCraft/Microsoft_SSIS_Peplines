/* =====================================================================
   TP3 SSIS - Requêtes et expressions utilisées dans les packages
   Ne PAS exécuter ce fichier en entier : chaque bloc va dans un
   composant SSIS précis (indiqué dans le titre du bloc).
   ===================================================================== */

/* ---------------------------------------------------------------------
   [PHASE 2] Tâches d'exécution SQL "Truncate ... Table"
   Connexion : GestionDBStaging   (une requête par tâche)
   --------------------------------------------------------------------- */
TRUNCATE TABLE Vendeur;
TRUNCATE TABLE Produit;
TRUNCATE TABLE Region;
TRUNCATE TABLE Commande;
TRUNCATE TABLE LigneCommande;


/* ---------------------------------------------------------------------
   [PHASE 3] Tâche d'exécution SQL "SQL Vider le DW"   Connexion : DataDW
   DELETE et pas TRUNCATE : les dimensions sont référencées par des clés
   étrangères (TRUNCATE -> erreur 4712). Les faits d'abord.
   --------------------------------------------------------------------- */
DELETE FROM dbo.FactVentes;
DELETE FROM dbo.DimProduit;
DELETE FROM dbo.DimRegion;
DELETE FROM dbo.DimTime;


/* ---------------------------------------------------------------------
   [PHASE 3 - composant 2] Source OLE DB "Jointure Source" (import DimRegion)
   Mode : Commande SQL   Connexion : GestionDBStaging
   --------------------------------------------------------------------- */
SELECT DISTINCT c.reg_id, c.emp_id, v.emp_name, r.reg_name
FROM dbo.Commande c
JOIN dbo.Vendeur  v ON v.emp_id = c.emp_id
JOIN dbo.Region   r ON r.reg_id = c.reg_id;


/* ---------------------------------------------------------------------
   [PHASE 3 - composant 4] Source OLE DB "Ventes Source" (import FactVentes)
   Mode : Commande SQL   Connexion : GestionDBStaging
   --------------------------------------------------------------------- */
SELECT c.ord_date, c.emp_id, c.reg_id, l.prod_id, l.quantity, l.unit_price
FROM dbo.Commande c
JOIN dbo.LigneCommande l ON l.ord_id = c.ord_id;


/* ---------------------------------------------------------------------
   [PHASE 3] Expressions des colonnes dérivées (langage d'expressions SSIS,
   ce n'est PAS du SQL). Type proposé par SSIS : numeric [DT_NUMERIC] 18,0
   --------------------------------------------------------------------- */
-- dim_prod_key   : (DT_NUMERIC,18,0)SUBSTRING(TRIM(prod_id),2,9)
-- dim_region_key : (DT_NUMERIC,18,0)(SUBSTRING(TRIM(reg_id),2,9) + SUBSTRING(TRIM(emp_id),2,9))
-- dim_time_key   : (DT_NUMERIC,18,0)(YEAR((DT_DBDATE)ord_date) * 10000 + MONTH((DT_DBDATE)ord_date) * 100 + DAY((DT_DBDATE)ord_date))
-- annee          : (DT_I2)YEAR((DT_DBDATE)ord_date)
-- mois           : (DT_I2)MONTH((DT_DBDATE)ord_date)
-- jour           : (DT_I2)DAY((DT_DBDATE)ord_date)
-- montant        : (DT_NUMERIC,18,0)(quantity * unit_price)
