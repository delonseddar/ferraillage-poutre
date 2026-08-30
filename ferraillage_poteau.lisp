;;;; Bloc Dynamique Poteau - Ferraillage en béton armé
;;;; Langage : Common Lisp
;;;; Génération de dessins de ferraillage en format SVG

(defpackage :ferraillage-poteau
  (:use :common-lisp)
  (:export :bloc-dynamique-poteau
           :make-poteau
           :poteau-hauteur
           :poteau-largeur
           :poteau-profondeur
           :poteau-nb-barres
           :poteau-diametre-principal
           :poteau-diametre-transversal
           :poteau-espacement-spirales
           :poteau-enrobage
           :calculer-positions-barres
           :generer-dessin-svg
           :afficher-recapitulatif))

(in-package :ferraillage-poteau)

;;;; Structure de données pour le poteau
(defstruct poteau
  "Structure représentant un poteau en béton armé"
  (hauteur 3.0 :type number)
  (largeur 0.4 :type number)
  (profondeur 0.4 :type number)
  (nb-barres 8 :type (integer 4 *))
  (diametre-principal 0.020 :type number)
  (diametre-transversal 0.010 :type number)
  (espacement-spirales 0.15 :type number)
  (enrobage 0.04 :type number))

;;;; Fonctions utilitaires mathématiques
(defun degres-en-radians (degres)
  "Convertit des degrés en radians"
  (* degres (/ pi 180)))

(defun radians-en-degres (radians)
  "Convertit des radians en degrés"
  (* radians (/ 180 pi)))

;;;; Calcul des positions des barres
(defun calculer-positions-barres (poteau)
  "Calcule les positions (x, y) des barres longitudinales sur le périmètre
   Retourne une liste de paires (x . y)"
  (let* ((nb-barres (poteau-nb-barres poteau))
         (angle-increment (/ (* 2 pi) nb-barres))
         (enrobage (poteau-enrobage poteau))
         (largeur (poteau-largeur poteau))
         (profondeur (poteau-profondeur poteau))
         (rayon (- (/ (min largeur profondeur) 2) enrobage))
         (positions nil))
    
    (dotimes (i nb-barres)
      (let* ((angle (* i angle-increment))
             (x (+ (* rayon (cos angle)) (/ largeur 2)))
             (y (+ (* rayon (sin angle)) (/ profondeur 2))))
        (push (cons x y) positions)))
    
    (reverse positions)))

;;;; Utilitaires de conversion pour SVG
(defun mm-a-svg (mm scale)
  "Convertit des millimètres en unités SVG avec échelle"
  (* (/ mm 1000) scale))

;;;; Génération SVG - Vue d'élévation
(defun generer-elevation-svg (poteau scale)
  "Génère le SVG pour la vue d'élévation du poteau"
  (let ((hauteur (poteau-hauteur poteau))
        (largeur (poteau-largeur poteau))
        (diametre-principal (poteau-diametre-principal poteau))
        (enrobage (poteau-enrobage poteau))
        (espacement-spirales (poteau-espacement-spirales poteau))
        (largeur-svg (* largeur scale))
        (hauteur-svg (* hauteur scale)))
    
    (with-output-to-string (svg)
      (format svg "<svg width='~a' height='~a' xmlns='http://www.w3.org/2000/svg'>~%" 
              (+ largeur-svg 60) (+ hauteur-svg 60))
      
      ;; Cadre et titre
      (format svg "<text x='10' y='20' font-size='14' font-weight='bold'>Ferraillage du Poteau - Élévation</text>~%")
      
      ;; Contour du poteau
      (format svg "<rect x='30' y='30' width='~a' height='~a' fill='lightgray' fill-opacity='0.3' stroke='black' stroke-width='2'/>~%" 
              largeur-svg hauteur-svg)
      
      ;; Barres longitudinales (représentées en façade)
      (let ((nb-barres-facade (max 2 (floor (/ (poteau-nb-barres poteau) 2))))
            (espacement-barres (/ largeur (+ nb-barres-facade 1))))
        
        (dotimes (i nb-barres-facade)
          (let* ((pos (1+ i))
                 (x-pos (+ 30 (* pos espacement-barres scale))))
            ;; Ligne verticale
            (format svg "<line x1='~a' y1='30' x2='~a' y2='~a' stroke='blue' stroke-width='3'/>~%" 
                    x-pos x-pos (+ 30 hauteur-svg))
            ;; Cercle en bas
            (let ((rayon-barre (* (/ diametre-principal 2) scale)))
              (format svg "<circle cx='~a' cy='30' r='~a' fill='blue' fill-opacity='0.7'/>~%" 
                      x-pos rayon-barre)
              ;; Cercle en haut
              (format svg "<circle cx='~a' cy='~a' r='~a' fill='blue' fill-opacity='0.7'/>~%" 
                      x-pos (+ 30 hauteur-svg) rayon-barre)))))
      
      ;; Spires (armatures transversales)
      (let ((nb-spires (floor (/ hauteur espacement-spirales))))
        (dotimes (j (1+ nb-spires))
          (let ((y-pos (+ 30 (* j espacement-spirales scale))))
            (when (<= y-pos (+ 30 hauteur-svg))
              (format svg "<rect x='~a' y='~a' width='~a' height='2' fill='green' fill-opacity='0.5' stroke='green' stroke-width='1'/>~%" 
                      (+ 30 (* enrobage scale))
                      y-pos
                      (- largeur-svg (* 2 enrobage scale)))))))
      
      ;; Axes et labels
      (format svg "<text x='15' y='~a' font-size='10'>H=~am</text>~%" (+ 30 (/ hauteur-svg 2)) hauteur)
      (format svg "<text x='~a' y='~a' font-size='10'>L=~am</text>~%" (+ 30 (/ largeur-svg 2)) (+ 50 hauteur-svg) largeur)
      
      ;; Légende
      (format svg "<text x='30' y='~a' font-size='10' fill='blue'>● Armatures longitudinales</text>~%" 
              (+ 55 hauteur-svg))
      (format svg "<text x='30' y='~a' font-size='10' fill='green'>─ Spires</text>~%" 
              (+ 70 hauteur-svg))
      
      (format svg "</svg>~%"))))

;;;; Génération SVG - Coupe transversale
(defun generer-coupe-transversale-svg (poteau scale)
  "Génère le SVG pour la coupe transversale du poteau"
  (let ((largeur (poteau-largeur poteau))
        (profondeur (poteau-profondeur poteau))
        (diametre-principal (poteau-diametre-principal poteau))
        (diametre-transversal (poteau-diametre-transversal poteau))
        (enrobage (poteau-enrobage poteau))
        (largeur-svg (* largeur scale))
        (profondeur-svg (* profondeur scale))
        (positions (calculer-positions-barres poteau)))
    
    (with-output-to-string (svg)
      (format svg "<svg width='~a' height='~a' xmlns='http://www.w3.org/2000/svg'>~%" 
              (+ largeur-svg 60) (+ profondeur-svg 60))
      
      ;; Titre
      (format svg "<text x='10' y='20' font-size='14' font-weight='bold'>Ferraillage du Poteau - Coupe Transversale</text>~%")
      
      ;; Contour du poteau
      (format svg "<rect x='30' y='30' width='~a' height='~a' fill='lightgray' fill-opacity='0.3' stroke='black' stroke-width='2'/>~%" 
              largeur-svg profondeur-svg)
      
      ;; Barres longitudinales
      (let ((rayon-barre (* (/ diametre-principal 2) scale)))
        (dolist (pos positions)
          (let ((x (+ 30 (* (car pos) scale)))
                (y (+ 30 (* (cdr pos) scale))))
            ;; Cercle pour barre
            (format svg "<circle cx='~a' cy='~a' r='~a' fill='lightblue' stroke='blue' stroke-width='2'/>~%" 
                    x y rayon-barre)
            ;; Étiquette du diamètre
            (format svg "<text x='~a' y='~a' font-size='8' text-anchor='middle' dominant-baseline='middle'>Ø~a</text>~%" 
                    x y (floor (* diametre-principal 1000))))))
      
      ;; Spirale (cercle pointillé)
      (let* ((center-x (+ 30 (/ largeur-svg 2)))
             (center-y (+ 30 (/ profondeur-svg 2)))
             (rayon-spirale (* (- (/ (min largeur profondeur) 2) enrobage) scale)))
        (format svg "<circle cx='~a' cy='~a' r='~a' fill='none' stroke='green' stroke-width='2' stroke-dasharray='5,5'/>~%" 
                center-x center-y rayon-spirale))
      
      ;; Axes et labels
      (format svg "<text x='15' y='~a' font-size='10'>P=~am</text>~%" (+ 30 (/ profondeur-svg 2)) profondeur)
      (format svg "<text x='~a' y='~a' font-size='10'>L=~am</text>~%" (+ 30 (/ largeur-svg 2)) (+ 50 profondeur-svg) largeur)
      
      ;; Légende
      (format svg "<text x='30' y='~a' font-size='10' fill='blue'>● ~a barres Ø~amm</text>~%" 
              (+ 55 profondeur-svg) (poteau-nb-barres poteau) (floor (* diametre-principal 1000)))
      (format svg "<text x='30' y='~a' font-size='10' fill='green'>⊗ Spirale Ø~amm</text>~%" 
              (+ 70 profondeur-svg) (floor (* diametre-transversal 1000)))
      
      (format svg "</svg>~%"))))

;;;; Génération du dessin complet
(defun generer-dessin-svg (poteau &optional (nom-fichier "ferraillage_poteau.svg"))
  "Génère et sauvegarde le dessin complet du poteau en SVG"
  (let ((scale 200)  ;; Facteur d'échelle pour SVG
        (elevation-svg nil)
        (coupe-svg nil))
    
    ;; Générer les SVG
    (setf elevation-svg (generer-elevation-svg poteau scale))
    (setf coupe-svg (generer-coupe-transversale-svg poteau scale))
    
    ;; Créer le SVG combiné
    (with-open-file (out nom-fichier :direction :output :if-exists :supersede)
      (format out "<?xml version='1.0' encoding='UTF-8'?>~%")
      (format out "<html>~%")
      (format out "<head>~%")
      (format out "  <title>Ferraillage du Poteau</title>~%")
      (format out "  <style>~%")
      (format out "    body { font-family: Arial, sans-serif; margin: 20px; }~%")
      (format out "    .vue { display: inline-block; margin: 20px; }~%")
      (format out "    h2 { margin-top: 30px; }~%")
      (format out "  </style>~%")
      (format out "</head>~%")
      (format out "<body>~%")
      (format out "  <h1>Ferraillage du Poteau en Béton Armé</h1>~%")
      (format out "  <div class='vue'>~%")
      (format out "    ~a~%" elevation-svg)
      (format out "  </div>~%")
      (format out "  <div class='vue'>~%")
      (format out "    ~a~%" coupe-svg)
      (format out "  </div>~%")
      (format out "</body>~%")
      (format out "</html>~%"))
    
    (format t "✓ Dessin du ferraillage sauvegardé en '~a'~%" nom-fichier)
    (afficher-recapitulatif poteau)))

;;;; Affichage du récapitulatif
(defun afficher-recapitulatif (poteau)
  "Affiche un résumé du ferraillage du poteau"
  (format t "~%~%")
  (format t "============================================================~%")
  (format t "RÉCAPITULATIF DU FERRAILLAGE DU POTEAU~%")
  (format t "============================================================~%")
  (format t "  Dimensions du poteau :~%")
  (format t "    - Hauteur : ~a m~%" (poteau-hauteur poteau))
  (format t "    - Largeur : ~a m~%" (poteau-largeur poteau))
  (format t "    - Profondeur : ~a m~%" (poteau-profondeur poteau))
  (format t "~%  Armatures longitudinales :~%")
  (format t "    - Nombre de barres : ~a~%" (poteau-nb-barres poteau))
  (format t "    - Diamètre : Ø~a mm~%" (floor (* (poteau-diametre-principal poteau) 1000)))
  (format t "~%  Armatures transversales (Spirales) :~%")
  (format t "    - Diamètre : Ø~a mm~%" (floor (* (poteau-diametre-transversal poteau) 1000)))
  (format t "    - Espacement : ~a cm~%" (floor (* (poteau-espacement-spirales poteau) 100)))
  (format t "~%  Enrobage : ~a cm~%" (floor (* (poteau-enrobage poteau) 100)))
  (format t "============================================================~%~%")
  
  ;; Afficher les positions des barres
  (let ((positions (calculer-positions-barres poteau)))
    (format t "Positions des barres longitudinales :~%")
    (dotimes (i (length positions))
      (let ((pos (nth i positions)))
        (format t "  Barre ~a : x=~,3f m, y=~,3f m~%" (1+ i) (car pos) (cdr pos))))))

;;;; Fonction pour créer et générer le dessin facilement
(defun creer-et-dessiner-poteau (&key (hauteur 4.0) (largeur 0.5) (profondeur 0.5)
                                       (nb-barres 12) (diametre-principal 0.020)
                                       (diametre-transversal 0.010) (espacement-spirales 0.12)
                                       (enrobage 0.04) (nom-fichier "ferraillage_poteau.svg"))
  "Crée un poteau avec les paramètres donnés et génère son dessin"
  (let ((poteau (make-poteau :hauteur hauteur
                             :largeur largeur
                             :profondeur profondeur
                             :nb-barres nb-barres
                             :diametre-principal diametre-principal
                             :diametre-transversal diametre-transversal
                             :espacement-spirales espacement-spirales
                             :enrobage enrobage)))
    (generer-dessin-svg poteau nom-fichier)))

;;;; ============================================================
;;;; Exemple d'utilisation
;;;; ============================================================

;; Créer un poteau avec paramètres personnalisés
(defun exemple-principal ()
  "Exemple principal d'utilisation du bloc dynamique poteau"
  (format t "~%")
  (format t "========================================~%")
  (format t "GÉNÉRATION DU FERRAILLAGE DYNAMIQUE D'UN POTEAU~%")
  (format t "========================================~%~%")
  
  (creer-et-dessiner-poteau :hauteur 4.0
                            :largeur 0.5
                            :profondeur 0.5
                            :nb-barres 12
                            :diametre-principal 0.020
                            :diametre-transversal 0.010
                            :espacement-spirales 0.12
                            :enrobage 0.04
                            :nom-fichier "ferraillage_poteau.svg"))

;; Décommenter pour exécuter :
;; (exemple-principal)
