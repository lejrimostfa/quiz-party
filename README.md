# 🎉 Quiz Party

Un jeu de quiz **visuel et audio**, en équipes, pour jouer entre amis ou en famille.
Toute l'application tient dans **un seul fichier** : [`index.html`](./index.html) — aucune
installation, aucune base de données, aucun serveur obligatoire.

Plateau façon « Questions pour un champion » : une colonne par thème, des cases de
points selon la difficulté, un indice par question, un lecteur audio et l'affichage
d'images. Le comptage des points par équipe et le classement final sont automatiques.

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

```json
{
  "titre": "Quiz de Noël",
  "themes": [
    {
      "nom": "Blind test",
      "icone": "🎵",
      "questions": [
        {
          "difficulte": 2,
          "question": "Quel est ce tube ?",
          "reponse": "Last Christmas",
          "indice": "Wham!",
          "son": "https://.../extrait.mp3"
        },
        {
          "difficulte": 1,
          "question": "Quel est ce film ?",
          "reponse": "Le Père Noël est une ordure",
          "image": "https://.../photo.jpg",
          "imageReponse": "https://.../affiche.jpg"
        }
      ]
    }
  ]
}
```

| Champ          | Obligatoire | Description                                                        |
|----------------|:-----------:|-------------------------------------------------------------------|
| `titre`        | ✅          | Titre du quiz.                                                    |
| `themes`       | ✅          | Liste des thèmes (colonnes du plateau).                          |
| `nom`          | ✅          | Nom du thème.                                                     |
| `icone`        | ➖          | Emoji affiché en tête de colonne (ex. `🎬`).                      |
| `questions`    | ✅          | Liste des questions du thème.                                     |
| `difficulte`   | ➖          | 1 à 4 → fixe les points (1→10, 2→20, 3→30, 4→40). Défaut : 1.     |
| `question`     | ✅          | L'énoncé de la question.                                          |
| `reponse`      | ✅          | La bonne réponse.                                                 |
| `indice`       | ➖          | Coup de pouce facultatif.                                         |
| `points`       | ➖          | Force une valeur de points (sinon calculée depuis `difficulte`). |
| `image`        | ➖          | Image affichée avec la question (URL ou fichier embarqué).       |
| `son`          | ➖          | Extrait audio joué avec la question (URL ou fichier embarqué).   |
| `imageReponse` | ➖          | Image affichée au moment de révéler la réponse.                  |

### Liens (URL) ou fichiers embarqués ?
- **URL** : le fichier reste léger mais il faut une connexion internet pendant la partie.
- **Fichier embarqué** (via l'éditeur, encodé en base64 dans le JSON) : 100 % autonome,
  fonctionne hors ligne, se partage en un seul fichier — mais plus lourd, surtout avec
  de la musique. Évite les très gros MP3.

Des exemples sont fournis dans le dossier [`examples/`](./examples).

---

## 📁 Structure du projet

```
quiz-party/
├── index.html                     # L'application complète (tout est dedans)
├── examples/
│   ├── quiz-apero.json            # Exemple de quiz texte
│   └── quiz-media-exemple.json    # Exemple avec image + son (liens)
├── package.json                   # Scripts de lancement (serveur local)
├── .gitignore
└── README.md
```

## 📝 Licence

MIT — fais-en ce que tu veux.
