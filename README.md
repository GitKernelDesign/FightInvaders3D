# Fight Invaders 3D

**Version 1.0.0** · Un jeu d'arcade rétro en 3D, dans **un seul fichier HTML**, 100 % hors ligne.

Fight Invaders 3D revisite le classique *Space Invaders* avec une esthétique synthwave néon :
rendu 3D procédural, musique chiptune et effets sonores synthétisés à la volée — sans aucune
requête réseau, sans serveur, sans compte.

![Fight Invaders 3D — le niveau 6 et son boss crab](screenshots/gameplay.png)

*Le niveau 6 et son boss, dans l'application Electron.*

## Lancer le jeu

Ouvrir `index.html` dans un navigateur moderne (Chrome, Firefox, Edge, Safari), en double-cliquant
le fichier ou via `file://`. Rien à installer, rien à compiler.

## Fonctionnalités

- **Un seul fichier** : tout est embarqué (moteur 3D, police, icône, sons). Aucun asset externe.
- **Aucune requête réseau** : la page est verrouillée par une CSP stricte
  (`default-src 'none'`), seules les ressources `data:` internes sont autorisées.
- **3D procédurale** : géométrie et animations générées au chargement, pas de modèle ni de texture.
- **Audio synthétisé** : musique chiptune et SFX générés par la Web Audio API.
- **6 niveaux** progressifs, un **boss** au niveau final.
- **Tableau des scores local** (top 5) conservé dans le `localStorage`.
- **Responsive** : clavier sur ordinateur, bouton `FIRE` et zone tactile sur mobile.
- **Code secret** : taper `taito` sur l'écran titre pour choisir son niveau de départ.

## Contrôles

| Action | Clavier | Tactile |
| --- | --- | --- |
| Déplacer | `←` `→` ou `A` `D` | glisser le doigt horizontalement |
| Tirer | `Espace` | bouton `FIRE` |
| Pause | `P` | — |
| Son on/off | `M` | bouton `♪` |

## Structure du dépôt

```
index.html            # le jeu complet (moteur 3D, audio, UI)
fightInvaders3D.svg   # icône du jeu (source du favicon embarqué)
LICENSE               # GNU GPL v3.0
README.md
```

## Version

`1.0.0` — première version stable. La version est aussi déclarée dans `index.html`
(`<meta name="version" content="1.0.0" />`) et affichée sur l'écran titre.

## Crédits

- **three.js r128** — MIT, embarqué dans `index.html`.
- **Press Start 2P** — SIL Open Font License 1.1, police embarquée en `data:` URI.

## Licence

Copyright (C) 2026 GitKernelDesign.

Ce programme est un logiciel libre : vous pouvez le redistribuer et/ou le modifier selon les
termes de la **GNU General Public License** telle que publiée par la Free Software Foundation,
version 3 de la licence ou (à votre choix) toute version ultérieure.

Ce programme est distribué dans l'espoir qu'il sera utile, mais **SANS AUCUNE GARANTIE**, sans
même la garantie implicite de QUALITÉ MARCHANDE ou d'ADÉQUATION À UN USAGE PARTICULIER.
Voir le texte complet dans [LICENSE](LICENSE).

Licence : [GPL-3.0](https://www.gnu.org/licenses/gpl-3.0.html).
