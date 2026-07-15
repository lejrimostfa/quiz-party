# 🎉 Quiz Party

Un jeu de quiz **visuel et audio**, en équipes, pour jouer entre amis ou en famille.
Toute l'application tient dans **un seul fichier** : [`index.html`](./index.html) — aucune
installation, aucune base de données, aucun serveur obligatoire.

Plateau façon « Questions pour un champion » : une colonne par thème, des cases de
points selon la difficulté et le type de question, un indice, un lecteur audio/vidéo,
l'affichage d'images et **YouTube intégré**. Le comptage des points par équipe et le
classement final sont automatiques.

Mode **écran partagé** : un seul écran (TV ou laptop), l'hôte anime, les équipes répondent.

**Nouveautés v3 :**
- 🧩 **6 types de questions** : réponse orale, choix unique, choix multiples, vrai/faux,
  réponse écrite (correction souple), estimation (le plus proche gagne).
- 🎬 **Médias riches** : image, son, vidéo (mp4), **YouTube** (avec début/fin), liens cliquables.
- ⏱️ **Chrono optionnel à points dégressifs** et 🔔 **mode buzzer** (touches 1-6 = équipes).
- 🤖 **Génération par IA** : clé API perso (Claude/OpenAI) ou copier-coller d'un prompt.
- 📚 **Galerie de quiz publics**, chargement par **URL**, **partage par lien** et **reprise de partie**.

---

## 🚀 Lancer le jeu en local

### Option 1 — la plus simple (aucun outil)
Double-clique sur `index.html`, ou ouvre-le dans ton navigateur. C'est tout.
Le jeu fonctionne **hors ligne** tant que tes médias sont embarqués (voir plus bas).

### Option 2 — via un petit serveur local
Utile si tu charges des quiz par lien (URL) et veux éviter les restrictions du mode
« fichier local » de certains navigateurs.

Avec Node.js :

```bash
npm start          # lance un serveur sur http://localhost:3000
```

Ou avec Python (déjà installé sur la plupart des machines) :

```bash
python3 -m http.server 8000     # puis ouvre http://localhost:8000
```

---

## 📤 Mettre le projet sur ton dépôt Git

Le dossier contient déjà un dépôt Git initialisé avec un premier commit. Il te suffit
d'ajouter ton dépôt distant et de pousser :

```bash
# Crée d'abord un dépôt vide sur GitHub/GitLab (sans README), puis :
git remote add origin https://github.com/TON-COMPTE/quiz-party.git
git branch -M main
git push -u origin main
```

Si tu pars d'un dossier tout neuf (sans le `.git` fourni) :

```bash
git init
git add .
git commit -m "Initial commit — Quiz Party"
git remote add origin https://github.com/TON-COMPTE/quiz-party.git
git push -u origin main
```

---

## 🛠️ Développer avec Claude Code

[Claude Code](https://docs.claude.com/en/docs/claude-code) est l'outil en ligne de
commande d'Anthropic pour coder avec Claude directement dans ton terminal.

```bash
# 1. Installe Claude Code (voir la doc officielle pour la méthode à jour)
npm install -g @anthropic-ai/claude-code

# 2. Place-toi dans le dossier du projet
cd quiz-party

# 3. Lance Claude Code
claude
```

Ensuite, décris simplement ce que tu veux, par exemple :
- « Ajoute un minuteur de 30 secondes par question. »
- « Ajoute un son quand une équipe marque des points. »
- « Crée un mode buzzer où la première équipe qui appuie répond. »
- « Fais un générateur qui crée un quiz sur un thème donné. »

Claude Code modifiera les fichiers en place. Pense à `git commit` régulièrement.

---

## 🎮 Comment jouer

1. Ouvre `index.html`.
2. Nomme tes équipes (jusqu'à 6).
3. (Optionnel) Charge ton propre quiz via **« 📥 Importer un JSON »** ou crée-le
   avec **« 🛠️ Créer / modifier »**.
4. Clique **« ▶️ Commencer la partie »**.
5. Choisis une case sur le plateau, lis la question (avec image/son si présent),
   affiche l'indice si besoin, révèle la réponse, puis attribue les points à l'équipe
   qui a trouvé.
6. Quand toutes les cases sont jouées, le classement final s'affiche.

---

## ✍️ Créer un quiz

### Le plus simple : l'éditeur intégré
Dans l'app, **« 🛠️ Créer / modifier »** : tu ajoutes des thèmes et des questions,
tu attaches une image ou un son (depuis un fichier de ton appareil **ou** par lien),
puis tu peux **jouer directement** ou **exporter** le quiz en `.json` pour le
sauvegarder et le repartager.

### Le format JSON

Le format v2 reste **100 % compatible** : une question sans champ `type` se comporte
exactement comme avant (réponse orale révélée par l'hôte).

```json
{
  "titre": "Quiz de Noël",
  "categorie": "Fêtes",
  "chrono": 20,
  "themes": [
    {
      "nom": "Blind test",
      "icone": "🎵",
      "questions": [
        {
          "type": "choix",
          "difficulte": 2,
          "question": "Quel est ce tube ?",
          "options": ["Last Christmas", "Jingle Bells", "All I Want for Christmas"],
          "correct": 0,
          "indice": "Wham!",
          "son": "https://.../extrait.mp3"
        },
        {
          "type": "vraifaux",
          "difficulte": 1,
          "question": "Ce film est « Le Père Noël est une ordure ».",
          "correct": true,
          "image": "https://.../photo.jpg"
        }
      ]
    }
  ]
}
```

#### Champs du quiz et du thème

| Champ          | Obligatoire | Description                                                        |
|----------------|:-----------:|-------------------------------------------------------------------|
| `titre`        | ✅          | Titre du quiz.                                                    |
| `categorie`    | ➖          | Catégorie affichée dans la galerie.                              |
| `chrono`       | ➖          | Chrono par défaut en secondes (0/absent = désactivé).           |
| `themes`       | ✅          | Liste des thèmes (colonnes du plateau).                          |
| `nom`          | ✅          | Nom du thème.                                                     |
| `icone`        | ➖          | Emoji affiché en tête de colonne (ex. `🎬`).                      |
| `questions`    | ✅          | Liste des questions du thème.                                     |

#### Champs communs à toutes les questions

| Champ          | Obligatoire | Description                                                        |
|----------------|:-----------:|-------------------------------------------------------------------|
| `type`         | ➖          | `reveal` (défaut), `choix`, `multi`, `vraifaux`, `texte`, `estimation`. |
| `difficulte`   | ➖          | 1 à 4 → points de base (1→10, 2→20, 3→30, 4→40). Défaut : 1.      |
| `question`     | ✅          | L'énoncé de la question.                                          |
| `indice`       | ➖          | Coup de pouce facultatif.                                         |
| `points`       | ➖          | Force la valeur de base (sinon calculée depuis `difficulte`).    |
| `image`        | ➖          | Image affichée avec la question (URL ou fichier embarqué).       |
| `son`          | ➖          | Extrait audio (URL ou fichier embarqué).                         |
| `video`        | ➖          | Vidéo mp4 (URL ou fichier embarqué).                            |
| `youtube`      | ➖          | ID ou URL YouTube ; `ytStart`/`ytEnd` (secondes) pour un extrait.|
| `lien`         | ➖          | Lien externe cliquable.                                          |
| `imageReponse` | ➖          | Image affichée au moment de révéler la réponse.                  |

#### Champs selon le `type`

| Type         | Champs de réponse                                                             |
|--------------|-------------------------------------------------------------------------------|
| `reveal`     | `reponse` (obligatoire). *(comportement historique)*                          |
| `choix`      | `options` (≥ 2), `correct` = index de la bonne (0-based).                     |
| `multi`      | `options` (≥ 2), `correct` = liste d'index des bonnes, ex. `[0, 2]`.          |
| `vraifaux`   | `correct` = `true` ou `false`.                                                |
| `texte`      | `reponse` (obligatoire), `alt` = variantes acceptées.                         |
| `estimation` | `valeur` = nombre cible, `unite` (option), `tolerance` = écart accepté (option). |

**Points** = `difficulté × poids du type`. Poids par défaut : `reveal 1`, `choix 1`,
`vraifaux 0.5`, `multi 1.5`, `texte 1.25`, `estimation 1`. Avec un chrono actif, la valeur
décroît de 100 % à 50 % au fil du temps. Le mode `reveal` conserve le barème historique.

### Liens (URL) ou fichiers embarqués ?
- **URL** : le fichier reste léger mais il faut une connexion internet pendant la partie.
- **Fichier embarqué** (via l'éditeur, encodé en base64 dans le JSON) : 100 % autonome,
  fonctionne hors ligne, se partage en un seul fichier — mais plus lourd, surtout avec
  de la musique. Évite les très gros MP3.

Des exemples sont fournis dans le dossier [`examples/`](./examples), dont
[`quiz-types-demo.json`](./examples/quiz-types-demo.json) qui montre chaque type et média.

---

## 🤖 Générer un quiz avec l'IA

Dans l'app, **« 🤖 Générer (IA) »** : indique un sujet, le nombre de thèmes/questions,
la difficulté et les types voulus. Trois façons de fournir la clé :

- **Fichier `.env` (recommandé, 1 clic, automatique)** — copie [`.env.example`](./.env.example)
  en `.env`, colle ta clé **OpenAI** dedans, et lance l'app **en mode serveur** (`npm start`).
  L'app lit `.env` au démarrage et la génération marche sans rien retaper. `.env` est **gitignoré**.
  Ordre de résolution de la clé : `.env` → clé saisie dans l'UI → saisie manuelle.
  - ⚠️ **Local uniquement.** Ne déploie **jamais** `.env` sur un hébergement public : `GET /.env`
    exposerait ta clé à tout le monde.
  - ⚠️ Le fichier n'est lisible qu'en **mode serveur**. En **double-clic** (`file://`), utilise l'UI.
- **Clé dans l'UI** — volet « 🔑 Clé API » : colle ta clé **OpenAI** (ou Anthropic).
  Elle reste **dans le navigateur de cet appareil** (localStorage). Sert de secours au mode double-clic.
- **Copier-coller (zéro clé)** — **« 📋 Copier le prompt »**, colle-le dans ChatGPT/Claude,
  puis réimporte le JSON obtenu via **« 📥 Importer un JSON »**.

Format de `.env` (OpenAI en priorité si les deux sont présents) :

```
OPENAI_API_KEY=sk-...
# ANTHROPIC_API_KEY=sk-ant-...
# AI_PROVIDER=openai
```

## 📚 Galerie, chargement par URL et partage

- **📚 Galerie** — liste de quiz publics chargée depuis un index JSON
  ([`examples/gallery.json`](./examples/gallery.json), modifiable). Un clic charge le quiz.
- **Charger depuis une URL** — colle le lien « raw » d'un fichier `.json` (GitHub/Gist…).
  Le serveur distant doit autoriser le **CORS**.
- **🔗 Lien de partage** (dans l'éditeur) — encode le quiz dans l'URL (`#q=…`) : ouvre le lien
  et le quiz se charge tout seul. Idéal pour les quiz légers (sans médias embarqués lourds).
- **Reprise de partie** — la partie en cours est sauvegardée automatiquement ; au retour, tu peux
  **▶️ Reprendre** ou démarrer une **🆕 nouvelle partie**.

## 🎮 Modes de jeu

Sur l'accueil, choisis comment se joue la partie :

- **🎲 Libre** — l'hôte attribue les points à l'équipe de son choix après chaque question.
- **🔄 Tour par tour** — les équipes jouent chacune leur tour. L'équipe active est mise en avant
  et pré-sélectionnée pour l'attribution ; le tour avance automatiquement après chaque question.
- **🔔 Buzzer** — le buzzer est armé d'office : la première équipe à appuyer sur sa touche
  (`1` à `6`) est mise en avant pour répondre.

## 🎛️ Chrono et buzzer

- **Chrono** — définis un chrono par défaut dans l'éditeur (ou le champ `chrono` du JSON) ;
  la valeur de points d'une question **décroît** tant que le temps tourne.
- **Buzzer** — pendant la partie, active **« 🔔 Buzzer »**. La première équipe qui appuie sur
  sa touche (`1` à `6`) est mise en avant pour l'attribution des points.

---

## 📁 Structure du projet

```
quiz-party/
├── index.html                     # L'application complète (tout est dedans)
├── examples/
│   ├── quiz-apero.json            # Exemple de quiz (texte + quelques types)
│   ├── quiz-media-exemple.json    # Exemple avec image + son (liens)
│   ├── quiz-types-demo.json       # Démo de tous les types + médias
│   └── gallery.json               # Index de la galerie
├── .env.example                   # Modèle pour .env (clés IA locales)
├── package.json                   # Scripts de lancement (serveur local)
├── .gitignore                     # .env est ignoré
└── README.md
```

## 📝 Licence

MIT — fais-en ce que tu veux.
