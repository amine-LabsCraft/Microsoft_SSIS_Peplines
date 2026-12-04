[← TP2](../TP2_SSIS_Packages/README.md) · [Accueil](../README.md) · [TP4 →](../TP4_SSAS_Cube_OLAP/README.md)

# TP3 : Alimentation de l'entrepôt avec SSIS

**L'idée :** les ventes sont dans `GestionDB`, mais l'analyse se fait dans `DataDW`. Deux packages SSIS transportent les données de l'une à l'autre et les réorganisent en chemin.

📄 [Rapport complet (PDF)](Rapport_TP3.pdf)

```mermaid
flowchart LR
    A[(GestionDB<br>base de gestion)] -->|"package 1 : copier"| B[(GestionDBStaging<br>copie de travail)]
    B -->|"package 2 : transformer"| C[(DataDW<br>entrepôt)]
```

**Pourquoi une copie intermédiaire ?** Pour faire les calculs sans ralentir la base que l'entreprise utilise tous les jours.

## Package 1 : copier

`import_data_to_staging_db.dtsx` vide puis recopie les cinq tables, en commençant par celles qui ne dépendent d'aucune autre.

![Exécution réussie du package de copie](captures/02_chargement_staging.png)

## Package 2 : transformer

`import_data_into_dw.dtsx` vide l'entrepôt, remplit les trois dimensions, puis la table des ventes.

![Exécution réussie du package qui remplit l'entrepôt](captures/03_chargement_entrepot.png)

L'entrepôt utilise des clés numériques, calculées à partir des codes d'origine :

| Dimension | Avant | Après |
|---|---|---|
| Produit | `P01` | `1` |
| Région et vendeur | `R02` et `E02` | `202` |
| Date | 5 janvier 2025 | `20250105` |

## Résultat

| Contrôle | `GestionDB` | `DataDW` |
|---|---:|---:|
| Lignes de vente | 20 | 20 |
| Quantité totale | 58 | 58 |
| Montant total | 54 864 | 54 864 |

Les totaux sont identiques. Les packages peuvent être relancés sans créer de doublons, car chacun vide ses tables avant de les remplir.

## Exécuter

1. Créez `GestionDB` et `DataDW` avec les scripts du [TP1](../TP1_Modelisation_SQL/README.md).
2. Exécutez [`00_creation_staging.sql`](sql/00_creation_staging.sql).
3. Ouvrez `ssis_db_to_dw_mapping_prj.slnx` dans Visual Studio.
4. Lancez `import_data_to_staging_db.dtsx`, puis `import_data_into_dw.dtsx`.
5. Contrôlez le résultat avec [`99_verification.sql`](sql/99_verification.sql).

Les connexions utilisent `.\SQLEXPRESS` et l'authentification Windows. Si votre instance a un autre nom, modifiez les trois fichiers `.conmgr`. Les requêtes et expressions des packages sont réunies dans [`requetes_des_packages.sql`](sql/requetes_des_packages.sql).

## À retenir

- **L'ordre compte.** Une vente ne peut entrer dans l'entrepôt que si son produit, sa région et sa date y sont déjà.
- **`TRUNCATE` ne fonctionne pas partout.** SQL Server le refuse sur une table référencée par une clé étrangère : il faut `DELETE`, en commençant par les ventes.
