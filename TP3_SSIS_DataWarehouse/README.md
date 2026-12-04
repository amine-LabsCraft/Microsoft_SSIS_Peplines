[← TP2](../TP2_SSIS_Packages/README.md) · [Accueil](../README.md) · [TP4 →](../TP4_SSAS_Cube_OLAP/README.md)

<p align="center">
  <img src="docs/images/00_banner.svg" alt="Alimentation de l'entrepôt : de la base de gestion au schéma en étoile, avec deux packages SSIS" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-2022%20Express-CC2927" alt="SQL Server 2022">
  <img src="https://img.shields.io/badge/SSIS-2%20packages-5C2D91" alt="SSIS : 2 packages">
  <img src="https://img.shields.io/badge/Visual%20Studio-2026-5C2D91" alt="Visual Studio 2026">
  <img src="https://img.shields.io/badge/T--SQL-scripts-336791" alt="T-SQL">
</p>

# TP3 : Alimentation de l'entrepôt avec SSIS

**L'idée :** les ventes sont dans `GestionDB`, mais l'analyse se fait dans `DataDW`. Deux packages SSIS transportent les données de l'une à l'autre et les réorganisent en chemin.

📄 [Rapport complet (PDF)](Rapport_TP3.pdf) · 🖼️ [Captures des exécutions](captures/)

---

## Sommaire

1. [Vue d'ensemble](#1-vue-densemble)
2. [Outils utilisés](#2-outils-utilisés)
3. [Structure du dossier](#3-structure-du-dossier)
4. [Les trois bases](#4-les-trois-bases)
5. [Démarrage rapide](#5-démarrage-rapide)
6. [Package 1 : copier dans le staging](#6-package-1--copier-dans-le-staging)
7. [Package 2 : remplir l'entrepôt](#7-package-2--remplir-lentrepôt)
8. [DimProduit : une clé numérique](#8-dimproduit--une-clé-numérique)
9. [DimRegion : trois tables en une](#9-dimregion--trois-tables-en-une)
10. [DimTime : un calendrier](#10-dimtime--un-calendrier)
11. [FactVentes : relier le tout](#11-factventes--relier-le-tout)
12. [Le piège TRUNCATE](#12-le-piège-truncate)
13. [Vérifier les résultats](#13-vérifier-les-résultats)
14. [Ce que ce TP m'a appris](#14-ce-que-ce-tp-ma-appris)
15. [Pistes d'amélioration](#15-pistes-damélioration)

---

## 1. Vue d'ensemble

<p align="center">
  <img src="docs/images/01_overview.svg" alt="GestionDB, GestionDBStaging et DataDW, reliées par deux packages" width="100%">
</p>

| # | Package | Lit | Écrit | Rôle |
|---|---------|-----|-------|------|
| 1 | `import_data_to_staging_db.dtsx` | `GestionDB` | `GestionDBStaging` | Copier les cinq tables telles quelles |
| 2 | `import_data_into_dw.dtsx` | `GestionDBStaging` | `DataDW` | Transformer et remplir le schéma en étoile |

---

## 2. Outils utilisés

| Outil | Rôle dans ce TP |
|-------|-----------------|
| <img src="../TP2_SSIS_Packages/docs/images/logos/sql-server.svg" width="18"> **SQL Server 2022 Express** | Héberge les trois bases (instance `.\SQLEXPRESS`) |
| <img src="../TP2_SSIS_Packages/docs/images/logos/visual-studio.svg" width="18"> **Visual Studio 2026 + extension SSIS** | Conception et exécution des deux packages |
| **SSIS** | Tâches SQL, conteneurs de séquences, colonnes dérivées, tri, agrégation |
| <img src="../TP2_SSIS_Packages/docs/images/logos/t-sql.svg" width="18"> **T-SQL** | Création du staging, contrôle final |

---

## 3. Structure du dossier

```text
TP3_SSIS_DataWarehouse/
├── Rapport_TP3.pdf
├── ssis_db_to_dw_mapping_prj.slnx        # solution Visual Studio
├── ssis_db_to_dw_mapping_prj/            # projet SSIS
│   ├── import_data_to_staging_db.dtsx    # package 1
│   ├── import_data_into_dw.dtsx          # package 2
│   ├── GestionDB.conmgr                  # connexion à la source
│   ├── GestionDBStaging.conmgr           # connexion à la copie
│   └── DataDW.conmgr                     # connexion à l'entrepôt
├── sql/
│   ├── 00_creation_staging.sql           # crée la base intermédiaire
│   ├── 99_verification.sql               # contrôle le résultat
│   └── requetes_des_packages.sql         # requêtes et expressions utilisées
├── captures/                             # exécutions réelles
└── docs/images/                          # schémas de ce README
```

---

## 4. Les trois bases

| Base | Rôle | Tables | Clés étrangères |
|------|------|--------|-----------------|
| `GestionDB` | La source, utilisée au quotidien | 5 | Oui |
| `GestionDBStaging` | Une copie pour travailler tranquillement | Les mêmes 5 | Non |
| `DataDW` | L'entrepôt, organisé pour l'analyse | 3 dimensions et 1 table de faits | Oui |

Dans les packages, les trois connexions ont des noms presque identiques. Voici à quoi elles correspondent :

| Fichier | Nom affiché | Base |
|---------|-------------|------|
| `GestionDB.conmgr` | `PC_SQLEXPRESS` | `GestionDB` |
| `GestionDBStaging.conmgr` | `PC\SQLEXPRESS` | `GestionDBStaging` |
| `DataDW.conmgr` | `PC_SQLEXPRESS 1` | `DataDW` |

---

## 5. Démarrage rapide

1. **Créer `GestionDB` et `DataDW`** avec les scripts du [TP1](../TP1_Modelisation_SQL/README.md#5-démarrage-rapide).
2. **Créer la base intermédiaire** avec [`sql/00_creation_staging.sql`](sql/00_creation_staging.sql).
3. **Ouvrir la solution** `ssis_db_to_dw_mapping_prj.slnx` dans Visual Studio.
4. **Exécuter les packages dans l'ordre** : `import_data_to_staging_db.dtsx`, puis `import_data_into_dw.dtsx`.
5. **Contrôler** avec [`sql/99_verification.sql`](sql/99_verification.sql).

> **Le serveur porte un autre nom ?** Modifiez `Data Source` dans les trois fichiers `.conmgr`. Les connexions utilisent l'authentification Windows : aucun mot de passe n'est stocké.

---

## 6. Package 1 : copier dans le staging

<p align="center">
  <img src="docs/images/02_package1_staging.svg" alt="Package 1 : trois conteneurs exécutés l'un après l'autre" width="100%">
</p>

Chaque table suit le même schéma en deux temps :

| Étape | Composant | Action |
|------:|-----------|--------|
| 1 | Tâche d'exécution de requêtes SQL | `TRUNCATE TABLE …` vide la copie |
| 2 | Tâche de flux de données | Recopie la table depuis `GestionDB` |

<details>
<summary><b>Voir l'exécution réelle dans Visual Studio</b></summary>

![Exécution réussie du package 1](captures/02_chargement_staging.png)

</details>

---

## 7. Package 2 : remplir l'entrepôt

<p align="center">
  <img src="docs/images/03_package2_entrepot.svg" alt="Package 2 : vider, charger les dimensions, charger les ventes" width="100%">
</p>

Les trois dimensions sont indépendantes : elles peuvent se charger en parallèle. Les ventes attendent qu'elles soient toutes prêtes.

<details>
<summary><b>Voir l'exécution réelle dans Visual Studio</b></summary>

![Exécution réussie du package 2](captures/03_chargement_entrepot.png)

</details>

---

## 8. DimProduit : une clé numérique

<p align="center">
  <img src="docs/images/04_dimproduit.svg" alt="DimProduit : P01 devient 1" width="100%">
</p>

```text
dim_prod_key = (DT_NUMERIC,18,0) SUBSTRING(TRIM(prod_id), 2, 9)
```

`TRIM` retire les espaces, `SUBSTRING` saute la lettre, et `DT_NUMERIC` convertit le reste en nombre.

---

## 9. DimRegion : trois tables en une

<p align="center">
  <img src="docs/images/05_dimregion.svg" alt="DimRegion : R02 et E02 deviennent 202" width="100%">
</p>

```sql
SELECT DISTINCT c.reg_id, c.emp_id, v.emp_name, r.reg_name
FROM dbo.Commande c
JOIN dbo.Vendeur  v ON v.emp_id = c.emp_id
JOIN dbo.Region   r ON r.reg_id = c.reg_id;
```

`DISTINCT` évite de créer deux fois le même couple région et vendeur. La clé réunit ensuite les deux codes :

```text
dim_region_key = (DT_NUMERIC,18,0) (SUBSTRING(TRIM(reg_id),2,9) + SUBSTRING(TRIM(emp_id),2,9))
```

---

## 10. DimTime : un calendrier

<p align="center">
  <img src="docs/images/06_dimtime.svg" alt="DimTime : le 5 janvier 2025 devient 20250105" width="100%">
</p>

Le composant **Trier** a l'option *Supprimer les lignes avec des valeurs de tri en double* : chaque date ne passe qu'une fois.

> **À savoir :** dans la copie, `ord_date` est un texte. Il faut donc écrire `YEAR((DT_DBDATE)ord_date)` et non `YEAR(ord_date)`.

---

## 11. FactVentes : relier le tout

<p align="center">
  <img src="docs/images/07_factventes.svg" alt="FactVentes : les clés et le montant de la commande 2" width="100%">
</p>

| Étape | Composant | Configuration |
|------:|-----------|---------------|
| 1 | `Ventes Source` | Jointure de `Commande` et `LigneCommande` |
| 2 | `DER Cles et Montant` | Les trois clés, et `quantity * unit_price` |
| 3 | `Agrégation` | Regroupement par les trois clés, somme de la quantité et du montant |
| 4 | `Destination OLE DB` | Écriture dans `FactVentes` |

L'agrégation garantit une seule ligne par combinaison de date, produit et région. C'est ce qu'exige la clé primaire de `FactVentes`.

---

## 12. Le piège TRUNCATE

<p align="center">
  <img src="docs/images/08_truncate_delete.svg" alt="TRUNCATE est refusé sur une table référencée, DELETE fonctionne" width="100%">
</p>

---

## 13. Vérifier les résultats

Le script [`sql/99_verification.sql`](sql/99_verification.sql) compare l'entrepôt à la source :

| Contrôle | Attendu | Obtenu | |
|----------|---------|--------|---|
| Tables du staging | 10, 10, 10, 10 et 20 lignes | Identique | ✅ |
| `DimProduit`, `DimRegion`, `DimTime` | 10 lignes chacune | 10 lignes chacune | ✅ |
| `FactVentes` | 20 lignes | 20 lignes | ✅ |
| Quantité totale | 58 dans `GestionDB` | 58 dans `DataDW` | ✅ |
| Montant total | 54 864 dans `GestionDB` | 54 864 dans `DataDW` | ✅ |

---

## 14. Ce que ce TP m'a appris

- **Séparer copie et transformation** : la base de gestion n'est sollicitée que pour une simple lecture.
- **Respecter l'ordre des dépendances** : les dimensions d'abord, les ventes ensuite.
- **Construire des clés** avec la même règle partout, pour que les tables se correspondent.
- **Rendre un chargement relançable** : chaque package vide ses tables avant de les remplir.

---

## 15. Pistes d'amélioration

- **Renommer les connexions** avec le nom de leur base, pour ne plus les confondre.
- **Chargement incrémental** : ne traiter que les nouvelles commandes au lieu de tout recharger.
- **Package parent** qui lance les deux autres dans le bon ordre.
- **Clés séparées** pour la région et le vendeur : coller les deux codes suppose qu'ils gardent toujours deux chiffres.

---

<p align="center">
  Réalisé par <a href="https://github.com/amine-LabsCraft"><b>Amine AIT ALI</b></a> · ENSA Khouribga
</p>
