# Fight Invaders 3D

<a id="en"></a>
## English

> **English** · [Français](#français)

**Version 1.5.0** · A retro 3D arcade game in **a single HTML file**, 100% offline.

Fight Invaders 3D revisits the *Space Invaders* classic with a neon synthwave look: procedural 3D
rendering, chiptune music and sound effects synthesised on the fly — no network request, no server,
no account.

**Play online** — [kerneldesign.net/ressources/fightInvaders3D](https://kerneldesign.net/ressources/fightInvaders3D/)

The same page, hosted on the web: nothing to install, the game starts in the tab and makes no
request once loaded.

![Fight Invaders 3D — wave 1 and its lightwave range](screenshots/gameplay.png)

*Wave 1 and its lightwave range, in the Electron app.*

### Download

**Online (every platform)** — [kerneldesign.net/ressources/fightInvaders3D](https://kerneldesign.net/ressources/fightInvaders3D/)

No file to download: the game runs directly in the browser, on desktop as well as on a phone.

**Desktop app** — [latest release](https://github.com/GitKernelDesign/FightInvaders3D/releases/latest)

Electron and Chromium are bundled in every package: nothing to install on the machine, no external
dependency. Three packages are published with each version.

| Platform | File | Format |
| --- | --- | --- |
| Linux x86_64 | `FightInvaders3D-1.5.0-x86_64.AppImage` | self-contained AppImage |
| Windows x64 | `FightInvaders3D-1.5.0-Setup.exe` | installer (Start menu, desktop shortcut) |
| Windows x64 | `FightInvaders3D-1.5.0-Portable.exe` | portable executable, no installation |

**Linux**

```bash
chmod +x FightInvaders3D-1.5.0-x86_64.AppImage
./FightInvaders3D-1.5.0-x86_64.AppImage
```

On a distribution without `libfuse2` (Ubuntu 22.04 and later):

```bash
APPIMAGE_EXTRACT_AND_RUN=1 ./FightInvaders3D-1.5.0-x86_64.AppImage
```

**Windows** — double-click `FightInvaders3D-1.5.0-Setup.exe` to install the game (an uninstaller is
included, and installing needs no administrator rights), or run
`FightInvaders3D-1.5.0-Portable.exe` straight away, without installing anything.

The executables are not signed: on first launch, SmartScreen may show a warning and ask for a
confirmation.

**In the browser, without a network** — open the `index.html` file in a modern browser (Chrome,
Firefox, Edge, Safari), by double-clicking it or through `file://`.

### Features

- **A single file**: everything is embedded (3D engine, typeface, icon, sounds). No external asset.
- **No network request**: the page is locked down by a strict CSP
  (`default-src 'none'`, `connect-src 'none'`); only internal `data:` resources are allowed.
- **Procedural 3D**: geometry and animations generated on load, no model and no texture.
- **18 levels** in three acts: the classic waves **1 to 5**, a **boss** on level 6, the *rush*
  levels **7 to 11**, the **final boss** on level 12, then five **breakout waves** **13 to 17** and
  the **Crab Fortress** on level 18.
- **Two modes on the title screen**: **ARCADE** — the run as it has always been, eighteen waves,
  two bosses and the Fortress, scored from the first crab to the last, with the sky, the range and
  the local top 5. **TRAINING** (`TRAINING` button, or `2`) — an endless gallery: every wave is
  **drawn at random** from levels **2 to 5, 8 to 11 and 14 to 17** (no boss, no level 1, 7 or 13),
  and the next one opens as soon as the current one is cleared, **for as long as the player
  survives**. Nothing is scored there: no `SCORE`, no `BEST`, no record filed, and the end panel
  counts the **waves cleared** instead of a rank. The room is **bare** — no sun, no moon, no stars,
  no clouds, no Earth, no mountains. Its only scenery is the grid, and the grid is a **corner**: the
  floor keeps the arcade's cells and runs back to a crease, where the very same grid turns **ninety
  degrees up** and becomes the wall the field plays against — one surface folded, the columns of the
  wall lining up with the floor's across the fold. The HUD reads `WAVE` instead of `LEVEL`.
- **LEVELS, the shortcuts won from the bosses**: the title screen grows a third door the moment the
  first boss goes down — the **Crab of level 6** opens **level 7**, the first *rush* wave, and
  **Prof. Crabtnik of level 12** opens **level 13**, the first *breakout* wave. Both are kept in
  `localStorage` and announced on the level-clear banner, so they are still there on the next
  launch. A run opened from that menu is a **shortcut run**: it is played, scored and ranked like
  any other, but it begins past the waves it skipped, so it **never earns the cheat code** — its
  victory panel says so, and offers the full run instead. The code stays the reward of the eighteen
  waves fought from level 1; the secret word typed on the title screen still opens the whole level
  select, and still ends on the **full victory**, code included.
- **Breakout waves (13 to 17)**: the fleet disappears and the ship gives way to a **drone** that
  stays on its line and acts as a **paddle**; its only weapon is an **energy ball** it launches. The
  backdrop is a **floating wall of bricks** — solid pattern, checkerboard or pyramid, hit points per
  row, increasing speed — flanked by **two energy walls** that light up on every bounce, with a
  **crab posted behind the wall** that harries the player with shots. The wall thins as it is broken
  down, and the wave is won when the last brick falls.
- **The Crab Fortress (level 18)**: same arena, but the wall **is a boss's armour**, in two stacked
  courses. Breaking the lower course brings the upper one down; the wave is won on the crab, not on
  the last brick.
- **A living sky**: stars, nebulae and a striped sun, plus — **on the night levels only** —
  **translucent rectangular clouds** that drift slowly, overlap and pass in front of the moon.
- **A lightwave horizon**: on every scene but the Earth's, a **fluo neon mountain range** draws the
  skyline — dark flanks cut into **low-poly faces**, one triangulated mesh whose top row *is* the
  skyline, so the outline and the inner edges belong to the same geometry; three tones of face tilt
  each facet against its neighbour, a hot crest runs over it, vintage scanlines sit underneath, all
  in a warm palette for the sunset and a cold one for the night. The sun and the moon stand
  **behind** it: the crest cuts their disc to the pixel, so the skyline reads as mountains seen
  against the light, never as a shape pasted over the sun. The flanks run a **quarter of their
  height further down than the horizon** and dissolve there: a single long **mist gradient** climbs
  from that base up the range — feet first, peaks last — while the wire loses a quarter of its
  light at every row, so the chain reaches well below the grid line without a single straight edge
  drawn across the mountain. The floor itself dissolves before its own far edge: the rectangle of
  the grid no longer ends on a straight cut, so nothing ruled crosses the range.
- **Night on levels 7 to 12**: the **moon takes the sun's exact place** — same anchor point, same
  diameter, same lower half slipping behind the grid and reading as a reflection. A pale disc pitted
  with craters, a cold halo, and **the bottom barely notched by thin horizontal bands** like the
  sun's stripes — the cap of the disc stays whole, the haze only grazes it. The whole mood darkens:
  a deeper background, dimmed lights and grid, nebulae almost extinguished, and the clouds appear
  only here.
- **The Earth on the breakout waves (13 to 18)**: the sky returns to daylight, and **the Earth takes
  the sun's place** — same anchor point, same disc, oceans, coasts and continents drawn
  procedurally, ice caps, and **the same retro stripes** as the sun across the lower half. Waves 1
  to 6 keep their sunset and their clear sky.
- **A triumphant victory**: when the Fortress falls, the score panel fades, **fireworks** fill the
  sky, then the scoreboard comes back with the secret code.
- **Synthesised audio**: chiptune music and SFX generated by the Web Audio API.
- **Local scoreboard** (top 5) kept in `localStorage`.
- **Responsive**: keyboard on desktop; on mobile, a finger swipe, the `FIRE` button (or `LAUNCH` in
  breakout) and a **pause button** in the bottom-left corner of the screen.
- **Screen-aware camera**: on a phone held upright, the framing keeps the desktop layout — ship at
  the bottom of the screen, fleet just above it, sky and sun at the top. The field of view opens
  instead of pulling the camera back, and the camera is **lowered at constant distance**: the field
  is seen at a shallower angle, with nothing cropped and no change to the game's scale. Shakes
  (impacts, explosions) have the same amplitude on screen as on desktop.
- **Oriented fog**: its distance follows the framing — **pushed back by about 20%** on a wide screen
  (desktop, landscape), **brought forward by 15%** in portrait and on a tablet, so that distant rows
  fade the same way in both cases.
- **Desktop app**: Electron, application icon, `F11` for fullscreen, one single instance at a time.

### Controls

| Action | Keyboard | Touch |
| --- | --- | --- |
| Move | `←` `→` or `A` `D` | swipe a finger horizontally |
| Choose a mode (title screen) | `Enter` / `1` = Arcade, `2` = Training | `ARCADE` / `TRAINING` buttons |
| Fire (waves 1 to 12) | `Space` | `FIRE` button |
| Launch the ball (waves 13 to 18) | `Space` | `LAUNCH` button |
| Pause | `P` | pause button, bottom-left |
| Resume | `P` | tap the screen |
| Restart | `R` | — |
| Sound on/off | `M` | `♪` button |
| Abandon the game (while paused) | `Esc` | `MAIN MENU` button |
| Fullscreen (desktop app) | `F11` | — |

On the breakout waves the drone stays on its line: `←` `→` move the paddle, `Space` launches the
ball. The ball comes back to the paddle on its own; if it goes past it, a life is lost and the ball
sets off again glued to the paddle.

### Secret code

The game hides **a five-letter secret code**. It opens **a choice of starting level**, from 1 to 18.

The code is not handed out at random: it **is given to the player at the end of a won game**. It is
never written on the title screen — once it has been found, the menu only announces that the level
select is open, and **`ARCADE` itself leads there**: from then on the button opens the level select
instead of dropping the player on wave one, and `01` is that same whole run. A discreet door on the title screen — a small pixel-art sprite — opens the panel
where it is typed in, letter by letter, with the keyboard as well as with a finger. Typing it
directly on the title screen works too.

The code itself is written nowhere in this repository: it is discovered by playing.

### Building the app

The desktop packages are produced by **electron-builder** from the repository's `index.html`.

```bash
npm install        # Electron + electron-builder
npm run dist       # Linux AppImage + Windows Portable + Setup
npm run dist:linux # AppImage only
npm run dist:win   # Windows Portable + Setup only
```

The files land in `dist/`, named after the version declared in `index.html`
(`<meta name="version">`) and in `package.json`. Building the Windows targets from Linux requires
`wine` (electron-builder uses it for the icon and the executable's metadata).

The repository holds no binary: the application icon is stored as base64 in `build/icon.b64`, and
each packaging script rebuilds it into `build/icon.png` before running electron-builder
(`npm run icon`).

### Repository layout

```
index.html            # the whole game (3D engine, audio, UI)
electron/main.js      # the Electron window (Linux and Windows)
electron-builder.yml  # package targets: AppImage, portable, setup
package.json          # version, build scripts, Electron
build-appimage.sh     # standalone AppImage build script
build/icon.b64        # 512x512 application icon, as base64
scripts/make-icon.js  # rebuilds build/icon.png before packaging
fightInvaders3D.svg   # game icon (source of the embedded favicon)
screenshots/          # the picture used at the top of this README
assets/               # asset set taken out of the game, with a FR/EN catalogue: icons, typeface,
                      #   8 procedural textures, 4 backdrop plates, 7 STL models, 6 captures
LICENSE               # GNU GPL v3.0
README.md
```

### Version

`1.5.0` — the bosses now open doors. The title screen gains a third button, **LEVELS**, which
appears the moment the first boss is beaten: the **Crab of level 6** unlocks a start at **level 7**,
in the *rush*; **Prof. Crabtnik of level 12** unlocks a start at **level 13**, in the wall. Both are
remembered in `localStorage`, each unlock is announced on the level-clear banner, and the button
itself never shows before that. A run opened from that menu is a **shortcut run**: it is
scored and ranked like any other, but it starts past the waves it skipped, so it does not earn the
**cheat code** — its victory panel, headed `SECTOR CLEAN`, says so plainly and sends the player back
to the full run. The code remains the reward of the eighteen waves fought from level 1, and the
secret word typed on the title screen still opens the whole level select and still ends on the
**full victory**. The version is also declared in `index.html`
(`<meta name="version" content="1.5.0" />`) and shown on the title screen.

`1.4.0` — two ways to play, and a new horizon. The title screen now offers **two modes**:
**ARCADE**, the run as it has always been, and **TRAINING**, an endless gallery that draws its waves
at random from the eighteen levels — no boss, no level 1, 7 or 13 — where nothing is scored and the
run only stops when the last heart is lost. The training hall is **a room with no sky**: no sun, no
moon, no stars, no clouds, no Earth, no mountains, only the grid, laid as a floor whose far end turns
up **ninety degrees** into the wall the field plays against. Every other scene gains the **lightwave
range**: a fluo neon horizon of low-poly faces, one triangulated mesh whose top row is the skyline,
drawn behind the sun and the moon so that the crest cuts their disc to the pixel; a long mist climbs
its flanks and the wire loses a quarter of its light at every row. The asset set in `assets/` is
rebuilt around this build — backdrop plates with the range and the hall, the two mountain textures,
six captures — and its FR/EN catalogue counts 37 files. The version is also declared in `index.html`
(`<meta name="version" content="1.4.0" />`) and shown on the title screen.

`1.3.0` — a cycle devoted to the end of the game and to its secrets. The run goes from 12 to
**18 levels**: the five **breakout waves** (13 to 17) are joined by the **Crab Fortress** (18), an
arena where the brick wall is the boss's armour. Waves 13 to 18 trade the sun for **the Earth**, at
the same anchor point and the same diameter, and the ship for a **paddle drone** that fires nothing
but an **energy ball**. Victory plays out in two stages: the **fireworks** first, the score panel
second. And the game gains a **secret code**, a pixel-art door on the title screen, a five-box entry
panel that follows the phone's keyboard, and a **choice of starting level** once the code is found.

Previous version — `1.2.0`: mobile and tablet framing, oriented fog, translucent clouds, night and
moon on levels 7 to 12. `1.1.1`: touch pause button, fix for the `FIRE` button after a resume,
lives won announced on their own line, menu titles that no longer overflow on small screens, first
distribution as an AppImage.

### Credits

- **three.js r128** — MIT, embedded in `index.html`.
- **Press Start 2P** — SIL Open Font License 1.1, typeface embedded as a `data:` URI.
- **Electron** — MIT, embedded in the desktop packages.
- **electron-builder** — MIT, package-building tool.

### License

Copyright (C) 2026 GitKernelDesign.

This program is free software: you can redistribute it and/or modify it under the terms of the
**GNU General Public License** as published by the Free Software Foundation, version 3 of the
License or (at your option) any later version.

This program is distributed in the hope that it will be useful, but **WITHOUT ANY WARRANTY**;
without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
See the full text in [LICENSE](LICENSE).

License: [GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.html).

---

<a id="fr"></a>
## Français

> **Français** · [English](#english)

**Version 1.5.0** · Un jeu d'arcade rétro en 3D, dans **un seul fichier HTML**, 100 % hors ligne.

Fight Invaders 3D revisite le classique *Space Invaders* avec une esthétique synthwave néon :
rendu 3D procédural, musique chiptune et effets sonores synthétisés à la volée — sans aucune
requête réseau, sans serveur, sans compte.

**Jouer en ligne** — [kerneldesign.net/ressources/fightInvaders3D](https://kerneldesign.net/ressources/fightInvaders3D/)

La même page, hébergée sur le web : rien à installer, la partie se lance dans l'onglet et le jeu
n'émet aucune requête une fois chargé.

![Fight Invaders 3D — la vague 1 et sa chaîne lightwave](screenshots/gameplay.png)

*La vague 1 et sa chaîne lightwave, dans l'application Electron.*

### Télécharger

**En ligne (toutes plateformes)** — [kerneldesign.net/ressources/fightInvaders3D](https://kerneldesign.net/ressources/fightInvaders3D/)

Aucun fichier à télécharger : le jeu tourne directement dans le navigateur, sur ordinateur comme
sur téléphone.

**Application de bureau** — [dernière release](https://github.com/GitKernelDesign/FightInvaders3D/releases/latest)

Electron et Chromium sont embarqués dans chaque paquet : rien à installer côté machine, aucune
dépendance externe. Trois paquets sont publiés à chaque version.

| Plateforme | Fichier | Format |
| --- | --- | --- |
| Linux x86_64 | `FightInvaders3D-1.5.0-x86_64.AppImage` | AppImage autonome |
| Windows x64 | `FightInvaders3D-1.5.0-Setup.exe` | installeur (menu Démarrer, raccourci bureau) |
| Windows x64 | `FightInvaders3D-1.5.0-Portable.exe` | exécutable portable, sans installation |

**Linux**

```bash
chmod +x FightInvaders3D-1.5.0-x86_64.AppImage
./FightInvaders3D-1.5.0-x86_64.AppImage
```

Sur une distribution sans `libfuse2` (Ubuntu 22.04 et suivants) :

```bash
APPIMAGE_EXTRACT_AND_RUN=1 ./FightInvaders3D-1.5.0-x86_64.AppImage
```

**Windows** — double-cliquer sur `FightInvaders3D-1.5.0-Setup.exe` pour installer le jeu (le
désinstalleur est fourni, l'installation ne demande pas de droits administrateur), ou lancer
`FightInvaders3D-1.5.0-Portable.exe` directement, sans rien installer.

Les exécutables ne sont pas signés : au premier lancement, SmartScreen peut afficher un
avertissement et demander une confirmation.

**Dans le navigateur, sans réseau** — ouvrir le fichier `index.html` dans un navigateur moderne
(Chrome, Firefox, Edge, Safari), en double-cliquant dessus ou via `file://`.

### Fonctionnalités

- **Un seul fichier** : tout est embarqué (moteur 3D, police, icône, sons). Aucun asset externe.
- **Aucune requête réseau** : la page est verrouillée par une CSP stricte
  (`default-src 'none'`, `connect-src 'none'`), seules les ressources `data:` internes sont autorisées.
- **3D procédurale** : géométrie et animations générées au chargement, pas de modèle ni de texture.
- **18 niveaux** en trois actes : les vagues classiques **1 à 5**, un **boss** au niveau 6, les
  niveaux *rush* **7 à 11**, le **boss final** au niveau 12, puis cinq **vagues breakout**
  **13 à 17** et la **Forteresse Crabe** au niveau 18.
- **Deux modes sur l'écran titre** : **ARCADE** — la partie telle qu'elle a toujours été, dix-huit
  vagues, deux boss et la Forteresse, chaque point compté du premier crabe au dernier, avec le ciel,
  les montagnes et le top 5 local. **ENTRAÎNEMENT** (bouton `TRAINING`, ou `2`) — une galerie sans
  fin : chaque vague est **tirée au hasard** parmi les niveaux **2 à 5, 8 à 11 et 14 à 17** (aucun
  boss, ni le niveau 1, 7 ou 13), et la suivante s'ouvre dès que la vague en cours est nettoyée,
  **tant que le joueur survit**. Aucun score n'y est tenu : pas de `SCORE`, pas de `BEST`, aucun
  record enregistré, et le panneau de fin compte les **vagues passées** au lieu d'un rang. La salle
  est **vide** — ni soleil, ni lune, ni étoiles, ni nuages, ni Terre, ni montagnes. Son seul décor
  est la grille, et cette grille est un **coin** : le sol garde les cellules de l'arcade et file
  jusqu'à une arête, où la même grille se **relève à quatre-vingt-dix degrés** et devient le mur
  contre lequel se joue le terrain — une seule surface pliée, dont les colonnes se répondent de part
  et d'autre du pli. Le HUD affiche `WAVE` à la place de `LEVEL`.
- **LEVELS, les raccourcis gagnés sur les boss** : l'écran titre gagne une troisième porte dès que
  le premier boss tombe — le **crabe du niveau 6** ouvre le **niveau 7**, première vague *rush*, et
  **le professeur Crabtnik du niveau 12** ouvre le **niveau 13**, première vague *breakout*. Les
  deux sont conservés dans `localStorage` et annoncés sur le bandeau de fin de niveau : ils sont
  toujours là au lancement suivant. Une partie ouverte depuis ce menu est une **partie raccourcie**
  — elle se joue, se compte et se classe comme une autre, mais elle commence après les vagues
  qu'elle a sautées, donc elle **ne gagne jamais le code de triche** ; son panneau de victoire le
  dit, et propose la partie complète à la place. Le code reste la récompense des dix-huit vagues
  jouées depuis le niveau 1 ; le mot secret tapé sur l'écran titre ouvre toujours le choix du niveau
  de départ et se termine toujours sur la **victoire complète**, code compris.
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
- **Un horizon lightwave** : sur toutes les scènes sauf celle de la Terre, une **chaîne de montagnes
  néon fluo** dessine l'horizon — flancs sombres découpés en **facettes low-poly**, un seul maillage
  triangulé dont la rangée du haut *est* la crête, si bien que le contour extérieur et les arêtes
  intérieures relèvent de la même géométrie ; trois tons de face font basculer chaque facette par
  rapport à sa voisine, une crête incandescente court par-dessus, les scanlines vintage sont
  dessous, le tout en palette chaude pour le coucher de soleil et froide pour la nuit. Le soleil et
  la lune se tiennent **derrière** elle : la crête découpe leur disque au pixel près, si bien que la
  ligne de crête se lit comme des montagnes à contre-jour, et jamais comme une forme collée sur
  l'astre. Les flancs descendent **un quart de leur hauteur plus bas que l'horizon** et s'y
  dissolvent : un seul long **dégradé de brume** remonte depuis cette base le long de la chaîne —
  les pieds d'abord, les cimes en dernier — pendant que le fil perd un quart de sa lumière à chaque
  rangée : la chaîne porte bien en dessous de la ligne de grille sans qu'aucune arête droite ne
  traverse la montagne. Le sol lui-même se dissout avant son propre bord : le rectangle de la grille
  ne s'achève plus sur une coupe nette, et plus rien de rectiligne ne barre la chaîne.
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

### Contrôles

| Action | Clavier | Tactile |
| --- | --- | --- |
| Déplacer | `←` `→` ou `A` `D` | glisser le doigt horizontalement |
| Choisir un mode (écran titre) | `Entrée` / `1` = Arcade, `2` = Entraînement | boutons `ARCADE` / `TRAINING` |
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

### Code secret

Le jeu cache **un code secret de cinq lettres**. Il ouvre un **choix du niveau de départ**, de 1 à
18.

Le code n'est pas donné au hasard : il est **remis au joueur à la fin d'une partie gagnée**. Il n'est
jamais écrit sur l'écran titre — une fois trouvé, le menu annonce seulement que le choix du niveau
est ouvert, et **`ARCADE` y mène directement** : le bouton ouvre alors la sélection des niveaux au
lieu de lancer la vague 1, et `01` correspond à cette même partie complète. Une porte discrète de l'écran titre — un petit sprite de pixel art — ouvre le panneau où
il se saisit, lettre par lettre, au clavier comme au doigt. Le taper directement sur l'écran titre
fonctionne aussi.

Le code lui-même n'est écrit nulle part dans ce dépôt : il se découvre en jouant.

### Construire l'application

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

### Structure du dépôt

```
index.html            # le jeu complet (moteur 3D, audio, UI)
electron/main.js      # la fenêtre Electron (Linux et Windows)
electron-builder.yml  # cibles de paquet : AppImage, portable, setup
package.json          # version, scripts de construction, Electron
build-appimage.sh     # script de construction de l'AppImage
build/icon.b64        # icône applicative 512x512, en base64
scripts/make-icon.js  # reconstruit build/icon.png avant l'empaquetage
fightInvaders3D.svg   # icône du jeu (source du favicon embarqué)
screenshots/          # l'image d'ouverture de ce README
assets/               # jeu d'assets sortis du jeu, avec catalogue FR/EN : icônes, police,
                      #   8 textures procédurales, 4 planches de décor, 7 modèles STL, 6 captures
LICENSE               # GNU GPL v3.0
README.md
```

### Version

`1.5.0` — les boss ouvrent des portes. L'écran titre gagne un troisième bouton, **LEVELS**, qui
apparaît dès que le premier boss est battu : le **crabe du niveau 6** débloque un départ au
**niveau 7**, dans le *rush* ; **le professeur Crabtnik du niveau 12** débloque un départ au
**niveau 13**, dans le mur. Les deux sont mémorisés dans `localStorage`, chaque déblocage est annoncé
sur le bandeau de fin de niveau, et le bouton n'apparaît qu'une fois l'un des deux acquis. Une
partie ouverte depuis ce menu est une **partie raccourcie** : elle se compte et se classe comme une
autre, mais elle commence après les vagues qu'elle a sautées, donc elle ne gagne pas le **code de
triche** — son panneau de victoire, titré `SECTOR CLEAN`, le dit clairement et renvoie le joueur vers
la partie complète. Le code reste la récompense des dix-huit vagues jouées depuis le niveau 1, et le
mot secret tapé sur l'écran titre ouvre toujours tout le choix du niveau de départ et se termine
toujours sur la **victoire complète**. La version est aussi déclarée dans `index.html`
(`<meta name="version" content="1.5.0" />`) et affichée sur l'écran titre.

`1.4.0` — deux façons de jouer, et un nouvel horizon. L'écran titre propose désormais **deux
modes** : **ARCADE**, la partie telle qu'elle a toujours été, et **ENTRAÎNEMENT**, une galerie sans
fin qui tire ses vagues au hasard parmi les dix-huit niveaux — aucun boss, ni le niveau 1, 7 ou 13 —
où rien n'est compté et où la partie ne s'arrête qu'à la dernière vie perdue. La salle
d'entraînement est **une pièce sans ciel** : ni soleil, ni lune, ni étoiles, ni nuages, ni Terre, ni
montagnes, seulement la grille, posée en sol dont le bord lointain se relève à **quatre-vingt-dix
degrés** pour former le mur contre lequel se joue le terrain. Toutes les autres scènes gagnent la
**chaîne lightwave** : un horizon néon fluo en facettes low-poly, un seul maillage triangulé dont la
rangée du haut est la ligne de crête, dessiné derrière le soleil et la lune pour que la crête découpe
leur disque au pixel ; une longue brume remonte ses flancs et le fil perd un quart de sa lumière à
chaque rangée. Le jeu d'assets de `assets/` est refait autour de cette version — planches de décor
avec la chaîne et la salle, les deux textures de montagnes, six captures — et son catalogue FR/EN
compte 37 fichiers. La version est aussi déclarée dans `index.html`
(`<meta name="version" content="1.4.0" />`) et affichée sur l'écran titre.

Version précédente — `1.2.0` : cadrage mobile et tablette, brouillard orienté, nuages translucides,
nuit et lune sur les niveaux 7 à 12. `1.1.1` : bouton pause tactile, correctif du bouton `FIRE`
après une reprise, annonce des vies gagnées sur sa propre ligne, titres de menu qui ne débordent
plus sur petit écran, première distribution sous forme d'AppImage.

### Crédits

- **three.js r128** — MIT, embarqué dans `index.html`.
- **Press Start 2P** — SIL Open Font License 1.1, police embarquée en `data:` URI.
- **Electron** — MIT, embarqué dans les paquets de bureau.
- **electron-builder** — MIT, outil de fabrication des paquets.

### Licence

Copyright (C) 2026 GitKernelDesign.

Ce programme est un logiciel libre : vous pouvez le redistribuer et/ou le modifier selon les
termes de la **GNU General Public License** telle que publiée par la Free Software Foundation,
version 3 de la licence ou (à votre choix) toute version ultérieure.

Ce programme est distribué dans l'espoir qu'il sera utile, mais **SANS AUCUNE GARANTIE**, sans
même la garantie implicite de QUALITÉ MARCHANDE ou d'ADÉQUATION À UN USAGE PARTICULIER.
Voir le texte complet dans [LICENSE](LICENSE).

Licence : [GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.html).
