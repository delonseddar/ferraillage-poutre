# Bloc Dynamique Poteau - Version Common Lisp

## Description

Implémentation Common Lisp complète du bloc dynamique `ferraillage-poteau` pour générer automatiquement le ferraillage d'un poteau en béton armé avec génération SVG interactive.

## Caractéristiques principales

### 📦 Package et Exports
- Package : `:ferraillage-poteau`
- Exports principaux : structures, fonctions de calcul et de génération

### 🏗️ Structure de données
```lisp
(defstruct poteau
  hauteur                 ; hauteur en mètres
  largeur                 ; largeur en mètres  
  profondeur              ; profondeur en mètres
  nb-barres               ; nombre de barres longitudinales
  diametre-principal      ; diamètre des armatures (m)
  diametre-transversal    ; diamètre des spires (m)
  espacement-spirales     ; espacement entre spires (m)
  enrobage)               ; enrobage du béton (m)
```

## Fonctions principales

### Calcul des positions
```lisp
(calculer-positions-barres poteau)
```
Retourne les coordonnées (x . y) de chaque barre longitudinale disposées régulièrement sur le périmètre.

### Génération SVG
```lisp
(generer-elevation-svg poteau scale)
(generer-coupe-transversale-svg poteau scale)
(generer-dessin-svg poteau nom-fichier)
```

Génère les vues technique en SVG intégré dans HTML.

### Création et dessin simplifiés
```lisp
(creer-et-dessiner-poteau :hauteur 4.0 
                          :largeur 0.5 
                          :nb-barres 12
                          :nom-fichier "poteau.svg")
```

### Affichage du récapitulatif
```lisp
(afficher-recapitulatif poteau)
```

Affiche un résumé complet du ferraillage dans la console.

## Utilisation

### Installation et chargement

#### Avec SBCL (Steel Bank Common Lisp)
```bash
sbcl --load ferraillage_poteau.lisp
```

#### Avec CLisp
```bash
clisp ferraillage_poteau.lisp
```

#### Dans le REPL
```lisp
(load "ferraillage_poteau.lisp")
(in-package :ferraillage-poteau)
```

### Exemple basique

```lisp
;; Créer un poteau
(let ((poteau (make-poteau :hauteur 4.0
                           :largeur 0.5
                           :profondeur 0.5
                           :nb-barres 12
                           :diametre-principal 0.020
                           :diametre-transversal 0.010
                           :espacement-spirales 0.12
                           :enrobage 0.04)))
  
  ;; Générer le dessin
  (generer-dessin-svg poteau "ferraillage_poteau.svg")
  
  ;; Afficher le récapitulatif
  (afficher-recapitulatif poteau))
```

### Exemple avec paramètres personnalisés

```lisp
;; Créer et dessiner en une seule commande
(creer-et-dessiner-poteau :hauteur 5.0
                          :largeur 0.6
                          :profondeur 0.6
                          :nb-barres 16
                          :diametre-principal 0.025
                          :diametre-transversal 0.012
                          :espacement-spirales 0.10
                          :enrobage 0.05
                          :nom-fichier "grand_poteau.svg")
```

### Fonction principale
```lisp
(exemple-principal)
```

Génère un exemple de poteau avec les paramètres par défaut.

## Paramètres détaillés

| Paramètre | Type | Défaut | Description | Unité |
|-----------|------|--------|-------------|-------|
| `hauteur` | number | 3.0 | Hauteur du poteau | m |
| `largeur` | number | 0.4 | Largeur | m |
| `profondeur` | number | 0.4 | Profondeur | m |
| `nb-barres` | integer | 8 | Nombre de barres (min: 4) | - |
| `diametre-principal` | number | 0.020 | Diamètre armatures | m |
| `diametre-transversal` | number | 0.010 | Diamètre spires | m |
| `espacement-spirales` | number | 0.15 | Espacement entre spires | m |
| `enrobage` | number | 0.04 | Enrobage du béton | m |

## Format de sortie

### Fichier SVG/HTML
Le programme génère un fichier HTML contenant :
- Vue en élévation avec armatures longitudinales
- Coupe transversale avec disposition circulaire des barres
- Spirales de confinement
- Axes et dimensions
- Légende détaillée

Le fichier est immédiatement affichable dans un navigateur web.

### Affichage console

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

Positions des barres longitudinales :
  Barre 1 : x=0.250 m, y=0.325 m
  Barre 2 : x=0.306 m, y=0.305 m
  ...
```

## Implémentations mathématiques

### Disposition des barres
Les barres longitudinales sont disposées régulièrement autour d'un cercle inscrit :
- Angle entre barres : 360° / nb_barres
- Rayon : (min(largeur, profondeur) / 2) - enrobage
- Position x : rayon × cos(angle) + largeur/2
- Position y : rayon × sin(angle) + profondeur/2

### Génération des spires
Les spires sont représentées comme des rectangles horizontaux espacés régulièrement:
- Nombre de spires : hauteur / espacement_spirales
- Hauteur de chaque spire : 2 pixels SVG
- Largeur : largeur - 2 × enrobage

### Conversion d'échelle
- Scale factor : 200 (1 mètre = 200 unités SVG)
- Permet une bonne visualisation à l'écran

## Utilitaires mathématiques

```lisp
(degres-en-radians 45)      ; → 0.785...
(radians-en-degres 0.785)   ; → 45.0
```

## Cas d'utilisation

1. **Ingénierie structurelle** : Générer automatiquement les plans de ferraillage
2. **Calculs de béton armé** : Paramétrer différents types de poteaux
3. **Documentation technique** : Produire des vues standardisées
4. **Automatisation BIM** : Intégrer dans des pipelines de conception
5. **Formation** : Visualiser différentes configurations de ferraillage

## Normes respectées

- Minimum 4 barres longitudinales pour la stabilité
- Spires de confinement pour la ductilité
- Disposition circulaire pour la résistance uniforme
- Enrobage béton adapté (généralement 4 cm)

## Dépendances

**Aucune dépendance externe requise** - utilise uniquement Common Lisp standard.

## Compatibilité

Testé et compatible avec :
- SBCL (Steel Bank Common Lisp)
- CLisp
- CCL (Clozure CL)
- ACL (Allegro CL)

Tout compilateur Common Lisp ANSI-compliant devrait fonctionner.

## Extensions possibles

1. Génération PDF via `cl-pdf`
2. Export DXF pour CAO
3. Calcul des sections d'armatures
4. Vérification des normes EC2
5. Interface Web avec Hunchentoot
6. Visualisation 3D avec OpenGL

## Notes techniques

- Les vues SVG sont générées dynamiquement à partir des paramètres
- Pas de dépendances graphiques externes
- Sortie en HTML pour compatibilité maximale
- Positions des barres recalculées pour chaque poteau
- Gestion d'erreurs pour nb-barres < 4

## Licence

Bloc dynamique poteau - version Common Lisp
Disponible sous les mêmes conditions que le projet ferraillage-poutre
