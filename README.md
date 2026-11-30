# Fight Invaders 3D

**Version 1.2.0** · Un jeu d'arcade rétro en 3D, dans **un seul fichier HTML**, 100 % hors ligne.

Fight Invaders 3D revisite le classique *Space Invaders* avec une esthétique synthwave néon :
rendu 3D procédural, musique chiptune et effets sonores synthétisés à la volée — sans aucune
requête réseau, sans serveur, sans compte.

**Jouer en ligne** — [kerneldesign.net/ressources/fightInvaders3D](https://kerneldesign.net/ressources/fightInvaders3D/)

La même page, hébergée sur le web : rien à installer, la partie se lance dans l'onglet et le jeu
n'émet aucune requête une fois chargé.

![Fight Invaders 3D — le niveau 6 et son boss crab](screenshots/gameplay.png)

*Le niveau 6 et son boss, dans l'application Electron.*

## Télécharger

**En ligne (toutes plateformes)** — [kerneldesign.net/ressources/fightInvaders3D](https://kerneldesign.net/ressources/fightInvaders3D/)

Aucun fichier à télécharger : le jeu tourne directement dans le navigateur, sur ordinateur comme
sur téléphone.

**Application de bureau (Linux x86_64)** — [dernière release](https://github.com/GitKernelDesign/FightInvaders3D/releases/latest)

AppImage autonome : Electron et Chromium sont embarqués, rien à installer sur la machine.

```bash
chmod +x FightInvaders3D-1.2.0-x86_64.AppImage
./FightInvaders3D-1.2.0-x86_64.AppImage
```

Sur une distribution sans `libfuse2` (Ubuntu 22.04 et suivants) :

```bash
APPIMAGE_EXTRACT_AND_RUN=1 ./FightInvaders3D-1.2.0-x86_64.AppImage
```

**Dans le navigateur, sans réseau** — ouvrir le fichier `index.html` dans un navigateur moderne
(Chrome, Firefox, Edge, Safari), en double-cliquant dessus ou via `file://`.

## Fonctionnalités

- **Un seul fichier** : tout est embarqué (moteur 3D, police, icône, sons). Aucun asset externe.
- **Aucune requête réseau** : la page est verrouillée par une CSP stricte
  (`default-src 'none'`, `connect-src 'none'`), seules les ressources `data:` internes sont autorisées.
- **3D procédurale** : géométrie et animations générées au chargement, pas de modèle ni de texture.
- **Ciel vivant** : étoiles, nébuleuses et soleil à bandes, plus — **sur les niveaux nocturnes
  seulement** — des **nuages rectangulaires translucides** qui dérivent lentement, se superposent et
  passent devant la lune.
- **Audio synthétisé** : musique chiptune et SFX générés par la Web Audio API.
- **12 niveaux** : un **boss** au niveau 6, des niveaux *rush* du 7 au 11, un **boss final** au niveau 12.
- **Nuit sur les niveaux 7 à 12** : la **lune prend exactement la place du soleil** — même point
  d'ancrage, même diamètre, même moitié basse qui passe derrière la grille et se lit comme un
  reflet. Disque pâle criblé de cratères, halo froid, et **le bas à peine entaillé de fines bandes
  horizontales** comme les stries du soleil — la calotte du disque reste entière, la brume ne fait
  que l'effleurer. Toute l'ambiance s'assombrit : fond plus profond,
  lumières et grille atténuées, nébuleuses presque éteintes, et les nuages n'apparaissent qu'ici.
  Les vagues classiques (1 à 6) gardent leur coucher de soleil et leur ciel dégagé.
- **Tableau des scores local** (top 5) conservé dans le `localStorage`.
- **Responsive** : clavier sur ordinateur ; sur mobile, glissement du doigt, bouton `FIRE` et
  **bouton pause** en bas à gauche de l'écran.
- **Caméra adaptée à l'écran** : sur un téléphone en portrait, le cadrage garde la mise en page du
  bureau — vaisseau en bas de l'écran, flotte juste au-dessus, ciel et soleil en haut. Le champ de
  vision s'ouvre au lieu de faire reculer la caméra, et la caméra est **abaissée à éloignement
  constant** : on regarde le terrain plus rasant, sans rien rogner et sans changer l'échelle du jeu.
  Les secousses (impacts, explosions) ont la même amplitude à l'écran que sur ordinateur.
- **Brouillard orienté** : sa distance suit le cadrage — **repoussé d'environ 20 %** sur un écran
  large (bureau, paysage), **avancé de 15 %** sur portrait et tablette, pour que les rangées
  lointaines se fondent de la même façon dans les deux cas.
- **Application de bureau** : AppImage Electron, icône applicative et `F11` pour le plein écran.

## Contrôles

| Action | Clavier | Tactile |
| --- | --- | --- |
| Déplacer | `←` `→` ou `A` `D` | glisser le doigt horizontalement |
| Tirer | `Espace` | bouton `FIRE` |
| Pause | `P` | bouton pause, en bas à gauche |
| Reprendre | `P` | toucher l'écran |
| Recommencer | `R` | — |
| Son on/off | `M` | bouton `♪` |
| Abandonner la partie (en pause) | `Échap` | bouton `MAIN MENU` |
| Plein écran (application de bureau) | `F11` | — |

## Structure du dépôt

```
index.html            # le jeu complet (moteur 3D, audio, UI)
fightInvaders3D.svg   # icône du jeu (source du favicon embarqué)
screenshots/          # captures utilisées dans ce README
LICENSE               # GNU GPL v3.0
README.md
```

## Version

`1.2.0` — un cycle consacré au cadrage et au ciel. **Mobile et tablette** : la caméra reprend la
mise en page du bureau (vaisseau en bas, flotte juste au-dessus, plus de champ mort), s'abaisse à
éloignement constant sur écran haut et garde la même amplitude de secousse à l'écran ; le
**brouillard suit l'orientation** (+20 % sur écran large, −15 % sur portrait et tablette).
**Ciel** : nuages rectangulaires translucides qui dérivent, et **nuit sur les niveaux 7 à 12** —
la lune prend exactement la place et la taille du soleil, le bas du disque à peine entaillé de
fines bandes, l'ambiance assombrie ; les nuages ne se lèvent que là. Les vagues 1 à 6 gardent leur
coucher de soleil et leur ciel dégagé. La version est aussi déclarée dans `index.html`
(`<meta name="version" content="1.2.0" />`) et affichée sur l'écran titre.

Version précédente — `1.1.1` : bouton pause tactile, correctif du bouton `FIRE` après une reprise,
annonce des vies gagnées sur sa propre ligne, titres de menu qui ne débordent plus sur petit écran,
première distribution sous forme d'AppImage.

## Crédits

- **three.js r128** — MIT, embarqué dans `index.html`.
- **Press Start 2P** — SIL Open Font License 1.1, police embarquée en `data:` URI.
- **Electron** — MIT, embarqué dans l'AppImage de bureau.

## Licence

Copyright (C) 2026 GitKernelDesign.

Ce programme est un logiciel libre : vous pouvez le redistribuer et/ou le modifier selon les
termes de la **GNU General Public License** telle que publiée par la Free Software Foundation,
version 3 de la licence ou (à votre choix) toute version ultérieure.

Ce programme est distribué dans l'espoir qu'il sera utile, mais **SANS AUCUNE GARANTIE**, sans
même la garantie implicite de QUALITÉ MARCHANDE ou d'ADÉQUATION À UN USAGE PARTICULIER.
Voir le texte complet dans [LICENSE](LICENSE).

Licence : [GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.html).
