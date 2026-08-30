import matplotlib.pyplot as plt
import matplotlib.patches as patches
import numpy as np

# ============== CLASSE POUR BLOC DYNAMIQUE POTEAU ==============
class BlocDynamiquePoteau:
    """Classe pour générer dynamiquement le ferraillage d'un poteau en béton armé"""
    
    def __init__(self, hauteur=3.0, largeur=0.4, profondeur=0.4, 
                 nb_barres=8, diametre_principal=0.020, diametre_transversal=0.010,
                 espacement_spirales=0.15, enrobage=0.04):
        """
        Initialise les paramètres du poteau
        :param hauteur: hauteur du poteau (m)
        :param largeur: largeur du poteau (m)
        :param profondeur: profondeur du poteau (m)
        :param nb_barres: nombre de barres principales (minimum 4)
        :param diametre_principal: diamètre des armatures longitudinales (m)
        :param diametre_transversal: diamètre des spires/cadres (m)
        :param espacement_spirales: espacement entre les spires (m)
        :param enrobage: enrobage des armatures (m)
        """
        self.hauteur = hauteur
        self.largeur = largeur
        self.profondeur = profondeur
        self.nb_barres = max(4, nb_barres)  # Minimum 4 barres
        self.diametre_principal = diametre_principal
        self.diametre_transversal = diametre_transversal
        self.espacement_spirales = espacement_spirales
        self.enrobage = enrobage
    
    def calculer_positions_barres(self):
        """Calcule les positions des barres longitudinales sur le périmètre"""
        positions = []
        angle_increment = 2 * np.pi / self.nb_barres
        
        for i in range(self.nb_barres):
            angle = i * angle_increment
            # Rayon du cercle inscrit
            rayon = min(self.largeur, self.profondeur) / 2 - self.enrobage
            x = rayon * np.cos(angle) + self.largeur / 2
            y = rayon * np.sin(angle) + self.profondeur / 2
            positions.append((x, y))
        
        return positions
    
    def dessiner_elevation(self, ax):
        """Dessine l'élévation du poteau avec armatures longitudinales et spires"""
        ax.set_xlim(-0.3, self.largeur + 0.3)
        ax.set_ylim(-0.2, self.hauteur + 0.2)
        ax.set_aspect('equal')
        ax.set_title('Ferraillage du Poteau - Élévation', fontsize=14, fontweight='bold')
        ax.set_xlabel('Largeur (m)')
        ax.set_ylabel('Hauteur (m)')
        
        # Contour du poteau
        rect_poteau = patches.Rectangle((0, 0), self.largeur, self.hauteur,
                                       linewidth=2, edgecolor='black', 
                                       facecolor='lightgray', alpha=0.3)
        ax.add_patch(rect_poteau)
        
        # Barres longitudinales
        nb_barres_facade = max(2, self.nb_barres // 2)
        espacement_barres = self.largeur / (nb_barres_facade + 1)
        
        for i in range(1, nb_barres_facade + 1):
            x_pos = i * espacement_barres
            # Barre avant
            ax.plot([x_pos, x_pos], [0, self.hauteur], 'b-', linewidth=3)
            circle_bas = patches.Circle((x_pos, 0), self.diametre_principal/2, 
                                       fill=True, color='blue', alpha=0.7)
            circle_haut = patches.Circle((x_pos, self.hauteur), self.diametre_principal/2,
                                        fill=True, color='blue', alpha=0.7)
            ax.add_patch(circle_bas)
            ax.add_patch(circle_haut)
        
        # Spires (armatures transversales circulaires)
        nb_spires = int(self.hauteur / self.espacement_spirales)
        for j in range(nb_spires + 1):
            z_pos = j * self.espacement_spirales
            if z_pos <= self.hauteur:
                # Représentation 2D d'une spirale
                rectangle = patches.Rectangle((self.enrobage, z_pos - 0.01), 
                                            self.largeur - 2*self.enrobage, 0.02,
                                            linewidth=1, edgecolor='green', 
                                            facecolor='lightgreen', alpha=0.5)
                ax.add_patch(rectangle)
        
        ax.legend(['Armatures longitudinales', 'Spires'], loc='upper right')
        ax.grid(True, alpha=0.3)
    
    def dessiner_coupe_transversale(self, ax):
        """Dessine la coupe transversale du poteau"""
        ax.set_xlim(-0.3, self.largeur + 0.3)
        ax.set_ylim(-0.3, self.profondeur + 0.3)
        ax.set_aspect('equal')
        ax.set_title('Ferraillage du Poteau - Coupe Transversale', fontsize=14, fontweight='bold')
        ax.set_xlabel('Largeur (m)')
        ax.set_ylabel('Profondeur (m)')
        
        # Contour du poteau
        rect_poteau = patches.Rectangle((0, 0), self.largeur, self.profondeur,
                                       linewidth=2, edgecolor='black',
                                       facecolor='lightgray', alpha=0.3)
        ax.add_patch(rect_poteau)
        
        # Barres longitudinales
        positions = self.calculer_positions_barres()
        for i, (x, y) in enumerate(positions):
            circle = patches.Circle((x, y), self.diametre_principal/2,
                                   fill=True, edgecolor='blue', 
                                   facecolor='lightblue', linewidth=2)
            ax.add_patch(circle)
            ax.text(x, y, f'Ø{int(self.diametre_principal*1000)}',
                   ha='center', va='center', fontsize=8)
        
        # Spirale (représentation en coupe)
        cercle_spirale = patches.Circle((self.largeur/2, self.profondeur/2),
                                       min(self.largeur, self.profondeur)/2 - self.enrobage,
                                       fill=False, edgecolor='green', 
                                       linewidth=2, linestyle='--', label='Spirale')
        ax.add_patch(cercle_spirale)
        
        ax.legend([f'{self.nb_barres} barres Ø{int(self.diametre_principal*1000)}',
                  f'Spirale Ø{int(self.diametre_transversal*1000)}'],
                 loc='upper right')
        ax.grid(True, alpha=0.3)
    
    def afficher_recapitulatif(self):
        """Affiche un résumé du ferraillage du poteau"""
        print("\n" + "="*60)
        print("RÉCAPITULATIF DU FERRAILLAGE DU POTEAU")
        print("="*60)
        print(f"  Dimensions du poteau :")
        print(f"    - Hauteur : {self.hauteur} m")
        print(f"    - Largeur : {self.largeur} m")
        print(f"    - Profondeur : {self.profondeur} m")
        print(f"\n  Armatures longitudinales :")
        print(f"    - Nombre de barres : {self.nb_barres}")
        print(f"    - Diamètre : Ø{int(self.diametre_principal*1000)} mm")
        print(f"\n  Armatures transversales (Spirales) :")
        print(f"    - Diamètre : Ø{int(self.diametre_transversal*1000)} mm")
        print(f"    - Espacement : {int(self.espacement_spirales*100)} cm")
        print(f"\n  Enrobage : {int(self.enrobage*100)} cm")
        print("="*60 + "\n")
    
    def generer_dessin(self, nom_fichier='ferraillage_poteau.png'):
        """Génère et sauvegarde le dessin complet du poteau"""
        fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(14, 6))
        
        self.dessiner_elevation(ax1)
        self.dessiner_coupe_transversale(ax2)
        
        plt.tight_layout()
        plt.savefig(nom_fichier, dpi=300, bbox_inches='tight')
        print(f"✓ Dessin du ferraillage sauvegardé en '{nom_fichier}'")
        plt.show()
        
        self.afficher_recapitulatif()

# ============== PARAMÈTRES DE LA POUTRE ==============
longueur_poutre = 6  # en mètres
hauteur_poutre = 0.5  # en mètres
largeur_poutre = 0.3  # en mètres

# Paramètres du ferraillage
diametre_principal = 0.016  # 16 mm en mètres
diametre_transversal = 0.008  # 8 mm en mètres
espacement_cadres = 0.15  # 15 cm en mètres
enrobage = 0.04  # 4 cm d'enrobage

# Création de la figure
fig, (ax1, ax2) = plt.subplots(2, 1, figsize=(14, 8))

# ============== COUPE LONGITUDINALE (Vue de face) ==============
ax1.set_xlim(-0.5, longueur_poutre + 0.5)
ax1.set_ylim(-0.3, hauteur_poutre + 0.3)
ax1.set_aspect('equal')
ax1.set_title('Ferraillage d\'une Poutre - Coupe Longitudinale', fontsize=14, fontweight='bold')
ax1.set_xlabel('Longueur (m)')
ax1.set_ylabel('Hauteur (m)')

# Dessin du contour de la poutre
rect_poutre = patches.Rectangle((0, 0), longueur_poutre, hauteur_poutre, 
                                 linewidth=2, edgecolor='black', facecolor='lightgray', alpha=0.3)
ax1.add_patch(rect_poutre)

# Armatures principales (longitudinales) - 3 barres en haut et 3 en bas
nb_barres = 3
espacement_barres = largeur_poutre / (nb_barres + 1)

# Barres inférieures (tension)
for i in range(1, nb_barres + 1):
    x_pos = np.linspace(0, longueur_poutre, 100)
    y_pos = enrobage + diametre_principal/2
    ax1.plot(x_pos, np.full_like(x_pos, y_pos), 'b-', linewidth=3, label='Armature inférieure' if i == 1 else '')
    # Points de début et fin
    circle = patches.Circle((0, y_pos), diametre_principal/2, fill=True, color='blue', alpha=0.7)
    ax1.add_patch(circle)
    circle = patches.Circle((longueur_poutre, y_pos), diametre_principal/2, fill=True, color='blue', alpha=0.7)
    ax1.add_patch(circle)

# Barres supérieures (compression)
for i in range(1, nb_barres + 1):
    x_pos = np.linspace(0, longueur_poutre, 100)
    y_pos = hauteur_poutre - enrobage - diametre_principal/2
    ax1.plot(x_pos, np.full_like(x_pos, y_pos), 'r-', linewidth=3, label='Armature supérieure' if i == 1 else '')
    # Points de début et fin
    circle = patches.Circle((0, y_pos), diametre_principal/2, fill=True, color='red', alpha=0.7)
    ax1.add_patch(circle)
    circle = patches.Circle((longueur_poutre, y_pos), diametre_principal/2, fill=True, color='red', alpha=0.7)
    ax1.add_patch(circle)

ax1.legend(loc='upper right')
ax1.grid(True, alpha=0.3)

# ============== COUPE TRANSVERSALE (Vu de haut) ==============
ax2.set_xlim(-0.2, longueur_poutre + 0.2)
ax2.set_ylim(-0.2, hauteur_poutre + 0.2)
ax2.set_aspect('equal')
ax2.set_title('Ferraillage d\'une Poutre - Coupe Transversale (Cadres)', fontsize=14, fontweight='bold')
ax2.set_xlabel('Longueur (m)')
ax2.set_ylabel('Hauteur (m)')

# Dessin du contour de la poutre
rect_poutre2 = patches.Rectangle((0, 0), longueur_poutre, hauteur_poutre, 
                                  linewidth=2, edgecolor='black', facecolor='lightgray', alpha=0.3)
ax2.add_patch(rect_poutre2)

# Armatures principales en coupe transversale
# Barres inférieures
for i in range(1, nb_barres + 1):
    y_pos = enrobage + diametre_principal/2
    circle = patches.Circle((i * espacement_barres, y_pos), diametre_principal/2, 
                           fill=True, edgecolor='blue', facecolor='lightblue', linewidth=2)
    ax2.add_patch(circle)
    ax2.text(i * espacement_barres, y_pos, f'Ø{int(diametre_principal*1000)}', 
            ha='center', va='center', fontsize=9)

# Barres supérieures
for i in range(1, nb_barres + 1):
    y_pos = hauteur_poutre - enrobage - diametre_principal/2
    circle = patches.Circle((i * espacement_barres, y_pos), diametre_principal/2, 
                           fill=True, edgecolor='red', facecolor='lightcoral', linewidth=2)
    ax2.add_patch(circle)
    ax2.text(i * espacement_barres, y_pos, f'Ø{int(diametre_principal*1000)}', 
            ha='center', va='center', fontsize=9)

# Cadres (armatures transversales)
nb_cadres = int(longueur_poutre / espacement_cadres)
for i in range(nb_cadres + 1):
    x_cadre = i * espacement_cadres
    
    # Dessin du cadre fermé
    cadre_points = [
        [x_cadre - 0.02, enrobage],
        [x_cadre - 0.02, hauteur_poutre - enrobage],
        [x_cadre + 0.02, hauteur_poutre - enrobage],
        [x_cadre + 0.02, enrobage],
        [x_cadre - 0.02, enrobage]
    ]
    cadre_points = np.array(cadre_points)
    ax2.plot(cadre_points[:, 0], cadre_points[:, 1], 'g-', linewidth=1.5, alpha=0.6)

ax2.legend(['Cadre Ø' + str(int(diametre_transversal*1000)) + ' tous les ' + str(int(espacement_cadres*100)) + 'cm'], 
          loc='upper right')
ax2.grid(True, alpha=0.3)

plt.tight_layout()
plt.savefig('ferraillage_poutre.png', dpi=300, bbox_inches='tight')
plt.show()

print("✓ Dessin du ferraillage sauvegardé en 'ferraillage_poutre.png'")
print("\nRécapitulatif du ferraillage :")
print(f"  - Longueur de la poutre : {longueur_poutre} m")
print(f"  - Hauteur de la poutre : {hauteur_poutre} m")
print(f"  - Armatures principales : {nb_barres} barres Ø{int(diametre_principal*1000)} (haut et bas)")
print(f"  - Cadres de confinement : Ø{int(diametre_transversal*1000)} tous les {int(espacement_cadres*100)} cm")
print(f"  - Enrobage : {int(enrobage*100)} cm")

# ============== EXEMPLE D'UTILISATION DU BLOC DYNAMIQUE POTEAU ==============
print("\n\n" + "="*60)
print("GÉNÉRATION DU FERRAILLAGE DYNAMIQUE D'UN POTEAU")
print("="*60)

# Création d'un poteau dynamique avec paramètres personnalisés
poteau = BlocDynamiquePoteau(
    hauteur=4.0,              # Hauteur du poteau (m)
    largeur=0.5,              # Largeur (m)
    profondeur=0.5,           # Profondeur (m)
    nb_barres=12,             # Nombre de barres longitudinales
    diametre_principal=0.020, # 20 mm
    diametre_transversal=0.010, # 10 mm
    espacement_spirales=0.12, # 12 cm d'espacement
    enrobage=0.04             # 4 cm d'enrobage
)

# Génération du dessin
poteau.generer_dessin('ferraillage_poteau.png')
