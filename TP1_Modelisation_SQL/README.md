[Accueil](../README.md) · [TP2 →](../TP2_SSIS_Packages/README.md)

<p align="center">
  <img src="docs/images/00_banner.svg" alt="Modélisation et SQL : du besoin métier au schéma en étoile, puis aux tables" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-2022%20Express-CC2927" alt="SQL Server 2022">
  <img src="https://img.shields.io/badge/T--SQL-3%20scripts-336791" alt="T-SQL : 3 scripts">
  <img src="https://img.shields.io/badge/Mod%C3%A9lisation-4%20exercices-7C3AED" alt="4 exercices de modélisation">
</p>

# TP1 : Modélisation et SQL

**L'idée :** avant d'analyser des ventes, il faut décider *quoi mesurer* et *selon quels axes*. Ce TP apprend à dessiner ce modèle, puis crée les deux bases utilisées dans les TP suivants.

📄 [Rapport complet (PDF)](Rapport_TP1.pdf)

---

## Sommaire

1. [Vue d'ensemble](#1-vue-densemble)
2. [Outils utilisés](#2-outils-utilisés)
3. [Structure du dossier](#3-structure-du-dossier)
4. [Le vocabulaire en une minute](#4-le-vocabulaire-en-une-minute)
5. [Démarrage rapide](#5-démarrage-rapide)
6. [Exercice 1 : ventes de vaisselle jetable](#6-exercice-1--ventes-de-vaisselle-jetable)
7. [Exercice 2 : restauration rapide](#7-exercice-2--restauration-rapide)
8. [Exercice 3 : entrepôt Chausséria](#8-exercice-3--entrepôt-chausséria)
9. [Exercice 4 : agence de voyage](#9-exercice-4--agence-de-voyage)
10. [La base de gestion GestionDB](#10-la-base-de-gestion-gestiondb)
11. [L'entrepôt DataDW](#11-lentrepôt-datadw)
12. [Le piège du COUNT](#12-le-piège-du-count)
13. [Vérifier les résultats](#13-vérifier-les-résultats)
14. [Ce que ce TP m'a appris](#14-ce-que-ce-tp-ma-appris)
15. [Pistes d'amélioration](#15-pistes-damélioration)

---

## 1. Vue d'ensemble

<p align="center">
  <img src="docs/images/01_overview.svg" alt="Quatre questions de modélisation, puis deux bases : GestionDB et DataDW" width="100%">
</p>

| Partie | Ce qu'on fait | Résultat |
|---|---|---|
| **Modéliser** | Traduire quatre besoins métier en schémas | Cinq modèles en étoile, un modèle en flocon |
| **Créer** | Écrire la base de gestion et ses données | `GestionDB`, 5 tables et 60 lignes |
| **Interroger** | Compter les commandes, calculer les montants | Un total de **54 864** |
| **Préparer** | Créer la structure de l'entrepôt | `DataDW`, 4 tables vides, remplies au [TP3](../TP3_SSIS_DataWarehouse/README.md) |

> Les schémas des quatre exercices sont les solutions proposées dans le rapport.

---

## 2. Outils utilisés

| Outil | Rôle dans ce TP |
|-------|-----------------|
| <img src="../TP2_SSIS_Packages/docs/images/logos/sql-server.svg" width="18"> **SQL Server 2022 Express** | Héberge `GestionDB` et `DataDW` (instance `.\SQLEXPRESS`) |
| <img src="../TP2_SSIS_Packages/docs/images/logos/t-sql.svg" width="18"> **T-SQL** | Création des tables, insertion des données, requêtes |
| **Visual Studio Code** + extension *mssql* | Écriture et exécution des scripts |

---

## 3. Structure du dossier

```text
TP1_Modelisation_SQL/
├── Rapport_TP1.pdf          # rapport complet
├── sql/
│   ├── Creation.sql         # crée GestionDB et ses données
│   ├── Queries.sql          # compte les commandes, calcule les montants
│   └── CreationDW.sql       # crée l'entrepôt DataDW, vide
└── docs/images/             # schémas de ce README
```

---

## 4. Le vocabulaire en une minute

| Mot | En clair | Exemple |
|---|---|---|
| **Fait** | Ce qui se produit et qu'on veut mesurer | Une vente |
| **Mesure** | Un chiffre attaché au fait | La quantité, le montant |
| **Dimension** | Un axe pour découper les chiffres | Le produit, la région, la date |
| **Hiérarchie** | Du général au détail, dans une dimension | Année → mois → jour |
| **Grain** | Le niveau le plus fin disponible | Un jour, un produit, une région |
| **Étoile** | Les faits au centre, une table par dimension | `DataDW` |
| **Flocon** | Une étoile dont les dimensions sont découpées | Exercice 2 |

---

## 5. Démarrage rapide

Sur l'instance `.\SQLEXPRESS`, avec SSMS ou VS Code, dans cet ordre :

1. **Créer la base de gestion** avec [`sql/Creation.sql`](sql/Creation.sql). Si `GestionDB` existe déjà, passez cette étape.
2. **Interroger les données** avec [`sql/Queries.sql`](sql/Queries.sql).
3. **Créer l'entrepôt** avec [`sql/CreationDW.sql`](sql/CreationDW.sql).

> **Attention :** `CreationDW.sql` supprime `DataDW` avant de la recréer. Ne le relancez pas après le TP3, sinon il faudra recharger l'entrepôt.

---

## 6. Exercice 1 : ventes de vaisselle jetable

**Le besoin :** observer les ventes dans des lieux de distribution répartis dans plusieurs villes.

<p align="center">
  <img src="docs/images/02_exercice1_etoile.svg" alt="Schéma en étoile : FAIT_VENTES entouré de DIM_LIEU, DIM_PERIODE et DIM_TYPE_ARTICLE" width="100%">
</p>

La table de faits ne contient que deux sortes de colonnes : des **clés** vers les dimensions et des **mesures**. Tout ce qui décrit un lieu ou une période reste dans sa dimension.

---

## 7. Exercice 2 : restauration rapide

**Le besoin :** mesurer la quantité vendue et le bénéfice par jour, par restaurant et par aliment, puis regrouper par mois, année, ville ou pays.

<p align="center">
  <img src="docs/images/03_exercice2_etoile_flocon.svg" alt="Le même modèle en étoile et en flocon" width="100%">
</p>

| Critère | Étoile | Flocon |
|---|---|---|
| Tables | Une par axe | Une par niveau de hiérarchie |
| Répétitions | Le pays est répété pour chaque restaurant | Le pays est stocké une seule fois |
| Requêtes | Peu de jointures | Une jointure de plus par niveau |

---

## 8. Exercice 3 : entrepôt Chausséria

**Le besoin :** compter les paires vendues par mois, magasin et modèle, puis ajouter le genre, la pointure et la couleur.

<p align="center">
  <img src="docs/images/04_exercice3_chausseria.svg" alt="Trois axes de départ, trois axes ajoutés, et le tableau des ventes par magasin et par modèle" width="100%">
</p>

Ajouter un critère revient à ajouter une dimension et une clé dans la table de faits. Les anciennes analyses restent possibles.

---

## 9. Exercice 4 : agence de voyage

**Le besoin :** analyser le nombre et le montant des ventes selon huit critères.

<p align="center">
  <img src="docs/images/05_exercice4_voyage.svg" alt="Schéma en étoile à huit critères, dont deux dates" width="100%">
</p>

La date d'achat et la date de départ ont les mêmes attributs. Une seule table `DIM_DATE` suffit, reliée **deux fois** à la table de faits.

---

## 10. La base de gestion GestionDB

<p align="center">
  <img src="docs/images/06_gestiondb_schema.svg" alt="Schéma de GestionDB : Vendeur, Region, Commande, Produit et LigneCommande" width="100%">
</p>

Cette base enregistre les ventes au quotidien. Ses contraintes protègent les données :

| Contrainte | Ce qu'elle empêche |
|---|---|
| Clé primaire (`ord_id`, `prod_id`) | Le même produit deux fois dans une commande |
| Clés étrangères | Une ligne sans commande ou sans produit |
| `CHECK (quantity > 0)` | Une quantité nulle ou négative |
| `CHECK (unit_price >= 0)` | Un prix négatif |

Le montant n'est pas stocké. Il se calcule :

```sql
SELECT P.category, SUM(LC.quantity * LC.unit_price) AS Montant
FROM Produit AS P
JOIN LigneCommande AS LC ON P.prod_id = LC.prod_id
GROUP BY P.category;
```

---

## 11. L'entrepôt DataDW

<p align="center">
  <img src="docs/images/07_datadw_etoile.svg" alt="Schéma en étoile de DataDW : FactVentes, DimProduit, DimRegion et DimTime" width="100%">
</p>

| | `GestionDB` | `DataDW` |
|---|---|---|
| **Sert à** | Enregistrer | Analyser |
| **Forme** | Tables reliées en chaîne | Étoile |
| **Question type** | Que contient la commande 7 ? | Combien a-t-on vendu par région ? |
| **Jointures** | Jusqu'à quatre | Une par axe |

---

## 12. Le piège du COUNT

<p align="center">
  <img src="docs/images/08_count_distinct.svg" alt="COUNT(ord_id) donne 9, COUNT(DISTINCT ord_id) donne 7" width="100%">
</p>

Le premier résultat semblait correct : la requête s'exécutait sans erreur. C'est le **total** qui a révélé le problème : 9 + 6 + 5 = 20 commandes, alors que la base n'en contient que 10.

Avec `DISTINCT`, la somme donne 17 et non 10. C'est normal : une commande qui touche deux catégories est comptée une fois dans chacune.

> Le rapport décrit les scripts d'origine. Les versions de ce dossier intègrent les corrections qu'il signale.

---

## 13. Vérifier les résultats

| Contrôle | Attendu | |
|----------|---------|---|
| Lignes de `Vendeur`, `Region`, `Produit`, `Commande` | 10 chacune | ✅ |
| Lignes de `LigneCommande` | 20 | ✅ |
| Commandes par catégorie | Informatique 7, Fournitures 5, Mobilier 5 | ✅ |
| Montant par catégorie | 37 200, 16 100 et 1 564 | ✅ |
| Total par catégorie, par employé et par date | 54 864 dans les trois cas | ✅ |

---

## 14. Ce que ce TP m'a appris

- **Partir du besoin** : le fait, les mesures et les axes se trouvent dans la question posée, avant tout code.
- **Choisir entre étoile et flocon** : moins de jointures d'un côté, moins de répétitions de l'autre.
- **Séparer gestion et analyse** : deux usages, donc deux bases de formes différentes.
- **Vérifier le total** : une requête sans erreur peut donner un résultat faux.

---

## 15. Pistes d'amélioration

- **Colonnes `NVARCHAR`** à la place de `NCHAR`, pour éviter les espaces de remplissage (voir le [piège du TP2](../TP2_SSIS_Packages/README.md#11-le-piège-nchar-et-la-fonction-trim)).
- **Dimension temps complète**, avec le trimestre et le jour de la semaine.
- **Scripts relançables** pour `GestionDB`, comme celui de `DataDW`.

---

<p align="center">
  Réalisé par <a href="https://github.com/amine-LabsCraft"><b>Amine AIT ALI</b></a> · ENSA Khouribga
</p>
