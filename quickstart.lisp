#!/usr/bin/env sbcl --script
;;;; Démarrage rapide - Bloc dynamique poteau en Lisp
;;;; Exécutez avec : sbcl --load quickstart.lisp

(format t "~%")
(format t "╔════════════════════════════════════════════════════════════╗~%")
(format t "║     BLOC DYNAMIQUE POTEAU - FERRAILLAGE EN BÉTON ARMÉ    ║~%")
(format t "║                   Version Common Lisp                      ║~%")
(format t "╚════════════════════════════════════════════════════════════╝~%")
(format t "~%")

;;;; Charger le module principal
(format t "Chargement du module ferraillage_poteau...~%")
(load "ferraillage_poteau.lisp")
(in-package :ferraillage-poteau)

(format t "✓ Module chargé avec succès~%~%")

;;;; Menu interactif
(defun afficher-menu ()
  "Affiche le menu principal"
  (format t "╔════════════════════════════════════════════════════════════╗~%")
  (format t "║                      MENU PRINCIPAL                        ║~%")
  (format t "╠════════════════════════════════════════════════════════════╣~%")
  (format t "║  1. Générer un poteau par défaut                          ║~%")
  (format t "║  2. Générer un petit poteau (2.5m x 0.3m)                 ║~%")
  (format t "║  3. Générer un poteau moyen (4.0m x 0.5m)                 ║~%")
  (format t "║  4. Générer un grand poteau (6.0m x 0.7m)                 ║~%")
  (format t "║  5. Générer avec paramètres personnalisés                 ║~%")
  (format t "║  6. Afficher l'aide                                       ║~%")
  (format t "║  0. Quitter                                               ║~%")
  (format t "╚════════════════════════════════════════════════════════════╝~%"))

(defun afficher-aide ()
  "Affiche l'aide détaillée"
  (format t "~%")
  (format t "╔════════════════════════════════════════════════════════════╗~%")
  (format t "║                          AIDE                             ║~%")
  (format t "╚════════════════════════════════════════════════════════════╝~%")
  (format t "~%")
  (format t "Le bloc dynamique poteau génère automatiquement le ferraillage~%")
  (format t "d'un poteau en béton armé en format SVG/HTML.~%~%")
  
  (format t "PARAMÈTRES COURANTS:~%")
  (format t "  - Hauteur : 2.5 à 6.0 mètres~%")
  (format t "  - Largeur/Profondeur : 0.3 à 0.7 mètres~%")
  (format t "  - Nombre de barres : 6 à 20 (multiple de 2)~%")
  (format t "  - Diamètre principal : 16 à 25 mm~%")
  (format t "  - Diamètre transversal : 8 à 12 mm~%")
  (format t "  - Espacement spirales : 10 à 15 cm~%~%")
  
  (format t "EXEMPLES D'UTILISATION EN LISP:~%~%")
  
  (format t "1. Créer un poteau simple:~%")
  (format t "   (creer-et-dessiner-poteau :hauteur 4.0 :largeur 0.5~%")
  (format t "                             :nom-fichier 'mon_poteau.svg')~%~%")
  
  (format t "2. Générer avec tous les paramètres:~%")
  (format t "   (creer-et-dessiner-poteau :hauteur 4.0~%")
  (format t "                             :largeur 0.5~%")
  (format t "                             :profondeur 0.5~%")
  (format t "                             :nb-barres 12~%")
  (format t "                             :diametre-principal 0.020~%")
  (format t "                             :diametre-transversal 0.010~%")
  (format t "                             :espacement-spirales 0.12~%")
  (format t "                             :enrobage 0.04~%")
  (format t "                             :nom-fichier 'poteau.svg')~%~%")
  
  (format t "3. Créer un poteau et afficher le récapitulatif:~%")
  (format t "   (let ((poteau (make-poteau :hauteur 4.0)))~%")
  (format t "     (generer-dessin-svg poteau 'poteau.svg')~%")
  (format t "     (afficher-recapitulatif poteau))~%~%")
  
  (format t "4. Calculer les positions des barres:~%")
  (format t "   (let ((poteau (make-poteau :nb-barres 12)))~%")
  (format t "     (calculer-positions-barres poteau))~%~%")
  
  (format t "SORTIE:~%")
  (format t "  - Fichiers SVG/HTML pour visualisation web~%")
  (format t "  - Résumé du ferraillage en console~%")
  (format t "  - Positions précises de chaque barre~%~%"))

(defun generer-poteau-defaut ()
  "Génère un poteau avec les paramètres par défaut"
  (format t "Génération d'un poteau par défaut...~%")
  (creer-et-dessiner-poteau :hauteur 3.0
                            :largeur 0.4
                            :profondeur 0.4
                            :nb-barres 8
                            :nom-fichier "poteau_defaut.svg"))

(defun generer-poteau-petit ()
  "Génère un petit poteau"
  (format t "Génération d'un petit poteau...~%")
  (creer-et-dessiner-poteau :hauteur 2.5
                            :largeur 0.3
                            :profondeur 0.3
                            :nb-barres 6
                            :diametre-principal 0.016
                            :diametre-transversal 0.008
                            :espacement-spirales 0.15
                            :enrobage 0.035
                            :nom-fichier "poteau_petit.svg"))

(defun generer-poteau-moyen ()
  "Génère un poteau moyen"
  (format t "Génération d'un poteau moyen...~%")
  (creer-et-dessiner-poteau :hauteur 4.0
                            :largeur 0.5
                            :profondeur 0.5
                            :nb-barres 12
                            :diametre-principal 0.020
                            :diametre-transversal 0.010
                            :espacement-spirales 0.12
                            :enrobage 0.04
                            :nom-fichier "poteau_moyen.svg"))

(defun generer-poteau-grand ()
  "Génère un grand poteau"
  (format t "Génération d'un grand poteau...~%")
  (creer-et-dessiner-poteau :hauteur 6.0
                            :largeur 0.7
                            :profondeur 0.7
                            :nb-barres 20
                            :diametre-principal 0.025
                            :diametre-transversal 0.012
                            :espacement-spirales 0.10
                            :enrobage 0.045
                            :nom-fichier "poteau_grand.svg"))

(defun lire-nombre (prompt)
  "Lit un nombre depuis l'entrée utilisateur"
  (format t "~a: " prompt)
  (force-output)
  (let ((input (read)))
    (if (numberp input)
        input
        (progn
          (format t "Erreur: veuillez entrer un nombre valide~%")
          (lire-nombre prompt)))))

(defun lire-entier (prompt)
  "Lit un entier depuis l'entrée utilisateur"
  (format t "~a: " prompt)
  (force-output)
  (let ((input (read)))
    (if (integerp input)
        input
        (progn
          (format t "Erreur: veuillez entrer un entier valide~%")
          (lire-entier prompt)))))

(defun generer-personnalise ()
  "Génère un poteau avec paramètres personnalisés"
  (format t "~%CONFIGURATION PERSONNALISÉE~%")
  (format t "════════════════════════════════════════════════════════════~%~%")
  
  (let ((hauteur (lire-nombre "Hauteur (m)"))
        (largeur (lire-nombre "Largeur (m)"))
        (profondeur (lire-nombre "Profondeur (m)"))
        (nb-barres (lire-entier "Nombre de barres"))
        (diametre-principal (lire-nombre "Diamètre principal (m)"))
        (diametre-transversal (lire-nombre "Diamètre transversal (m)"))
        (espacement-spirales (lire-nombre "Espacement spirales (m)"))
        (enrobage (lire-nombre "Enrobage (m)")))
    
    (format t "~%Génération du poteau personnalisé...~%")
    (creer-et-dessiner-poteau :hauteur hauteur
                              :largeur largeur
                              :profondeur profondeur
                              :nb-barres nb-barres
                              :diametre-principal diametre-principal
                              :diametre-transversal diametre-transversal
                              :espacement-spirales espacement-spirales
                              :enrobage enrobage
                              :nom-fichier "poteau_personnalise.svg")))

(defun menu-interactif ()
  "Boucle du menu interactif"
  (loop
    (afficher-menu)
    (format t "~%Votre choix: ")
    (force-output)
    (let ((choix (read)))
      (case choix
        (1 (generer-poteau-defaut))
        (2 (generer-poteau-petit))
        (3 (generer-poteau-moyen))
        (4 (generer-poteau-grand))
        (5 (generer-personnalise))
        (6 (afficher-aide))
        (0 (progn
             (format t "~%Au revoir!~%")
             (quit)))
        (otherwise (format t "~%Choix invalide. Veuillez réessayer.~%")))
      (format t "~%Appuyez sur ENTRÉE pour continuer...")
      (force-output)
      (read-line))))

;;;; Point d'entrée principal
(format t "Mode interactif disponible. Lancement du menu...~%~%")

;; Décommenter une seule des lignes suivantes :

;; (menu-interactif)                    ;; Menu interactif
(generer-poteau-moyen)                   ;; Générer par défaut
;; (afficher-aide)                       ;; Afficher l'aide
;; (exemple-principal)                  ;; Exemple

;; Charger et exécuter le générateur d'exemple statique (HTML/SVG)
(format t "Chargement du générateur d'exemple statique...~%")
(load "generer_exemple_sortie.lisp")
(in-package :generer-exemple-sortie)
(generer-exemple-sortie "exemple_sortie_from_quickstart.html")

;; Revenir au package principal
(in-package :ferraillage-poteau)

(format t "~%Programme terminé.~%~%")
