# tp-graphes

![Statut du workflow Graphes](https://github.com/clemchart/tp-graphes/actions/workflows/graphiz.yml/badge.svg?branch=main)

Exercices de représentation de graphes avec **Graphviz**. Ce dépôt contient plusieurs fichiers DOT ainsi qu'une configuration Nginx servant d'exemple de répartition de charge.

## Contenu

- `g1.dot` : graphe non orienté
- `g2.dot` : graphe orienté
- `g3.dot` : graphe avec formes, couleurs et libellés personnalisés
- `g4.dot` : graphe pondéré utilisant l'image `image.png`
- `run1.sh` : génération locale d'un SVG et d'un PNG pour un fichier donné
- `run2.sh` : génération locale de tous les fichiers DOT présents dans le dossier
- `Getall` : téléchargement de tous les artefacts GitHub Actions disponibles
- `get-artifacts1.sh` : version simplifiée du téléchargement d'un artefact
- `TP-LB/default.conf` : configuration Nginx avec deux serveurs et pondération 3/1

## Prérequis

Pour générer les graphes localement, installez Graphviz :

```bash
sudo apt update
sudo apt install graphviz
```

## Génération locale

Pour convertir un seul fichier DOT :

```bash
./run1.sh g1
```

Le paramètre correspond au nom du fichier sans l'extension. Cette commande génère `g1.png` et `g1.svg`.

Pour convertir tous les fichiers `.dot` du dépôt :

```bash
chmod +x run2.sh
./run2.sh
```

Le script utilise `neato` pour produire les versions PNG et SVG de chaque graphe.

## Exécution avec GitHub Actions

Le workflow `.github/workflows/graphiz.yml` s'exécute à chaque `push` sur le dépôt :

1. installe Graphviz ;
2. vérifie le dépôt ;
3. exécute `run2.sh` ;
4. publie les SVG et `image.png` dans un artefact nommé `arbitraire`.

L'artefact est téléchargeable depuis l'onglet **Actions** du dépôt, dans la page d'une exécution terminée.

## Télécharger les artefacts

Le script `Getall` utilise l'API GitHub pour télécharger tous les artefacts du dépôt. Placez un token personnel GitHub sans espaces ni retour à la ligne dans `token.gh` à la racine du projet :

```bash
chmod +x Getall
./Getall
```

Le token doit avoir accès en lecture aux Actions du dépôt. Les fichiers sont téléchargés dans des dossiers nommés `artifact-<id>`. Le fichier `token.gh` est ignoré par Git.