/* =====================================================================
   TP4 - Étape 19 : droits du compte de service Analysis Services
   La source de données du cube utilise l'option « Utiliser le compte de
   service » : aucun mot de passe n'est enregistré dans le projet.

   Pourquoi : pendant le traitement, c'est le SERVICE Analysis Services
   (compte NT Service\MSSQLServerOLAPService) qui lit DataDW.
   Par défaut ce compte n'a aucun droit sur SQLEXPRESS : erreur
   « Login failed for user 'NT Service\MSSQLServerOLAPService' ».
   Ce script lui donne le droit de LIRE DataDW, et rien d'autre.
   ===================================================================== */
USE master;
GO
IF NOT EXISTS (SELECT 1 FROM sys.server_principals WHERE name = N'NT Service\MSSQLServerOLAPService')
    CREATE LOGIN [NT Service\MSSQLServerOLAPService] FROM WINDOWS;
GO
USE DataDW;
GO
IF NOT EXISTS (SELECT 1 FROM sys.database_principals WHERE name = N'NT Service\MSSQLServerOLAPService')
    CREATE USER [NT Service\MSSQLServerOLAPService] FOR LOGIN [NT Service\MSSQLServerOLAPService];
ALTER ROLE db_datareader ADD MEMBER [NT Service\MSSQLServerOLAPService];
GO

-- Vérification : attendu 1 ligne (le compte, rôle db_datareader)
SELECT u.name AS utilisateur, r.name AS role
FROM sys.database_role_members m
JOIN sys.database_principals u ON u.principal_id = m.member_principal_id
JOIN sys.database_principals r ON r.principal_id = m.role_principal_id
WHERE u.name = N'NT Service\MSSQLServerOLAPService';

/* ---- Pour annuler (revenir à l'état de départ) ----
USE DataDW;  DROP USER [NT Service\MSSQLServerOLAPService];
USE master;  DROP LOGIN [NT Service\MSSQLServerOLAPService];
*/
