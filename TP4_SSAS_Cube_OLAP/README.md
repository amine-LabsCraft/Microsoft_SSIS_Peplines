[← TP3](../TP3_SSIS_DataWarehouse/README.md) · [Accueil](../README.md)

<p align="center">
  <img src="docs/images/00_banner.svg" alt="Cube OLAP avec SSAS : analyser les ventes par produit, région et date, sans jointure" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SSAS-Multidimensionnel-C2410C" alt="SSAS multidimensionnel">
  <img src="https://img.shields.io/badge/SQL%20Server-2022%20Express-CC2927" alt="SQL Server 2022">
  <img src="https://img.shields.io/badge/Visual%20Studio-2026-5C2D91" alt="Visual Studio 2026">
  <img src="https://img.shields.io/badge/MDX-3%20rapports-336791" alt="MDX : 3 rapports">
</p>

# TP4 : Cube OLAP avec SSAS

**L'idée :** un cube permet de croiser les ventes par produit, région et date en glissant des champs, sans écrire de jointure. C'est le dernier maillon de la chaîne : l'analyse.

📄 [Rapport complet (PDF)](Rapport_TP4.pdf) · 🖼️ [Captures](captures/)

---

## Sommaire

1. [Vue d'ensemble](#1-vue-densemble)
2. [Outils utilisés](#2-outils-utilisés)
3. [Structure du dossier](#3-structure-du-dossier)
4. [Le vocabulaire en une minute](#4-le-vocabulaire-en-une-minute)
5. [Démarrage rapide](#5-démarrage-rapide)
6. [La source et ses tables](#6-la-source-et-ses-tables)
7. [Les dimensions et leurs hiérarchies](#7-les-dimensions-et-leurs-hiérarchies)
8. [Le cube Vente](#8-le-cube-vente)
9. [Déployer, puis traiter](#9-déployer-puis-traiter)
10. [Les trois rapports](#10-les-trois-rapports)
11. [Le piège du compte de service](#11-le-piège-du-compte-de-service)
12. [Autres erreurs rencontrées](#12-autres-erreurs-rencontrées)
13. [Vérifier les résultats](#13-vérifier-les-résultats)
14. [Ce que ce TP m'a appris](#14-ce-que-ce-tp-ma-appris)
15. [Pistes d'amélioration](#15-pistes-damélioration)

---

## 1. Vue d'ensemble

<p align="center">
  <img src="docs/images/01_overview.svg" alt="DataDW, projet Visual Studio, serveur Analysis Services, navigateur et SSMS" width="100%">
</p>

| Élément | Où | Contenu |
|---|---|---|
| Entrepôt `DataDW` | `.\SQLEXPRESS` | Les ventes, remplies au [TP3](../TP3_SSIS_DataWarehouse/README.md) |
| Projet `VentesMultidimentionalProject` | Visual Studio | La description du cube |
| Cube `Vente` | `localhost` (Analysis Services) | Les ventes prêtes à être explorées |

---

## 2. Outils utilisés

| Outil | Rôle dans ce TP |
|-------|-----------------|
| <img src="../TP2_SSIS_Packages/docs/images/logos/sql-server.svg" width="18"> **SQL Server Analysis Services** | Héberge et calcule le cube (mode multidimensionnel) |
| <img src="../TP2_SSIS_Packages/docs/images/logos/sql-server.svg" width="18"> **SQL Server 2022 Express** | Héberge l'entrepôt `DataDW` |
| <img src="../TP2_SSIS_Packages/docs/images/logos/visual-studio.svg" width="18"> **Visual Studio 2026 + extension SSAS** | Conception, déploiement et navigation dans le cube |
| **SSMS 22** | Contrôle du déploiement, requêtes MDX |

---

## 3. Structure du dossier

```text
TP4_SSAS_Cube_OLAP/
├── Rapport_TP4.pdf
├── VentesMultidimentionalProject/     # projet Visual Studio
│   ├── Data DW.ds                     # la connexion à DataDW
│   ├── Data DW.dsv                    # les tables et leurs relations
│   ├── Dim Produit.dim                # une dimension par axe
│   ├── Dim Region.dim
│   ├── Dim Time.dim
│   └── Vente.cube                     # les mesures et les axes réunis
├── sql/
│   ├── 01_verifier_DataDW.sql         # contrôle l'entrepôt avant de commencer
│   ├── 02_resultats_attendus.sql      # les trois rapports, calculés en SQL
│   └── 03_droits_compte_service.sql   # droit de lecture pour le serveur
├── resultats/                         # les trois rapports (CSV) et leurs requêtes MDX
├── captures/                          # étapes réelles du TP
└── docs/images/                       # schémas de ce README
```

---

## 4. Le vocabulaire en une minute

| Mot | En clair |
|---|---|
| **Cube** | Des chiffres qu'on peut croiser selon plusieurs axes |
| **Mesure** | Le chiffre lui-même : quantité, montant |
| **Dimension** | Un axe : produit, région, temps |
| **Hiérarchie** | Le chemin du général au détail : année → mois → jour |
| **Déployer** | Envoyer la structure du cube au serveur |
| **Traiter** | Charger les données dans le cube |
| **MDX** | Le langage pour interroger un cube |

---

## 5. Démarrage rapide

Il faut un serveur Analysis Services en mode multidimensionnel sur `localhost`, et l'entrepôt `DataDW` rempli au [TP3](../TP3_SSIS_DataWarehouse/README.md#5-démarrage-rapide).

1. **Vérifier l'entrepôt** avec [`sql/01_verifier_DataDW.sql`](sql/01_verifier_DataDW.sql) : 10, 10, 10 et 20 lignes.
2. **Donner au serveur le droit de lire** `DataDW` avec [`sql/03_droits_compte_service.sql`](sql/03_droits_compte_service.sql).
3. **Ouvrir** `VentesMultidimentionalProject.slnx` dans Visual Studio.
4. **Clic droit sur le projet** : *Déployer*, puis *Traiter*.
5. **Explorer** : ouvrez `Vente.cube`, onglet *Navigateur*.

---

## 6. La source et ses tables

La **source de données** dit où se trouve l'entrepôt. La **vue de source de données** dit quelles tables utiliser et comment elles sont reliées.

![Les quatre tables et leurs trois relations dans le concepteur de cube](captures/DSV_4tables_3relations.png)

La table de faits est en jaune. Les trois flèches viennent des clés étrangères créées au [TP1](../TP1_Modelisation_SQL/README.md#11-lentrepôt-datadw) : on retrouve le schéma en étoile.

---

## 7. Les dimensions et leurs hiérarchies

<p align="center">
  <img src="docs/images/02_dimensions.svg" alt="Dim Produit, Dim Region et Dim Time avec leurs hiérarchies" width="100%">
</p>

| Dimension | Hiérarchie | Niveaux |
|-----------|------------|---------|
| `Dim Produit` | *Categorie-Produit* | Category → Libelle |
| `Dim Region` | *Region-Employe* | Region → Employee |
| `Dim Time` | *Annee-Mois-Jour* | Year → Mois → Jour |

<details>
<summary><b>Voir les hiérarchies dans Visual Studio</b></summary>

![Hiérarchie de Dim Produit](captures/hierarchie_Dim_Produit.png)
![Hiérarchie de Dim Region](captures/hierarchie_Dim_Region.png)
![Hiérarchie de Dim Time](captures/hierarchie_Dim_Time.png)

</details>

---

## 8. Le cube Vente

<p align="center">
  <img src="docs/images/03_cube.svg" alt="Le cube Vente : catégories, mois et régions, avec ses trois mesures" width="100%">
</p>

---

## 9. Déployer, puis traiter

<p align="center">
  <img src="docs/images/04_deployer_traiter.svg" alt="Déployer envoie la structure, traiter charge les données" width="100%">
</p>

<details>
<summary><b>Voir le traitement réussi dans Visual Studio</b></summary>

![Traitement complet de la base](captures/etape23_traitement_reussi.png)

Les erreurs visibles à l'arrière-plan sont celles de l'essai précédent (voir la [section 11](#11-le-piège-du-compte-de-service)).

</details>

---

## 10. Les trois rapports

<p align="center">
  <img src="docs/images/06_rapports.svg" alt="Montants par catégorie, et par région et mois" width="100%">
</p>

| Rapport | Question | Réponse | Données |
|---------|----------|---------|---------|
| **a** | Quelle catégorie rapporte le plus ? | L'informatique, avec 37 200 | [CSV](resultats/a_montant_par_categorie.csv) |
| **b** | Quelle région, quel mois ? | Guelmim en mars, avec 16 800 | [CSV](resultats/b_montant_par_mois_region.csv) |
| **c** | Quel est le détail de chaque vente ? | 20 lignes, de l'année jusqu'au produit | [CSV](resultats/c_montant_detail_complet.csv) |

Le rapport **b** en MDX :

```sql
SELECT {[Measures].[Amount]} ON COLUMNS,
       NON EMPTY [Dim Time].[Mois].[Mois].MEMBERS
               * [Dim Region].[Region].[Region].MEMBERS ON ROWS
FROM [Vente];
```

| Morceau | Ce qu'il fait |
|---|---|
| `ON COLUMNS` | Place le montant en colonne |
| `*` | Croise chaque mois avec chaque région |
| `NON EMPTY` | Masque les croisements sans vente |

Les trois requêtes sont dans [`resultats/requetes_MDX.txt`](resultats/requetes_MDX.txt).

<details>
<summary><b>Voir le rapport c dans le navigateur du cube</b></summary>

![Le rapport détaillé dans le navigateur du cube](captures/c_montant_detail_complet.png)

</details>

---

## 11. Le piège du compte de service

<p align="center">
  <img src="docs/images/05_compte_de_service.svg" alt="Échec avec un utilisateur Windows, réussite avec le compte de service" width="100%">
</p>

C'est l'erreur la plus instructive du TP : 22 messages rouges, mais une seule cause à corriger.

<details>
<summary><b>Voir l'échec et sa correction</b></summary>

![Échec du déploiement avec 22 erreurs](captures/etape18_echec_deploiement.png)
![Option Utiliser le compte de service](captures/etape19_impersonation.png)

</details>

---

## 12. Autres erreurs rencontrées

| Message | Cause | Solution |
|---------|-------|----------|
| SSMS : « Le serveur est introuvable » | Mauvais nom de serveur pour le moteur de base de données | `.\SQLEXPRESS` pour les tables, `localhost` pour le cube |
| SSMS : certificat fourni par une autorité non approuvée | Windows ne reconnaît pas le certificat de SQL Server Express | Cocher « Certificat de serveur de confiance » |
| Connexion à `localhost` impossible | Service Analysis Services arrêté après un redémarrage | Démarrer le service `MSSQLServerOLAPService` |

---

## 13. Vérifier les résultats

Le script [`sql/02_resultats_attendus.sql`](sql/02_resultats_attendus.sql) calcule les mêmes rapports en SQL, directement sur l'entrepôt :

| Contrôle | Lignes | Montant total | |
|----------|-------:|--------------:|---|
| `DataDW` en SQL | 20 | 54 864 | ✅ |
| Rapport a | 3 | 54 864 | ✅ |
| Rapport b | 10 | 54 864 | ✅ |
| Rapport c | 20 | 54 864 | ✅ |

---

## 14. Ce que ce TP m'a appris

- **Distinguer déployer et traiter** : la structure d'un côté, les données de l'autre.
- **Savoir qui lit les données** : c'est le serveur, avec son propre compte et ses propres droits.
- **Lire une longue liste d'erreurs** : chercher la cause commune avant de corriger ligne par ligne.
- **Passer de SQL à MDX** : on croise des axes au lieu d'écrire des jointures.

---

## 15. Pistes d'amélioration

- **Noms lisibles pour les mois** : « Janvier » plutôt que `1`.
- **Relations entre attributs** (jour → mois → année), pour accélérer les calculs du cube.
- **Mesure calculée**, par exemple la part de chaque catégorie dans le total.
- **Connexion à Excel ou Power BI**, pour partager les rapports.

---

<p align="center">
  Réalisé par <a href="https://github.com/amine-LabsCraft"><b>Amine AIT ALI</b></a> · ENSA Khouribga
</p>
