import matplotlib.pyplot as plt
import matplotlib.patches as patches
import numpy as np

# Paramètres de la poutre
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
