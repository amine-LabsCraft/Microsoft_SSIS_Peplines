
USE GestionDB ; 
SELECT * FROM Vendeur;
SELECT * FROM Region;
SELECT * FROM Produit;
SELECT * FROM Commande;
SELECT * FROM LigneCommande;
GO


SELECT 'Vendeur' AS nom_table, COUNT(*) AS nombre
FROM Vendeur

UNION ALL

SELECT 'Region', COUNT(*)
FROM Region

UNION ALL

SELECT 'Produit', COUNT(*)
FROM Produit

UNION ALL

SELECT 'Commande', COUNT(*)
FROM Commande

UNION ALL

SELECT 'LigneCommande', COUNT(*)
FROM LigneCommande;

SELECT
    C.ord_id,
    C.ord_date,
    COUNT(LC.prod_id) AS nombre_produits
FROM Commande AS C
INNER JOIN LigneCommande AS LC
    ON C.ord_id = LC.ord_id
GROUP BY
    C.ord_id,
    C.ord_date
ORDER BY
    C.ord_id;


----------------------------------------------------------------------------------



--  Le nombre de commandes par employé 

SELECT  emp_id , COUNT(*) AS Nombre_commande
FROM Commande 
GROUP BY emp_id ;

-- Le nombre de commandes par produit.  
SELECT  prod_id , COUNT(ord_id) 
FROM LigneCommande
GROUP BY prod_id ;

-- Le nombre de commandes par catégorie de produit.
-- DISTINCT : une commande de deux produits informatiques ne compte qu'une fois.
SELECT category, COUNT(DISTINCT ord_id) AS nombreCommande
FROM Produit
JOIN LigneCommande ON LigneCommande.prod_id = Produit.prod_id 
GROUP BY category;

-- Le nombre de commandes par date. 
SELECT ord_date , COUNT(ord_id)
FROM Commande
GROUP BY ord_date ; 

-- Le NOMBRE total des commandes par employé. 
SELECT Vendeur.emp_id, emp_name,  COUNT(ord_id) AS nombre_commande
FROM Commande 
JOIN Vendeur ON Vendeur.emp_id = Commande.emp_id 
GROUP BY Vendeur.emp_id , Vendeur.emp_name ; 

-- Le montant total des commandes par employe  


SELECT V.emp_id , SUM(LC.quantity * LC.unit_price) AS Montant 
FROM Commande AS C
JOIN LigneCommande AS LC ON LC.ord_id = C.ord_id 
JOIN Vendeur AS V ON V.emp_id = C.emp_id
GROUP BY V.emp_id , V.emp_name ;

-- Le montant total des commandes par date

SELECT
    C.ord_date,
    SUM(LC.quantity * LC.unit_price) AS Montant_Total
FROM Commande AS C
JOIN LigneCommande AS LC
    ON LC.ord_id = C.ord_id
GROUP BY C.ord_date
ORDER BY C.ord_date;

-- Le montant total des commandes par catégorie de produit.  
SELECT P.category , SUM(LC.quantity * LC.unit_price ) AS Montant 
FROM Produit AS P 
JOIN LigneCommande AS LC ON P.prod_id = LC.prod_id 
GROUP BY P.category ; 
