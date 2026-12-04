<p align="center">
  <img src="docs/images/hero.svg" alt="De la donnée à la décision : Business Intelligence avec SQL Server, en quatre travaux pratiques" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL%20Server-2022%20Express-CC2927" alt="SQL Server 2022 Express">
  <img src="https://img.shields.io/badge/SSIS-7%20packages-5C2D91" alt="SSIS : 7 packages">
  <img src="https://img.shields.io/badge/SSAS-Cube%20OLAP-C2410C" alt="SSAS : cube OLAP">
  <img src="https://img.shields.io/badge/Langages-T--SQL%20%7C%20MDX-336791" alt="T-SQL et MDX">
</p>

<p align="center">
  <a href="#les-quatre-tp">Les TP</a> ·
  <a href="#la-chaîne-complète">La chaîne</a> ·
  <a href="#une-vente-suivie-de-bout-en-bout">Une vente</a> ·
  <a href="#les-résultats">Résultats</a> ·
  <a href="#les-outils">Outils</a> ·
  <a href="#lancer-le-projet">Lancer le projet</a>
</p>

# Business Intelligence avec SQL Server

Une entreprise enregistre ses ventes dans une base de données. Comment savoir **ce qui se vend, où et quand** ?

Ce dépôt y répond en quatre travaux pratiques, du premier `CREATE TABLE` jusqu'au cube OLAP. Chaque TP ajoute un maillon à la même chaîne, avec les mêmes données.

## Les quatre TP

<table>
  <tr>
    <td width="50%"><a href="TP1_Modelisation_SQL/README.md"><img src="docs/images/carte_tp1.svg" alt="TP1 : Modélisation et SQL" width="100%"></a></td>
    <td width="50%"><a href="TP2_SSIS_Packages/README.md"><img src="docs/images/carte_tp2.svg" alt="TP2 : Premiers packages SSIS" width="100%"></a></td>
  </tr>
  <tr>
    <td width="50%"><a href="TP3_SSIS_DataWarehouse/README.md"><img src="docs/images/carte_tp3.svg" alt="TP3 : Remplir l'entrepôt" width="100%"></a></td>
    <td width="50%"><a href="TP4_SSAS_Cube_OLAP/README.md"><img src="docs/images/carte_tp4.svg" alt="TP4 : Cube OLAP" width="100%"></a></td>
  </tr>
</table>

📄 Rapports PDF : [TP1](TP1_Modelisation_SQL/Rapport_TP1.pdf) · [TP2](TP2_SSIS_Packages/Rapport_TP2.pdf) · [TP3](TP3_SSIS_DataWarehouse/Rapport_TP3.pdf) · [TP4](TP4_SSAS_Cube_OLAP/Rapport_TP4.pdf)

## La chaîne complète

<p align="center">
  <img src="docs/images/chaine.svg" alt="GestionDB, staging, DataDW, cube Vente et rapports, avec le TP qui réalise chaque passage" width="100%">
</p>

## Une vente suivie de bout en bout

<p align="center">
  <img src="docs/images/vente.svg" alt="La vente d'un ordinateur portable à 7 200, depuis GestionDB jusqu'au cube" width="100%">
</p>

La même vente change de forme à chaque étape, mais jamais de montant.

## Les résultats

<p align="center">
  <img src="docs/images/resultats.svg" alt="Ventes 2025 par mois et par catégorie : l'informatique domine, sauf en février" width="100%">
</p>

<details>
<summary><b>Voir les chiffres dans un tableau</b></summary>

| Catégorie | Janvier | Février | Mars | Total | Part |
|---|---:|---:|---:|---:|---:|
| Informatique | 12 090 | 7 560 | 17 550 | **37 200** | 67,8 % |
| Mobilier | 2 400 | 8 600 | 5 100 | **16 100** | 29,3 % |
| Fournitures | 415 | 845 | 304 | **1 564** | 2,9 % |
| **Total** | **14 905** | **17 005** | **22 954** | **54 864** | **100 %** |

</details>

## Les outils

| | Outil | Ce qu'il fait ici | TP |
|:---:|---|---|---|
| <img src="TP2_SSIS_Packages/docs/images/logos/sql-server.svg" width="30" alt=""> | **SQL Server 2022 Express** | Héberge la base de gestion et l'entrepôt | 1 à 4 |
| <img src="TP2_SSIS_Packages/docs/images/logos/t-sql.svg" width="30" alt=""> | **T-SQL** | Crée les tables, interroge et contrôle les données | 1 à 4 |
| <img src="TP2_SSIS_Packages/docs/images/logos/visual-studio.svg" width="30" alt=""> | **Visual Studio + SSIS** | Transporte et transforme les données | 2 et 3 |
| <img src="TP2_SSIS_Packages/docs/images/logos/visual-studio.svg" width="30" alt=""> | **Visual Studio + SSAS** | Construit et déploie le cube | 4 |
| <img src="TP2_SSIS_Packages/docs/images/logos/excel.svg" width="30" alt=""> | **Excel** | Reçoit le résultat d'un package | 2 |

## Compétences mises en pratique

- **Modélisation décisionnelle** : faits, mesures, dimensions, hiérarchies, étoile et flocon.
- **ETL avec SSIS** : tri, fractionnement conditionnel, agrégation, jointure, colonnes dérivées.
- **Entrepôt de données** : base de staging, construction des clés, chargement relançable sans doublon.
- **OLAP avec SSAS** : dimensions, cube, déploiement, traitement, requêtes MDX.
- **Contrôle qualité** : résultats recalculés en SQL et comparés à chaque étape.

## Lancer le projet

**Prérequis :** SQL Server 2022 Express (instance `SQLEXPRESS`), Visual Studio avec les extensions *Integration Services* et *Analysis Services*, et un serveur Analysis Services pour le TP4.

1. Clonez le dépôt dans `C:\SSIS_Pipelines`, le chemin utilisé par les packages du TP2 :

   ```powershell
   git clone https://github.com/amine-LabsCraft/Microsoft_SSIS_Peplines.git C:\SSIS_Pipelines
   ```

2. **[TP1](TP1_Modelisation_SQL/README.md#5-démarrage-rapide)** : créez les deux bases avec les scripts SQL.
3. **[TP2](TP2_SSIS_Packages/README.md#5-démarrage-rapide)** : lancez les cinq packages. Cette étape est facultative pour la suite.
4. **[TP3](TP3_SSIS_DataWarehouse/README.md#5-démarrage-rapide)** : remplissez l'entrepôt.
5. **[TP4](TP4_SSAS_Cube_OLAP/README.md#5-démarrage-rapide)** : déployez le cube et explorez-le.

---

<p align="center">
  <img src="docs/images/logos/universite.jpeg" height="64" alt="Université Sultan Moulay Slimane">
  &nbsp;&nbsp;&nbsp;
  <img src="docs/images/logos/ensa.jpeg" height="64" alt="ENSA Khouribga">
</p>
<p align="center">
  Réalisé par <a href="https://github.com/amine-LabsCraft"><b>Amine AIT ALI</b></a> · ENSA Khouribga, filière IID · 2026-2027
</p>
