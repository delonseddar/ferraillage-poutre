# Bloc Dynamique Poteau

## Description

Le bloc dynamique `BlocDynamiquePoteau` est une classe Python qui génère automatiquement le ferraillage complet d'un poteau en béton armé avec des paramètres personnalisables.

## Fonctionnalités

### Classe BlocDynamiquePoteau

La classe offre les fonctionnalités suivantes :

1. **Initialisation dynamique** : Configure tous les paramètres du poteau
   - Dimensions (hauteur, largeur, profondeur)
   - Armatures longitudinales (nombre et diamètre)
   - Armatures transversales/spirales (diamètre et espacement)
   - Enrobage

2. **Calcul automatique** : Dispose les barres longitudinales en cercle
   - Calcule les positions optimales des barres sur le périmètre
   - Respecte l'enrobage de béton

3. **Génération de dessins** :
   - Vue en élévation avec armatures longitudinales et spires
   - Coupe transversale avec positionnement des barres
   - Export en PNG haute résolution (300 dpi)

4. **Rapport détaillé** : Génère un récapitulatif du ferraillage

## Utilisation

### Exemple basique

```python
from ferraillage_poutre import BlocDynamiquePoteau

# Créer un poteau avec paramètres par défaut
poteau = BlocDynamiquePoteau(
    hauteur=4.0,              # Hauteur du poteau (m)
    largeur=0.5,              # Largeur (m)
    profondeur=0.5,           # Profondeur (m)
    nb_barres=12,             # Nombre de barres
    diametre_principal=0.020, # 20 mm
    diametre_transversal=0.010, # 10 mm
    espacement_spirales=0.12, # 12 cm
    enrobage=0.04             # 4 cm
)

# Générer le dessin
poteau.generer_dessin('ferraillage_poteau.png')
```

### Paramètres de la classe

| Paramètre | Type | Valeur par défaut | Description |
|-----------|------|-------------------|-------------|
| `hauteur` | float | 3.0 | Hauteur du poteau (m) |
| `largeur` | float | 0.4 | Largeur du poteau (m) |
| `profondeur` | float | 0.4 | Profondeur du poteau (m) |
| `nb_barres` | int | 8 | Nombre de barres longitudinales (min: 4) |
| `diametre_principal` | float | 0.020 | Diamètre des barres principales (m) |
| `diametre_transversal` | float | 0.010 | Diamètre des spires (m) |
| `espacement_spirales` | float | 0.15 | Espacement entre les spires (m) |
| `enrobage` | float | 0.04 | Enrobage du béton (m) |

## Méthodes

### `calculer_positions_barres()`
Retourne les coordonnées (x, y) de chaque barre longitudinale.

### `dessiner_elevation(ax)`
Dessine l'élévation du poteau sur un axe matplotlib donné.

### `dessiner_coupe_transversale(ax)`
Dessine la coupe transversale du poteau avec les barres en coupe circulaire.

### `afficher_recapitulatif()`
Affiche un résumé formaté du ferraillage dans la console.

### `generer_dessin(nom_fichier='ferraillage_poteau.png')`
Génère les deux vues (élévation et coupe) et sauvegarde en PNG.

## Sortie du programme

Le programme génère :
- **ferraillage_poteau.png** : Dessin technique complet
- **Affichage console** : Récapitulatif détaillé du ferraillage

Exemple de récapitulatif :
```
============================================================
RÉCAPITULATIF DU FERRAILLAGE DU POTEAU
============================================================
  Dimensions du poteau :
    - Hauteur : 4.0 m
    - Largeur : 0.5 m
    - Profondeur : 0.5 m

  Armatures longitudinales :
    - Nombre de barres : 12
    - Diamètre : Ø20 mm

  Armatures transversales (Spirales) :
    - Diamètre : Ø10 mm
    - Espacement : 12 cm

  Enrobage : 4 cm
============================================================
```

## Normes de ferraillage

La classe respecte les bonnes pratiques du ferraillage en béton armé :
- Minimum 4 barres longitudinales
- Disposition circulaire pour une résistance uniforme
- Spires de confinement pour la stabilité
- Enrobage adapté (généralement 4 cm en milieu courant)

## Intégration

Ce bloc peut être facilement intégré dans :
- Des applications de calcul de structure
- Des scripts de génération de plans
- Des outils de ferraillage automatisé
- Des systèmes de gestion de projets

## Notes techniques

- Les barres sont disposées régulièrement autour d'un cercle inscrit
- La spirale est représentée en 2D (vue d'élévation et coupe transversale)
- Les rayons de cercle sont calculés en tenant compte de l'enrobage
- La résolution des images PNG est 300 dpi pour l'impression
