# Handoff : Identité visuelle « Neon Arcade » — Quiz Party

## Overview
Nouvelle identité visuelle pour l'app Quiz Party (créateur + jeu de quiz en équipes sur écran partagé). Direction **Neon Arcade** : fond nuit, panneaux en verre dépoli (glassmorphism), accents électriques cyan↔violet, halos néon, et un **langage de sélection franc** (l'élément choisi devient un bloc plein, pas juste « un peu illuminé »). Les emojis sont conservés comme éléments de fun.

## À propos des fichiers de design
Le fichier `Quiz Party — Neon Arcade.dc.html` est une **référence de design** (maquette HTML montrant l'apparence et le comportement voulus), **pas** du code à copier tel quel. Ton app réelle est un fichier unique `index.html` en HTML/CSS/JS vanilla, piloté par des **variables CSS `:root`** + des **classes**. La tâche est donc de **re-styliser l'`index.html` existant** pour lui donner cette identité — en gardant toute ta logique JS intacte. La structure DOM ne change quasiment pas ; l'essentiel est CSS.

## Fidélité
**High-fidelity (hifi).** Couleurs, typo, espacements, rayons et halos sont définitifs (valeurs exactes ci-dessous). À reproduire fidèlement.

---

## Design Tokens

### Fond & surfaces
| Rôle | Valeur |
|------|--------|
| Fond de base | `#08070d` |
| Fond écran (dégradé) | `linear-gradient(160deg,#0b0722,#0a0618 55%,#0c0a24)` |
| Halo violet | `radial-gradient(1200px 700px at 22% 12%, rgba(124,58,237,.42), transparent 60%)` |
| Halo cyan | `radial-gradient(1000px 800px at 88% 88%, rgba(34,231,240,.28), transparent 60%)` |
| Grille fine (overlay) | lignes `rgba(255,255,255,.035)` tous les `64px`, masquée en radial |
| Verre (glass) | `background: rgba(255,255,255,.05)` · `border: 1px solid rgba(255,255,255,.12)` · `backdrop-filter: blur(20px)` · `box-shadow: inset 0 1px 0 rgba(255,255,255,.1)` |
| Modale (surface) | `linear-gradient(160deg, rgba(20,14,40,.96), rgba(12,10,32,.96))` + `border 1px rgba(52,231,240,.3)` |
| Voile modale | `rgba(6,4,16,.7)` + `backdrop-filter: blur(6px)` |

### Accents
| Token | Hex |
|-------|-----|
| Cyan (accent primaire) | `#34e7f0` |
| Violet (accent secondaire) | `#a855f7` |
| Dégradé signature | `linear-gradient(120deg,#34e7f0,#a855f7)` |
| « Ink » (texte sur accent) | `#06121a` |
| Cyan clair (bordure sélection) | `#baf7ff` |

### Texte
| Rôle | Hex |
|------|-----|
| Titre / fort | `#ffffff` |
| Courant | `#e9e6f5` |
| Atténué | `#a49fc8` |
| Très atténué / labels | `#8f8bb0` |

### Couleurs d'équipe (max 6)
`#4de1ff` (cyan) · `#ff4d8d` (rose) · `#b6ff5c` (vert) · `#ff9838` (orange) · `#a855f7` (violet) · `#34e7f0` (cyan clair)

### Statut & difficulté
| Rôle | Hex |
|------|-----|
| Bon / correct | `#2dd36f` |
| Difficulté Facile | `#2dd36f` · Moyen `#4361ee` · Difficile `#fb8500` · Expert `#e5383b` |
| Mode Tour par tour | `#7209b7` · Au choix `#4361ee` · Buzzer `#fb8500` |

### Typographie
- Police unique : **Sora** (Google Fonts), poids 400/500/600/700/800.
- Import : `https://fonts.googleapis.com/css2?family=Sora:wght@400;500;600;700;800&display=swap`
- Échelle utilisée : logo hero 150px/800/-4px · titres écran 40px/800 · question 44–52px/800 · titres de carte 24–34px/800 · corps 17–22px · labels 13px/800 uppercase letter-spacing 1px.

### Rayons & ombres
| Rôle | Valeur |
|------|--------|
| Cadre écran | `border-radius: 32px` |
| Grande carte | `24–28px` |
| Carte / chip | `14–18px` |
| Pilule / badge | `999px` |
| Ombre cadre | `0 50px 140px rgba(0,0,0,.6)` |
| Halo cyan (glow) | `0 0 60px rgba(52,231,240,.55)` |

### Langage de SÉLECTION (élément actif/choisi) — important
Un élément **sélectionné** (bonne réponse, équipe active, équipe qui a buzzé, card « Jouer », quiz coché) devient un **bloc plein** :
```
background: linear-gradient(120deg,#34e7f0,#a855f7);
border: 2px solid #baf7ff;
box-shadow: 0 0 60px rgba(52,231,240,.65), 0 0 0 4px rgba(52,231,240,.25);
transform: scale(1.04);        /* équipe active : scale(1.09) translateY(-6px) */
color: #06121a;                /* texte foncé sur fond clair */
```
+ un **badge flottant** foncé (`background:#06121a; color:#34e7f0`) type `▶ À toi`, `✓ Sélectionné`, `🔔 A buzzé`, et une **pastille ✓** ronde foncée en bout de ligne pour la bonne réponse. Ne PAS se contenter d'un léger changement d'opacité — la sélection doit être franche.

---

## Mapping vers ton `index.html` existant
Ton CSS utilise déjà des variables et des classes ; voici la correspondance directe. Remplace surtout `:root`, puis ajuste les classes glass listées.

### 1) `:root`
```css
:root{
  --bg1:#0b0722; --bg2:#0a0618;
  --accent:#34e7f0; --accent2:#a855f7;
  --ink:#ffffff; --muted:#8f8bb0;
  --good:#2dd36f; --bad:#ff4d6d;
  --t1:#4de1ff; --t2:#ff4d8d; --t3:#b6ff5c; --t4:#ff9838; --t5:#a855f7; --t6:#34e7f0;
  --card: rgba(255,255,255,.05);          /* était #ffffff : les cartes deviennent du verre sombre */
  --glass-border: rgba(255,255,255,.12);
}
html,body{ background:
  radial-gradient(1200px 700px at 22% 12%,rgba(124,58,237,.42),transparent 60%),
  radial-gradient(1000px 800px at 88% 88%,rgba(34,231,240,.28),transparent 60%),
  linear-gradient(160deg,var(--bg1),var(--bg2)); color:#e9e6f5;
  font-family:'Sora',-apple-system,sans-serif; }
```
> Charge Sora dans le `<head>` (lien ci-dessus). Comme les cartes passent en verre sombre, **le texte des cartes doit devenir clair** : là où le CSS actuel met `color:var(--ink)` sur `#1a1440` (foncé), remplace par du clair (`#e9e6f5`/`#fff`) sur les surfaces glass.

### 2) Classes à convertir en « verre »
Applique le recipe glass (voir Design Tokens) à : `.card`, `.qcard`, `.qz-info`, `.cz-card`, `.cz-fields`, `.score-chip`, `.opt`, `.gal-item`, `.hof-row`, `.hist-row`, `.rank`, `.modal`.
Exemple pour `.card` / `.qcard` :
```css
.card,.qcard{ background:rgba(255,255,255,.05); border:1px solid rgba(255,255,255,.12);
  backdrop-filter:blur(20px); box-shadow:0 0 80px rgba(124,58,237,.2), inset 0 1px 0 rgba(255,255,255,.1);
  color:#e9e6f5; border-radius:24px; }
.card h2,.qcard .question{ color:#fff; }
```

### 3) Correspondance écran ↔ classe (maquette → ton code)
| Maquette (n°) | Ta zone / classes |
|---|---|
| 01 Accueil | `#landing`, `.brand .logo`, `.big-card` / `.big-card.play` / `.big-card.board` |
| 02 Setup | `#play`, `#resumeCard`, `#themeInfo`/`.qz-info`, `#teams`/`.team-row`+`.swatch`, `.cta` |
| 03 Question | `#game`, `.scorebar`/`.score-chip`(+`.active`), `.playhead`, `.mode-badge`, `.qcard`, `.qmeta`/`.mpts`, `.question`, `.timerwrap`, `.opt`(+`.correct`), `.mbtn.reveal`, `.gtools .tool` |
| 04 Réponse + attribution | `#answerBox`/`.answer-box`(+`.expl`), `#awardZone`/`.award-grid`/`.award`(+`.buzzed`) |
| 05 Podium | `#winner`, `.podium`, `.trophy`, `.win-name`, `#ranking`/`.rank` |
| 06 Classement | `#board`, `.hof-head`/`.hof-row`, `.hist-row` |
| 07 Créateur | `#creator`, `.crumbs`/`.crumb`(+`.active`), `.cz-card`, `.cz-add`, `.cz-fields`, `#czActions` |
| 08 Modale IA | `#aiOverlay`/`.overlay`/`.modal`, `.fld`, `.seg` |
| 09 Modale éditer question | `#qedOverlay`, `.seg.wrap`, `.opt-row`, `.fld` |
| 10 Modale bibliothèque | `#galleryOverlay`, `.gal-item` |

### 4) États de sélection à reprendre (les classes existent déjà)
- `.score-chip.active` → appliquer le bloc plein + `transform:scale(1.09) translateY(-6px)` + badge `▶ À toi` (pseudo-élément ou span injecté par ton JS `renderScorebar`).
- `.opt.correct` → bloc plein cyan→violet, `color:#06121a`, pastille ✓ foncée (au lieu du vert clair actuel). Garder `.opt.wrong` en rouge translucide.
- `.big-card.play` (accueil) → état « sélectionné » plein + badge `✓ Sélectionné`.
- `.award.buzzed` → bloc plein + badge `🔔 A buzzé`.
- items bibliothèque cochés → bordure cyan + fond `linear-gradient(120deg,rgba(52,231,240,.14),rgba(168,85,247,.1))` + case ✓ cyan.

### 5) Boutons
- `.cta`, `.mbtn.reveal`, boutons primaires → `background:linear-gradient(120deg,#34e7f0,#a855f7); color:#06121a; box-shadow:0 0 40px rgba(52,231,240,.4)`.
- Boutons secondaires (`.ghost`, `.tool`) → `background:rgba(255,255,255,.06); border:1px solid rgba(255,255,255,.12); color:#cfc9e6`.
- `.fld` (inputs) → `background:rgba(255,255,255,.06); border:2px solid rgba(255,255,255,.14); color:#fff`; focus → `border-color:#34e7f0`.

---

## Interactions & comportement
Aucune logique JS à modifier — l'identité est purement visuelle. Points d'attention :
- Là où ton JS écrit `style.background` inline (ex. `.mode-badge` via `MODE_META.color`, `.score-chip` `--c`, `.award` `--c`), conserve ces couleurs de mode/équipe : elles restent lisibles sur le fond sombre.
- Transitions : boutons `transform .08s` + `filter .15s` (déjà en place). Ajouter une transition douce sur les états de sélection (`transition: transform .12s, box-shadow .2s`).
- `backdrop-filter: blur()` : vérifier le rendu sur le navigateur cible (Safari/Chrome OK). Prévoir un fallback `background: rgba(20,14,40,.92)` si non supporté.

## Assets
Aucune image requise. Une seule webfont : **Sora** (Google Fonts). Tous les visuels sont CSS + emojis (déjà dans ton app).

## Files
- `Quiz Party — Neon Arcade.dc.html` — maquette de référence, 10 écrans (défilement vertical). Ouvre-le dans un navigateur pour voir chaque écran en 1920×1080.

## Cible d'écran
Conçu pour **TV / grand écran partagé** (1920×1080). Ton `body` est déjà `max-width:960px` centré — pour la TV, envisage d'élargir (ex. `max-width:1280px`) ou de laisser tel quel selon l'usage laptop/mobile ; l'identité fonctionne aux deux échelles.
