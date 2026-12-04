<p align="center">
  <img src="docs/images/chaine_decisionnelle.svg" alt="La chaîne décisionnelle : GestionDB, staging, DataDW, cube Vente, rapports" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-2022%20Express-CC2927" alt="SQL Server 2022 Express">
  <img src="https://img.shields.io/badge/SSIS-ETL-5C2D91" alt="SSIS">
  <img src="https://img.shields.io/badge/SSAS-Cube%20OLAP-C2410C" alt="SSAS">
  <img src="https://img.shields.io/badge/Langages-T--SQL%20%7C%20MDX-336791" alt="T-SQL et MDX">
</p>

# Business Intelligence avec SQL Server

Une entreprise enregistre ses ventes dans une base de données. Comment savoir **ce qui se vend, où et quand** ?

Ce dépôt y répond en quatre travaux pratiques, du premier `CREATE TABLE` jusqu'au cube OLAP. Chaque TP ajoute un maillon à la même chaîne, avec les mêmes données.

## Les quatre TP

| TP | En une phrase | Outils | Rapport |
|---|---|---|---|
| [**TP1 : Modélisation et SQL**](TP1_Modelisation_SQL/) | Concevoir des modèles en étoile, puis créer la base de gestion et la structure de l'entrepôt | T-SQL | [PDF](TP1_Modelisation_SQL/Rapport_TP1.pdf) |
| [**TP2 : Premiers packages SSIS**](TP2_SSIS_Packages/) | Extraire, trier, répartir, compter et joindre les données avec cinq packages | SSIS, Excel | [PDF](TP2_SSIS_Packages/Rapport_TP2.pdf) |
| [**TP3 : Alimentation de l'entrepôt**](TP3_SSIS_DataWarehouse/) | Copier la base dans un espace de travail, puis remplir l'entrepôt | SSIS, T-SQL | [PDF](TP3_SSIS_DataWarehouse/Rapport_TP3.pdf) |
| [**TP4 : Cube OLAP**](TP4_SSAS_Cube_OLAP/) | Construire un cube et analyser les ventes par produit, région et date | SSAS, MDX | [PDF](TP4_SSAS_Cube_OLAP/Rapport_TP4.pdf) |

## Une vente suivie de bout en bout

Le 5 janvier 2025, Youssef Alami vend un ordinateur portable à 7 200 dans la région Casablanca-Settat. Voici ce que devient cette vente :

| Étape | Où | Ce qu'on y trouve |
|---|---|---|
| 1. Enregistrer | `GestionDB` | Commande `1`, vendeur `E01`, région `R01`, produit `P01` |
| 2. Copier | `GestionDBStaging` | Les mêmes lignes, pour travailler sans toucher à la base d'origine |
| 3. Organiser | `DataDW` | Date `20250105`, produit `1`, région et vendeur `101`, montant `7200` |
| 4. Analyser | Cube `Vente` | Janvier → Casablanca-Settat → Youssef Alami → Informatique → **7 200** |

## Ce que disent les données

| Catégorie | Janvier | Février | Mars | Total | Part |
|---|---:|---:|---:|---:|---:|
| Informatique | 12 090 | 7 560 | 17 550 | **37 200** | 67,8 % |
| Mobilier | 2 400 | 8 600 | 5 100 | **16 100** | 29,3 % |
| Fournitures | 415 | 845 | 304 | **1 564** | 2,9 % |
| **Total** | **14 905** | **17 005** | **22 954** | **54 864** | **100 %** |

- L'informatique réalise plus des deux tiers des ventes.
- Le total augmente chaque mois.
- Le mobilier ne dépasse l'informatique qu'en février.

**Contrôle :** la base de gestion, l'entrepôt et le cube donnent le même total, **54 864**. Aucune vente n'a été perdue ni comptée deux fois en chemin.

## Aperçu

| L'entrepôt se remplit (TP3) | Le cube relie les ventes à leurs axes d'analyse (TP4) |
|---|---|
| ![Exécution réussie du package qui remplit l'entrepôt](TP3_SSIS_DataWarehouse/captures/03_chargement_entrepot.png) | ![Schéma en étoile dans le concepteur de cube](TP4_SSAS_Cube_OLAP/captures/DSV_4tables_3relations.png) |

## Compétences mises en pratique

- **Modélisation décisionnelle** : faits, mesures, dimensions, hiérarchies, étoile et flocon.
- **ETL avec SSIS** : tri, fractionnement conditionnel, agrégation, jointure, colonnes dérivées, conteneurs de séquences.
- **Entrepôt de données** : base de staging, construction des clés, chargement relançable sans doublon.
- **OLAP avec SSAS** : dimensions, cube, déploiement, traitement, requêtes MDX.
- **Contrôle qualité** : résultats recalculés en SQL et comparés à chaque étape.

## Lancer le projet

**Prérequis :** SQL Server 2022 Express (instance `SQLEXPRESS`), Visual Studio avec les extensions *Integration Services* et *Analysis Services*, et un serveur Analysis Services pour le TP4.

1. Clonez le dépôt dans `C:\SSIS_Pipelines`, le chemin utilisé par les packages du TP2 :

   ```powershell
   git clone https://github.com/amine-LabsCraft/Microsoft_SSIS_Peplines.git C:\SSIS_Pipelines
   ```

2. **TP1** : exécutez `Creation.sql`, puis `CreationDW.sql`. Le second supprime et recrée `DataDW`.
3. **TP2** (facultatif pour la suite) : ouvrez la solution et lancez les cinq packages.
4. **TP3** : exécutez `00_creation_staging.sql`, puis les deux packages dans l'ordre.
5. **TP4** : ouvrez le projet, déployez le cube, puis parcourez-le.

Le README de chaque dossier détaille les étapes.

## Organisation du dépôt

```text
├── TP1_Modelisation_SQL/      scripts SQL
├── TP2_SSIS_Packages/         5 packages SSIS, fichiers produits, schémas
├── TP3_SSIS_DataWarehouse/    2 packages SSIS, scripts, captures
└── TP4_SSAS_Cube_OLAP/        projet SSAS, requêtes MDX, résultats, captures
```

Chaque dossier contient aussi son `README.md` et son rapport PDF.

---

<p align="center">
  Réalisé par <a href="https://github.com/amine-LabsCraft"><b>Amine AIT ALI</b></a> · ENSA Khouribga, filière IID · 2026-2027
</p>
