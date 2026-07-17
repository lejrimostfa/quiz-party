# 🎉 Quiz Party

Un **créateur et jeu de quiz** en équipes, pour les soirées entre amis.
Toute l'application tient dans **un seul fichier** : [`index.html`](./index.html) — aucune
installation, aucune base de données, aucun serveur obligatoire.

Deux entrées, une UX simple :

- **🛠️ Créateur** — crée des quiz **à la main ou avec l'IA** (texte **et génération d'images**),
  organisés en questionnaires.
- **▶️ Jouer** — crée les équipes, joue les questions **en linéaire par difficulté**, compte les
  points, avec **buzzer** et **timer**.

Une partie se joue sur **un écran partagé** (TV ou laptop), l'hôte anime.

---

## 🧩 Le modèle : quiz → thèmes → questionnaires → questions

Quatre niveaux :

```
QUIZ  « Soirée anniversaire »
 └ THÈME  « Histoire des samouraïs »
     └ Questionnaire 1  — un mode + des questions
     └ Questionnaire 2  — un mode + des questions
 └ THÈME  « Films des années 90 »
     └ Questionnaire 1 …
```

- Un **fichier = un quiz** qui contient plusieurs **thèmes** (topics).
- Chaque thème contient plusieurs **questionnaires** ; chaque questionnaire a **un mode de jeu** et
  peut mélanger plusieurs **types** de questions.
- Chaque **question** a une **difficulté** (qui fixe les points), un **type**, d'éventuels médias,
  et une **explication** (le topo affiché après la réponse).

**Le mode est fixé par le créateur, par questionnaire** (les joueurs ne le choisissent pas) :

- **🔄 Tour par tour** — on fait le tour de table ; l'équipe active est mise en avant.
- **🔢 Au choix** — l'équipe active choisit un **numéro** dans une grille et on lui pose la
  question attribuée à ce numéro, puis c'est au tour de l'équipe suivante.
- **🔔 Buzzer** — la première équipe à appuyer sur sa touche (`1` à `6`) répond.

**Points par difficulté** : 🎈 Facile **2** · 🎯 Moyen **5** · 🧠 Difficile **10** · 🔥 Expert **20**.
Avec un **timer** actif, la valeur décroît de 100 % à 50 % pendant le décompte.

---

## 🚀 Lancer le jeu

### Le plus simple
Double-clique sur `index.html`. Le jeu marche **hors ligne** si tes médias sont embarqués.

### Via un petit serveur (recommandé)
```bash
npm start                       # http://localhost:3000 (python, liste le dossier quizzes/)
```
Le mode serveur est **nécessaire** pour : lire `.env` (clé IA), charger des quiz par lien, et
surtout **lister automatiquement le dossier `quizzes/`** (la bibliothèque). `npm start` utilise
`python3 -m http.server`, qui expose le listing du dossier — dépose un `.json` dans `quizzes/`
et il apparaît tout seul.

---

## ✍️ Créer un quiz (mode Créateur)

Dans **🛠️ Créateur**, on navigue **par profondeur** (fil d'Ariane en haut) — à chaque niveau on ne
voit que ce niveau, sous forme de cards :

```
📋 Mon quiz         → cards des THÈMES         + ＋ thème
📋 › 📗 Thème        → cards des QUESTIONNAIRES + ＋ questionnaire
📋 › 📗 › 🗂️ Quest.  → liste des QUESTIONS      + ＋ question
```

On peut aussi **partir d'un quiz existant** (menu déroulant alimenté par le dossier `quizzes/`).
Chaque questionnaire a un **titre**, un **mode** et un **chrono**. Trois façons de le remplir :

1. **À la main** — éditeur de question : type, difficulté, réponse, **explication**, options,
   médias (image / son / vidéo / **YouTube** / lien).
2. **🤖 Générer un questionnaire (IA)** — c'est volontairement minimal : choisis un **sujet**, un
   **type** (mixte ou un type précis), un **mode** et le **nombre de questions**, puis « ✨ Générer ».
   Le questionnaire s'ajoute au thème ; tu peux ensuite **modifier ou supprimer** chaque question.
   L'IA produit le bon style (paliers, explications, emoji-rebus) et **n'invente pas d'URL** de média.
3. **📝 Importer depuis texte (IA)** — colle un quiz écrit à la main (réponses + explication après
   « — », QCM `a) b) c)`, Vrai/Faux) → l'IA le **structure** en un questionnaire.

Puis **▶️ Jouer ce thème**, **💾 Exporter (.json)** ou **🔗 Lien de partage**.

### Types de questions
`reveal` (réponse libre / emoji-rebus / « quel est ce son ? »), `choix` (QCM), `multi`
(plusieurs bonnes réponses), `vraifaux`, `texte` (correction souple), `estimation` (le plus
proche gagne).

### 🖼️ Génération d'images (IA)
Dans l'éditeur d'une question, onglet image **IA** : décris l'image et clique **« Générer »**
(API **OpenAI Images**, modèle `gpt-image-1` par défaut).
⚠️ Les images générées sont **illustratives**, pas des photos réelles (peu fiable pour « identifie
ce monument précis ») ; chaque génération **coûte** ; une image en base64 **alourdit** le JSON.
Le **son** (YouTube) reste à coller à la main.

---

## 🤖 Clé API pour l'IA

Trois façons de fournir la clé (OpenAI par défaut) :

- **Fichier `.env` (recommandé)** — copie [`.env.example`](./.env.example) en `.env`, colle ta clé
  **OpenAI**, lance en **mode serveur** (`npm start`). Lu au démarrage. `.env` est **gitignoré**.
  Ordre : `.env` → clé de l'UI (localStorage) → saisie manuelle.
  - ⚠️ **Local uniquement.** Ne déploie **jamais** `.env` (`GET /.env` = fuite). Illisible en
    double-clic (`file://`) → utilise l'UI dans ce cas.
- **Clé dans l'UI** — volet « 🔑 Clé API » de la fenêtre IA (stockée sur cet appareil).
- **Copier-coller (zéro clé)** — bouton « 📋 Copier le prompt », colle-le dans ChatGPT/Claude,
  puis charge le JSON obtenu.

Format de `.env` :
```
OPENAI_API_KEY=sk-...
# ANTHROPIC_API_KEY=sk-ant-...   (texte uniquement ; les images nécessitent OpenAI)
```

---

## 🎮 Comment jouer

1. **▶️ Jouer** → charge un thème (galerie, fichier, URL, ou celui que tu viens de créer).
2. Nomme tes équipes (jusqu'à 6).
3. **Commencer** : on joue questionnaire par questionnaire, questions **regroupées par difficulté**.
   Selon le **mode du questionnaire** : tour par tour, au choix (grille de numéros), ou buzzer.
4. Pour chaque question : média + réponse → **Révéler** (réponse + **explication**) → attribuer.
5. Le classement final s'affiche à la fin. La partie en cours est **sauvegardée** (reprise possible).

---

## 📚 Bibliothèque & parcours (50-100 questions)

Dans **▶️ Jouer → 📚 Bibliothèque** : l'app **liste automatiquement** tous les `.json` du dossier
[`quizzes/`](./quizzes) (aucun ajout manuel). **Coche** les quiz que tu veux enchaîner, puis
**« ✅ Composer le parcours »** : leurs questionnaires sont mis bout à bout pour former une session
de la longueur que tu veux (par ex. 50 à 100 questions, de catégories et modes variés). Le total de
questions cochées s'affiche en direct.

- Pour ajouter un quiz : dépose son `.json` dans `quizzes/` — il apparaît au prochain scan.
- Fallback : si le serveur ne liste pas les dossiers, l'app lit `quizzes/index.json` (liste de
  fichiers). En double-clic (`file://`), utilise plutôt « Charger un JSON » ou l'URL.
- **URL** — dans la bibliothèque, « Charger un seul fichier depuis une URL » (lien « raw » ; CORS requis).
- **🔗 Lien de partage** — encode le thème dans l'URL (`#q=…`) ; idéal pour les thèmes légers.

---

## 📄 Format JSON

```json
{
  "titre": "Soirée anniversaire",
  "themes": [
    {
      "titre": "Histoire des samouraïs",
      "questionnaires": [
        {
          "titre": "Échauffement",
          "mode": "tour",
          "chrono": 0,
          "questions": [
            { "type": "choix", "difficulte": 1, "question": "Arme emblématique du samouraï ?",
              "options": ["Katana", "Nunchaku", "Fléau"], "correct": 0,
              "explication": "Le sabre courbe japonais." },
            { "type": "reveal", "difficulte": 2, "question": "🕵️‍♂️📜🇺🇸",
              "reponse": "Watergate", "explication": "A mené à la chute de Nixon." }
          ]
        }
      ]
    }
  ]
}
```

| Niveau        | Champ         | Description                                                                 |
|---------------|---------------|-----------------------------------------------------------------------------|
| Quiz          | `titre`       | Nom du quiz (obligatoire).                                                  |
| Quiz          | `themes`      | Liste des thèmes (obligatoire).                                             |
| Thème         | `titre`       | Nom du thème (topic).                                                       |
| Thème         | `questionnaires` | Liste des questionnaires du thème.                                       |
| Questionnaire | `titre`       | Nom du questionnaire.                                                       |
| Questionnaire | `mode`        | `tour` (défaut) · `pick` (au choix) · `buzzer` — **imposé aux joueurs**.    |
| Questionnaire | `chrono`      | Timer par défaut en secondes (0 = off).                                    |
| Question      | `type`        | `reveal` (défaut) · `choix` · `multi` · `vraifaux` · `texte` · `estimation`.|
| Question      | `difficulte`  | 1-4 → points (2/5/10/20).                                                  |
| Question      | `question`    | L'énoncé (texte ou emojis).                                                |
| Question      | `explication` | Le topo affiché après la réponse.                                          |
| Question      | `reponse` / `options`+`correct` / `valeur` | Selon le type.                                |
| Question      | `image` · `son` · `video` · `youtube` (+`ytStart`/`ytEnd`) · `lien` · `imageReponse` | Médias. |

> **Rétro-compatible** : les anciens formats sont **migrés automatiquement** au chargement —
> un fichier v4 `{ "questionnaires": [...] }` est regroupé par catégorie en thèmes ; un fichier
> v2/v3 `{ "themes": [{ "nom", "questions" }] }` devient un thème à un questionnaire (mode tour).

Des exemples sont dans [`examples/`](./examples), dont
[`theme-scandales.json`](./examples/theme-scandales.json) (3 questionnaires, modes variés,
emoji-rebus, blind test).

---

## 📁 Structure du projet

```
quiz-party/
├── index.html                     # L'application complète (Créateur + Jouer)
├── quizzes/                       # 📚 Bibliothèque : dépose tes .json ici (listés auto)
│   ├── scandales.json
│   ├── cinema-musique.json
│   ├── geo-histoire.json
│   └── index.json                 # Fallback si le serveur ne liste pas les dossiers
├── examples/                      # Exemples / démos (formats v2/v3/v4)
│   ├── theme-scandales.json
│   ├── quiz-apero.json
│   └── quiz-types-demo.json
├── .env.example                   # Modèle pour .env (clé IA locale)
├── package.json
├── .gitignore                     # .env est ignoré
└── README.md
```

## 📝 Licence

MIT — fais-en ce que tu veux.
