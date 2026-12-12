# Fight Invaders 3D

**Version 1.3.0** · Un jeu d'arcade rétro en 3D, dans **un seul fichier HTML**, 100 % hors ligne.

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

**Application de bureau** — [dernière release](https://github.com/GitKernelDesign/FightInvaders3D/releases/latest)

Electron et Chromium sont embarqués dans chaque paquet : rien à installer côté machine, aucune
dépendance externe. Trois paquets sont publiés à chaque version.

| Plateforme | Fichier | Format |
| --- | --- | --- |
| Linux x86_64 | `FightInvaders3D-1.3.0-x86_64.AppImage` | AppImage autonome |
| Windows x64 | `FightInvaders3D-1.3.0-Setup.exe` | installeur (menu Démarrer, raccourci bureau) |
| Windows x64 | `FightInvaders3D-1.3.0-Portable.exe` | exécutable portable, sans installation |

**Linux**

```bash
chmod +x FightInvaders3D-1.3.0-x86_64.AppImage
./FightInvaders3D-1.3.0-x86_64.AppImage
```

Sur une distribution sans `libfuse2` (Ubuntu 22.04 et suivants) :

```bash
APPIMAGE_EXTRACT_AND_RUN=1 ./FightInvaders3D-1.3.0-x86_64.AppImage
```

**Windows** — double-cliquer sur `FightInvaders3D-1.3.0-Setup.exe` pour installer le jeu (le
désinstalleur est fourni, l'installation ne demande pas de droits administrateur), ou lancer
`FightInvaders3D-1.3.0-Portable.exe` directement, sans rien installer.

Les exécutables ne sont pas signés : au premier lancement, SmartScreen peut afficher un
avertissement et demander une confirmation.

**Dans le navigateur, sans réseau** — ouvrir le fichier `index.html` dans un navigateur moderne
(Chrome, Firefox, Edge, Safari), en double-cliquant dessus ou via `file://`.

## Fonctionnalités

- **Un seul fichier** : tout est embarqué (moteur 3D, police, icône, sons). Aucun asset externe.
- **Aucune requête réseau** : la page est verrouillée par une CSP stricte
  (`default-src 'none'`, `connect-src 'none'`), seules les ressources `data:` internes sont autorisées.
- **3D procédurale** : géométrie et animations générées au chargement, pas de modèle ni de texture.
- **18 niveaux** en trois actes : les vagues classiques **1 à 5**, un **boss** au niveau 6, les
  niveaux *rush* **7 à 11**, le **boss final** au niveau 12, puis cinq **vagues breakout**
  **13 à 17** et la **Forteresse Crabe** au niveau 18.
- **Vagues breakout (13 à 17)** : la flotte disparaît, le vaisseau cède la place à un **drone** qui
  reste sur sa ligne et sert de **palette** ; la seule arme est une **bille d'énergie** qu'il lance.
  Le décor est un **mur de briques flottant** — motif plein, damier ou pyramide, points de vie par
  rangée, vitesse croissante — bordé de **deux parois d'énergie** qui s'illuminent à chaque rebond,
  avec un **crabe posté derrière le mur** qui harcèle le joueur de tirs.
  Le mur s'allège à mesure qu'on le casse, et la vague est gagnée quand la dernière brique tombe.
- **La Forteresse Crabe (niveau 18)** : même arène, mais le mur **est l'armure d'un boss**, en deux
  cours superposées. Casser la cours basse fait descendre la haute ; la vague se gagne sur le crabe,
  pas sur la dernière brique.
- **Ciel vivant** : étoiles, nébuleuses et soleil à bandes, plus — **sur les niveaux nocturnes
  seulement** — des **nuages rectangulaires translucides** qui dérivent lentement, se superposent et
  passent devant la lune.
- **Nuit sur les niveaux 7 à 12** : la **lune prend exactement la place du soleil** — même point
  d'ancrage, même diamètre, même moitié basse qui passe derrière la grille et se lit comme un
  reflet. Disque pâle criblé de cratères, halo froid, et **le bas à peine entaillé de fines bandes
  horizontales** comme les stries du soleil — la calotte du disque reste entière, la brume ne fait
  que l'effleurer. Toute l'ambiance s'assombrit : fond plus profond,
  lumières et grille atténuées, nébuleuses presque éteintes, et les nuages n'apparaissent qu'ici.
- **La Terre sur les vagues breakout (13 à 18)** : le ciel redevient celui du jour, et **la Terre
  prend la place du soleil** — même point d'ancrage, même disque, océans, côtes et continents
  dessinés procéduralement, calottes de glace, et **les mêmes stries rétro** que le soleil sur la
  moitié basse. Les vagues 1 à 6 gardent leur coucher de soleil et leur ciel dégagé.
- **Victoire en apothéose** : quand la Forteresse tombe, le panneau de score s'efface, un **feu
  d'artifice** envahit le ciel, puis le tableau des scores revient avec le code secret.
- **Audio synthétisé** : musique chiptune et SFX générés par la Web Audio API.
- **Tableau des scores local** (top 5) conservé dans le `localStorage`.
- **Responsive** : clavier sur ordinateur ; sur mobile, glissement du doigt, bouton `FIRE`
  (ou `LAUNCH` en breakout) et **bouton pause** en bas à gauche de l'écran.
- **Caméra adaptée à l'écran** : sur un téléphone en portrait, le cadrage garde la mise en page du
  bureau — vaisseau en bas de l'écran, flotte juste au-dessus, ciel et soleil en haut. Le champ de
  vision s'ouvre au lieu de faire reculer la caméra, et la caméra est **abaissée à éloignement
  constant** : on regarde le terrain plus rasant, sans rien rogner et sans changer l'échelle du jeu.
  Les secousses (impacts, explosions) ont la même amplitude à l'écran que sur ordinateur.
- **Brouillard orienté** : sa distance suit le cadrage — **repoussé d'environ 20 %** sur un écran
  large (bureau, paysage), **avancé de 15 %** sur portrait et tablette, pour que les rangées
  lointaines se fondent de la même façon dans les deux cas.
- **Application de bureau** : Electron, icône applicative, `F11` pour le plein écran, une seule
  instance à la fois.

## Contrôles

| Action | Clavier | Tactile |
| --- | --- | --- |
| Déplacer | `←` `→` ou `A` `D` | glisser le doigt horizontalement |
| Tirer (vagues 1 à 12) | `Espace` | bouton `FIRE` |
| Lancer la bille (vagues 13 à 18) | `Espace` | bouton `LAUNCH` |
| Pause | `P` | bouton pause, en bas à gauche |
| Reprendre | `P` | toucher l'écran |
| Recommencer | `R` | — |
| Son on/off | `M` | bouton `♪` |
| Abandonner la partie (en pause) | `Échap` | bouton `MAIN MENU` |
| Plein écran (application de bureau) | `F11` | — |

Sur les vagues breakout, le drone reste sur sa ligne : `←` `→` déplacent la palette, `Espace`
lance la bille. La bille revient d'elle-même sur la palette ; si elle passe dessous, une vie est
perdue et elle repart collée à la palette.

## Code secret

Le jeu cache **un code secret de cinq lettres**. Il ouvre un **choix du niveau de départ**, de 1 à
18.

Le code n'est pas donné au hasard : il est **remis au joueur à la fin d'une partie gagnée**, puis
rappelé sur l'écran titre. Une porte discrète de l'écran titre — un petit sprite de pixel art —
ouvre le panneau où il se saisit, lettre par lettre, au clavier comme au doigt. Le taper directement
sur l'écran titre fonctionne aussi.

Le code lui-même n'est écrit nulle part dans ce dépôt : il se découvre en jouant.

## Construire l'application

Les paquets de bureau sont produits par **electron-builder** à partir du `index.html` du dépôt.

```bash
npm install        # Electron + electron-builder
npm run dist       # AppImage Linux + Windows Portable + Setup
npm run dist:linux # AppImage seulement
npm run dist:win   # Windows Portable + Setup seulement
```

Les fichiers arrivent dans `dist/`, nommés d'après la version déclarée dans `index.html`
(`<meta name="version">`) et dans `package.json`. La construction des cibles Windows depuis Linux
demande `wine` (electron-builder s'en sert pour l'icône et les métadonnées de l'exécutable).

Le dépôt ne contient aucun binaire : l'icône applicative est stockée en base64 dans
`build/icon.b64`, et chaque script d'empaquetage la reconstruit en `build/icon.png` avant de
lancer electron-builder (`npm run icon`).

## Structure du dépôt

```
index.html            # le jeu complet (moteur 3D, audio, UI)
electron/main.js      # la fenêtre Electron (Linux et Windows)
electron-builder.yml  # cibles de paquet : AppImage, portable, setup
package.json          # version, scripts de construction, Electron
build/icon.b64        # icône applicative 512x512, en base64
scripts/make-icon.js  # reconstruit build/icon.png avant l'empaquetage
fightInvaders3D.svg   # icône du jeu (source du favicon embarqué)
screenshots/          # captures utilisées dans ce README
LICENSE               # GNU GPL v3.0
README.md
```

## Version

`1.3.0` — un cycle consacré à la fin du jeu et à ses secrets. Le parcours passe de 12 à
**18 niveaux** : aux cinq **vagues breakout** (13 à 17) s'ajoute la **Forteresse Crabe** (18), une
arène où le mur de briques est l'armure du boss. Les vagues 13 à 18 troquent le soleil contre **la
Terre**, au même point d'ancrage et au même diamètre, et le vaisseau contre un **drone palette** qui
ne tire plus qu'une **bille d'énergie**. La victoire se joue maintenant en deux temps : les
**feux d'artifice** d'abord, le panneau de score ensuite. Et le jeu se dote d'un **code secret**,
une porte pixel art sur l'écran titre, un panneau de saisie à cinq cases qui suit le clavier du
téléphone, et un **choix du niveau de départ** une fois le code trouvé. La version est aussi
déclarée dans `index.html` (`<meta name="version" content="1.3.0" />`) et affichée sur l'écran
titre.

Version précédente — `1.2.0` : cadrage mobile et tablette, brouillard orienté, nuages translucides,
nuit et lune sur les niveaux 7 à 12. `1.1.1` : bouton pause tactile, correctif du bouton `FIRE`
après une reprise, annonce des vies gagnées sur sa propre ligne, titres de menu qui ne débordent
plus sur petit écran, première distribution sous forme d'AppImage.

## Crédits

- **three.js r128** — MIT, embarqué dans `index.html`.
- **Press Start 2P** — SIL Open Font License 1.1, police embarquée en `data:` URI.
- **Electron** — MIT, embarqué dans les paquets de bureau.
- **electron-builder** — MIT, outil de fabrication des paquets.

## Licence

Copyright (C) 2026 GitKernelDesign.

Ce programme est un logiciel libre : vous pouvez le redistribuer et/ou le modifier selon les
termes de la **GNU General Public License** telle que publiée par la Free Software Foundation,
version 3 de la licence ou (à votre choix) toute version ultérieure.

Ce programme est distribué dans l'espoir qu'il sera utile, mais **SANS AUCUNE GARANTIE**, sans
même la garantie implicite de QUALITÉ MARCHANDE ou d'ADÉQUATION À UN USAGE PARTICULIER.
Voir le texte complet dans [LICENSE](LICENSE).

Licence : [GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.html).
