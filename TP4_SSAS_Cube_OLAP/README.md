[← TP3](../TP3_SSIS_DataWarehouse/README.md) · [Accueil](../README.md)

# TP4 : Cube OLAP avec SSAS

**L'idée :** un cube permet de croiser les ventes par produit, région et date en glissant des champs, sans écrire de jointure. C'est le dernier maillon de la chaîne : l'analyse.

📄 [Rapport complet (PDF)](Rapport_TP4.pdf)

## Le cube en un coup d'œil

![Le cube Vente : la table de faits reliée à ses trois dimensions](captures/DSV_4tables_3relations.png)

| Ce qu'on mesure | Les axes d'analyse | Du général au détail |
|---|---|---|
| Quantité | **Produit** | Catégorie → Produit |
| Montant | **Région** | Région → Employé |
| Nombre de ventes | **Temps** | Année → Mois → Jour |

## Trois questions, trois rapports

| Question | Réponse | Données |
|---|---|---|
| Quelle catégorie rapporte le plus ? | L'informatique, avec 37 200 sur 54 864 | [CSV](resultats/a_montant_par_categorie.csv) |
| Quelle région, quel mois ? | Guelmim en mars, avec 16 800 | [CSV](resultats/b_montant_par_mois_region.csv) |
| Quel est le détail de chaque vente ? | 20 lignes, de l'année jusqu'au produit | [CSV](resultats/c_montant_detail_complet.csv) |

La première question, écrite en MDX, le langage des cubes :

```sql
SELECT {[Measures].[Amount]} ON COLUMNS,
       NON EMPTY [Dim Produit].[Category].[Category].MEMBERS ON ROWS
FROM [Vente];
```

Les trois requêtes sont dans [`requetes_rapports.mdx`](resultats/requetes_rapports.mdx).

![Le rapport détaillé dans le navigateur du cube](captures/c_montant_detail_complet.png)

## Exécuter

Il faut un serveur Analysis Services en mode multidimensionnel sur `localhost`, et l'entrepôt `DataDW` rempli au [TP3](../TP3_SSIS_DataWarehouse/README.md).

1. Vérifiez l'entrepôt avec [`01_verifier_DataDW.sql`](sql/01_verifier_DataDW.sql).
2. Donnez au serveur le droit de lire `DataDW` avec [`03_droits_compte_service.sql`](sql/03_droits_compte_service.sql).
3. Ouvrez `VentesMultidimentionalProject.slnx` dans Visual Studio.
4. Clic droit sur le projet : **Déployer**, puis **Traiter**.
5. Ouvrez l'onglet **Navigateur** du cube et comparez avec [`02_resultats_attendus.sql`](sql/02_resultats_attendus.sql).

## L'erreur la plus instructive

Le premier déploiement a échoué avec 22 erreurs, toutes dues à la même cause : le serveur ne pouvait pas lire l'entrepôt, car les identifiants Windows étaient refusés.

**La solution :** choisir « Utiliser le compte de service » et lui donner un droit de lecture seule sur `DataDW`. Aucun mot de passe n'est ainsi enregistré dans le projet.

## À retenir

**Déployer** envoie la structure du cube au serveur. **Traiter** y charge les données. Un cube déployé mais non traité est vide.
