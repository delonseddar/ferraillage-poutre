;;;; Tests et démos du bloc dynamique poteau en Lisp
;;;; Ce fichier contient des exemples d'utilisation et des tests

(load "ferraillage_poteau.lisp")
(in-package :ferraillage-poteau)

;;;; ============================================================
;;;; Tests unitaires
;;;; ============================================================

(defun test-creation-poteau ()
  "Test de création d'un poteau"
  (format t "TEST 1: Création d'un poteau~%")
  (let ((poteau (make-poteau :hauteur 3.5
                             :largeur 0.45
                             :profondeur 0.45
                             :nb-barres 10)))
    (assert (= (poteau-hauteur poteau) 3.5))
    (assert (= (poteau-largeur poteau) 0.45))
    (assert (= (poteau-nb-barres poteau) 10))
    (format t "  ✓ Poteau créé avec succès~%~%")))

(defun test-positions-barres ()
  "Test du calcul des positions des barres"
  (format t "TEST 2: Calcul des positions des barres~%")
  (let* ((poteau (make-poteau :nb-barres 8
                              :largeur 0.4
                              :profondeur 0.4
                              :enrobage 0.04))
         (positions (calculer-positions-barres poteau)))
    (assert (= (length positions) 8))
    (format t "  ✓ ~a positions calculées~%" (length positions))
    (format t "  Première position: (~,4f, ~,4f)~%" 
            (car (first positions)) (cdr (first positions)))
    (format t "~%")))

(defun test-protection-nb-barres ()
  "Test que le minimum de barres est 4"
  (format t "TEST 3: Protection du minimum de barres~%")
  (let ((poteau (make-poteau :nb-barres 2)))  ; Tentative de créer avec 2
    (assert (>= (poteau-nb-barres poteau) 4))
    (format t "  ✓ Minimum de barres respecté: ~a barres~%" (poteau-nb-barres poteau))
    (format t "~%")))

(defun test-geometrie-poteau ()
  "Test des calculs géométriques"
  (format t "TEST 4: Géométrie du poteau~%")
  (let ((poteau (make-poteau :hauteur 4.0
                             :largeur 0.5
                             :profondeur 0.6)))
    (let ((surface (* (poteau-largeur poteau) (poteau-profondeur poteau))))
      (assert (= surface 0.3))
      (format t "  ✓ Surface du poteau: ~a m²~%" surface)
      (format t "~%"))))

(defun test-conversions-angle ()
  "Test de conversion angles"
  (format t "TEST 5: Conversions d'angles~%")
  (let* ((radians (degres-en-radians 90))
         (degres (radians-en-degres radians)))
    (assert (< (abs (- degres 90)) 0.001))
    (format t "  ✓ 90° = ~,4f radians = ~,4f°~%" radians degres)
    (format t "~%")))

;;;; ============================================================
;;;; Exemples de génération
;;;; ============================================================

(defun exemple-poteau-petit ()
  "Génère un petit poteau"
  (format t "EXEMPLE 1: Petit poteau~%")
  (format t "============================================================~%")
  (creer-et-dessiner-poteau :hauteur 2.5
                            :largeur 0.3
                            :profondeur 0.3
                            :nb-barres 6
                            :diametre-principal 0.016
                            :diametre-transversal 0.008
                            :espacement-spirales 0.15
                            :enrobage 0.035
                            :nom-fichier "poteau_petit.svg"))

(defun exemple-poteau-moyen ()
  "Génère un poteau moyen"
  (format t "EXEMPLE 2: Poteau moyen~%")
  (format t "============================================================~%")
  (creer-et-dessiner-poteau :hauteur 4.0
                            :largeur 0.5
                            :profondeur 0.5
                            :nb-barres 12
                            :diametre-principal 0.020
                            :diametre-transversal 0.010
                            :espacement-spirales 0.12
                            :enrobage 0.04
                            :nom-fichier "poteau_moyen.svg"))

(defun exemple-poteau-grand ()
  "Génère un grand poteau"
  (format t "EXEMPLE 3: Grand poteau~%")
  (format t "============================================================~%")
  (creer-et-dessiner-poteau :hauteur 6.0
                            :largeur 0.7
                            :profondeur 0.7
                            :nb-barres 20
                            :diametre-principal 0.025
                            :diametre-transversal 0.012
                            :espacement-spirales 0.10
                            :enrobage 0.045
                            :nom-fichier "poteau_grand.svg"))

(defun exemple-poteau-rectangulaire ()
  "Génère un poteau rectangulaire"
  (format t "EXEMPLE 4: Poteau rectangulaire~%")
  (format t "============================================================~%")
  (creer-et-dessiner-poteau :hauteur 4.0
                            :largeur 0.6
                            :profondeur 0.35
                            :nb-barres 10
                            :diametre-principal 0.020
                            :diametre-transversal 0.010
                            :espacement-spirales 0.12
                            :enrobage 0.04
                            :nom-fichier "poteau_rectangulaire.svg"))

;;;; ============================================================
;;;; Comparaisons de paramètres
;;;; ============================================================

(defun comparer-poteaux ()
  "Comparaison de différents poteaux"
  (format t "COMPARAISON: Trois configurations~%")
  (format t "============================================================~%~%")
  
  (let ((poteau1 (make-poteau :hauteur 3.0 :largeur 0.4 :nb-barres 8))
        (poteau2 (make-poteau :hauteur 4.0 :largeur 0.5 :nb-barres 12))
        (poteau3 (make-poteau :hauteur 5.0 :largeur 0.6 :nb-barres 16)))
    
    (format t "Poteau 1: H=~am, L=~am, Barres=~a~%" 
            (poteau-hauteur poteau1) (poteau-largeur poteau1) (poteau-nb-barres poteau1))
    (format t "  Surface: ~a m²~%" (* (poteau-largeur poteau1) (poteau-profondeur poteau1)))
    (format t "~%")
    
    (format t "Poteau 2: H=~am, L=~am, Barres=~a~%" 
            (poteau-hauteur poteau2) (poteau-largeur poteau2) (poteau-nb-barres poteau2))
    (format t "  Surface: ~a m²~%" (* (poteau-largeur poteau2) (poteau-profondeur poteau2)))
    (format t "~%")
    
    (format t "Poteau 3: H=~am, L=~am, Barres=~a~%" 
            (poteau-hauteur poteau3) (poteau-largeur poteau3) (poteau-nb-barres poteau3))
    (format t "  Surface: ~a m²~%" (* (poteau-largeur poteau3) (poteau-profondeur poteau3)))
    (format t "~%")))

;;;; ============================================================
;;;; Suite de tests complète
;;;; ============================================================

(defun executer-tous-tests ()
  "Exécute tous les tests"
  (format t "~%")
  (format t "╔════════════════════════════════════════════════════════════╗~%")
  (format t "║     TESTS DU BLOC DYNAMIQUE POTEAU - VERSION LISP         ║~%")
  (format t "╚════════════════════════════════════════════════════════════╝~%")
  (format t "~%")
  
  (test-creation-poteau)
  (test-positions-barres)
  (test-protection-nb-barres)
  (test-geometrie-poteau)
  (test-conversions-angle)
  
  (format t "~%")
  (format t "╔════════════════════════════════════════════════════════════╗~%")
  (format t "║              GÉNÉRATION DES EXEMPLES                       ║~%")
  (format t "╚════════════════════════════════════════════════════════════╝~%")
  (format t "~%")
  
  (exemple-poteau-petit)
  (format t "~%")
  (exemple-poteau-moyen)
  (format t "~%")
  (exemple-poteau-grand)
  (format t "~%")
  (exemple-poteau-rectangulaire)
  
  (format t "~%")
  (format t "╔════════════════════════════════════════════════════════════╗~%")
  (format t "║              COMPARAISON DE POTEAUX                        ║~%")
  (format t "╚════════════════════════════════════════════════════════════╝~%")
  (format t "~%")
  
  (comparer-poteaux)
  
  (format t "~%")
  (format t "╔════════════════════════════════════════════════════════════╗~%")
  (format t "║                   TESTS TERMINÉS                          ║~%")
  (format t "║  Les fichiers SVG ont été générés avec succès :          ║~%")
  (format t "║    - poteau_petit.svg                                    ║~%")
  (format t "║    - poteau_moyen.svg                                    ║~%")
  (format t "║    - poteau_grand.svg                                    ║~%")
  (format t "║    - poteau_rectangulaire.svg                            ║~%")
  (format t "╚════════════════════════════════════════════════════════════╝~%")
  (format t "~%"))

;;;; ============================================================
;;;; Point d'entrée - Décommenter pour exécuter
;;;; ============================================================

;; Pour exécuter tous les tests et générer les exemples :
;; (executer-tous-tests)

;; Pour générer un seul poteau :
;; (exemple-poteau-moyen)

;; Pour accéder au package :
;; (in-package :ferraillage-poteau)
