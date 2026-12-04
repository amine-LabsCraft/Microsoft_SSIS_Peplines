[← Accueil](../README.md) · [TP2 →](../TP2_SSIS_Packages/README.md)

# TP1 : Modélisation décisionnelle et SQL

**L'idée :** avant d'analyser des ventes, il faut décider *quoi mesurer* et *selon quels axes*. Ce TP apprend à dessiner ce modèle, puis crée les deux bases utilisées dans la suite.

📄 [Rapport complet (PDF)](Rapport_TP1.pdf)

## 1. Modéliser

Le rapport propose une solution pour quatre exercices :

| Exercice | Sujet | Modèle |
|---|---|---|
| 1 | Ventes de vaisselle jetable | Étoile |
| 2 | Restauration rapide | Étoile, puis flocon |
| 3 | Magasins de chaussures | Étoile, tableau multidimensionnel |
| 4 | Agence de voyage | Étoile et hiérarchies |

## 2. Créer les bases

| Base | À quoi elle sert | Contenu |
|---|---|---|
| `GestionDB` | Enregistrer les ventes au quotidien | 10 vendeurs, 10 régions, 10 produits, 10 commandes, 20 lignes de commande |
| `DataDW` | Analyser les ventes | 3 dimensions et 1 table de faits, remplies au [TP3](../TP3_SSIS_DataWarehouse/README.md) |

`DataDW` suit un **schéma en étoile** : les ventes au centre, les axes d'analyse autour.

```mermaid
erDiagram
    DimProduit ||--o{ FactVentes : "quoi ?"
    DimRegion ||--o{ FactVentes : "où et par qui ?"
    DimTime ||--o{ FactVentes : "quand ?"
    FactVentes {
        numeric dim_time_key PK, FK
        numeric dim_prod_key PK, FK
        numeric dim_region_key PK, FK
        numeric quantity
        numeric amount
    }
    DimProduit {
        numeric dim_prod_key PK
        nchar libelle
        nchar category
    }
    DimRegion {
        numeric dim_region_key PK
        nchar employee
        nchar region
    }
    DimTime {
        numeric dim_time_key PK
        smallint year
        smallint mois
        smallint jour
    }
```

## 3. Exécuter les scripts

Sur l'instance `.\SQLEXPRESS`, dans cet ordre :

1. [`Creation.sql`](sql/Creation.sql) crée `GestionDB` et ses données.
2. [`Queries.sql`](sql/Queries.sql) compte les commandes et calcule les montants par employé, date et catégorie.
3. [`CreationDW.sql`](sql/CreationDW.sql) crée l'entrepôt vide. **Attention :** il supprime d'abord `DataDW` si elle existe.

## À retenir

Compter des commandes après une jointure demande `COUNT(DISTINCT ord_id)`. Sans `DISTINCT`, une commande de deux produits informatiques est comptée deux fois : 9 commandes au lieu de 7.

> Le rapport décrit les scripts d'origine. Les versions de ce dossier intègrent les corrections qu'il signale.
