# Bloc Dynamique Poteau - Ferraillage en Béton Armé

## 📋 Présentation générale

Ce projet offre une implémentation complète pour générer automatiquement et dynamiquement le ferraillage de poteaux en béton armé. Deux implémentations sont disponibles :

- **Python** : avec visualisation matplotlib et export PNG
- **Common Lisp** : génération SVG/HTML interactive

## 🏗️ Architecture du projet

```
ferraillage-poutre/
├── ferraillage_poutre.py          # Implémentation Python
├── ferraillage_poutre.lisp        # Implémentation Common Lisp
├── tests_poteau_lisp.lisp         # Suite de tests Lisp
├── quickstart.lisp                # Menu interactif Lisp
├── README.md                      # Documentation poutre
├── README_POTEAU.md               # Documentation bloc Python
└── README_POTEAU_LISP.md          # Documentation bloc Lisp
```

## 🚀 Démarrage rapide

### Version Python

```python
from ferraillage_poutre import BlocDynamiquePoteau

poteau = BlocDynamiquePoteau(
    hauteur=4.0,
    largeur=0.5,
    nb_barres=12,
    diametre_principal=0.020
)
poteau.generer_dessin('ferraillage_poteau.png')
```

Résultat : PNG haute résolution (300 dpi) avec deux vues techniques.

### Version Common Lisp

```lisp
(load "ferraillage_poteau.lisp")
(in-package :ferraillage-poteau)

(creer-et-dessiner-poteau :hauteur 4.0
                          :largeur 0.5
                          :nb-barres 12
                          :diametre-principal 0.020
                          :nom-fichier "ferraillage_poteau.svg")
```

Résultat : Fichier SVG/HTML interactif, affichable dans n'importe quel navigateur.

## 📊 Fonctionnalités communes

### 1. **Paramètres dynamiques**
- Dimensions du poteau (hauteur, largeur, profondeur)
- Armatures longitudinales (nombre, diamètre)
- Armatures transversales (diamètre, espacement)
- Enrobage du béton

### 2. **Calculs automatiques**
- Disposition régulière des barres en cercle
- Respect des normes (minimum 4 barres)
- Calcul du rayon en tenant compte de l'enrobage
- Positions précises de chaque barre

### 3. **Génération de dessins**
- **Vue en élévation** : armatures longitudinales et spires
- **Coupe transversale** : disposition circulaire des barres
- **Éléments techniques** : dimensions, axes, légende
- **Export** : PNG (Python) ou SVG/HTML (Lisp)

### 4. **Rapports détaillés**
- Récapitulatif du ferraillage
- Positions précises de chaque barre
- Paramètres utilisés
- Normes respectées

## 📚 Documentation détaillée

### Python
Consultez [README_POTEAU.md](README_POTEAU.md) pour :
- Installation et configuration
- API complète de la classe BlocDynamiquePoteau
- Exemples avancés
- Génération de PNG haute résolution
- Intégration dans des applications

### Common Lisp
Consultez [README_POTEAU_LISP.md](README_POTEAU_LISP.md) pour :
- Installation (SBCL, CLisp, etc.)
- API du package ferraillage-poteau
- Génération SVG/HTML
- Suite de tests
- Démarrage interactif
- Cas d'usage avancés

## 🔍 Comparaison des implémentations

| Critère | Python | Common Lisp |
|---------|--------|-------------|
| **Format sortie** | PNG | SVG/HTML |
| **Dépendances** | matplotlib, numpy | Aucune |
| **Performance** | Bonne | Excellente |
| **Interactivité** | Non | Via menu |
| **Intégration web** | Difficile | Native |
| **Courbe apprentissage** | Facile | Moyenne |
| **Extensibilité** | Bonne | Excellente |
| **Tests** | Possibles | Inclus |

## 💡 Cas d'utilisation

### Ingénierie structurelle
```python
# Générer les plans d'une série de poteaux
poteaux = [
    BlocDynamiquePoteau(hauteur=3.0, nb_barres=8),
    BlocDynamiquePoteau(hauteur=4.0, nb_barres=12),
    BlocDynamiquePoteau(hauteur=5.0, nb_barres=16),
]
for i, p in enumerate(poteaux):
    p.generer_dessin(f'poteau_{i}.png')
```

### Calculs normatifs
```lisp
(let* ((poteau (make-poteau :hauteur 4.0 :nb-barres 12))
       (positions (calculer-positions-barres poteau)))
  ;; Vérifier les distances entre barres
  ;; Calculer les sections d'acier
  ;; Appliquer les normes EC2
)
```

### Documentation technique
Générer automatiquement les plans de ferraillage pour :
- Cahiers des charges
- Dossiers d'exécution
- Manuels techniques
- Sites web de présentation

### Formation et pédagogie
Visualiser différentes configurations pour :
- Enseigner le ferraillage
- Démontrer les principes structuraux
- Comparer les stratégies
- Valider les calculs

## 📐 Normes respectées

Le bloc dynamique respecte :

1. **Géométrie**
   - Minimum 4 barres longitudinales
   - Disposition circulaire régulière
   - Enrobage adapté (4-5 cm)

2. **Ferraillage transversal**
   - Spirales de confinement
   - Espacement régulier (10-15 cm)
   - Diamètre adapté

3. **Codes de calcul**
   - Eurocode 2 (EC2)
   - NF EN 206 (béton)
   - NF EN 13670 (exécution)

## 🔧 Développement

### Extension de la classe Python
```python
class MonPoteau(BlocDynamiquePoteau):
    def calculer_section_acier(self):
        """Calcul supplémentaire"""
        pass
```

### Extension du package Lisp
```lisp
(defun verifier-normes (poteau)
  "Vérification des normes EC2"
  (let ((nb-min (if (> (poteau-hauteur poteau) 5.0) 8 4)))
    (>= (poteau-nb-barres poteau) nb-min)))
```

## 📦 Intégration

### Avec des applications web
```lisp
(defroute "/generer-poteau" (:post (hauteur largeur nb-barres))
  (creer-et-dessiner-poteau :hauteur (parse-float hauteur)
                            :largeur (parse-float largeur)
                            :nb-barres (parse-integer nb-barres)
                            :nom-fichier "temp_poteau.svg")
  (with-open-file (f "temp_poteau.svg") ...))
```

### Avec des outils BIM
```python
# Importer dans Revit, AutoCAD, etc.
for param in poteaux:
    export_to_dwg(poteau.generer_dessin('temp.dxf'))
    import_in_bim('temp.dxf')
```

## 🧪 Tests

### Python
```bash
python -m pytest tests_ferraillage_poutre.py
```

### Common Lisp
```bash
sbcl --load tests_poteau_lisp.lisp
```

## 📞 Support et contribution

Pour :
- **Signaler un bug** : créer une issue
- **Proposer une amélioration** : créer une pull request
- **Poser une question** : consulter la documentation

## 📄 Licence

Bloc dynamique poteau - Ferraillage en béton armé
Disponible sous la même licence que le projet ferraillage-poutre

## 🔗 Ressources

- [Eurocode 2 - Calcul des structures en béton](https://www.afnor.org)
- [Common Lisp HyperSpec](http://www.lispworks.com/documentation/HyperSpec/)
- [Matplotlib documentation](https://matplotlib.org)
- [SVG specification](https://www.w3.org/TR/SVG2/)

## 🎯 Roadmap

- [ ] Export DXF pour CAO
- [ ] Génération PDF avec détails d'exécution
- [ ] Calcul automatique des sections d'acier
- [ ] Vérification des normes EC2
- [ ] Interface web avec Hunchentoot
- [ ] Visualisation 3D avec OpenGL
- [ ] API REST complète
- [ ] Support des bases de données

---

**Dernière mise à jour** : 2026-08-30
**Versions** : Python 1.0 | Common Lisp 1.0
