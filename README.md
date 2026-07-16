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

## 🧩 Le modèle : thème → questionnaires → questions

- Un **fichier = un thème** (ex. « Soirée culture »).
- Un thème contient plusieurs **questionnaires**, chacun avec sa **catégorie**, son **mode de jeu**
  et ses questions.
- Chaque **question** a une **difficulté** (qui fixe les points), un **type**, d'éventuels médias,
  et une **explication** (le petit topo affiché après la réponse).

**Le mode de jeu est fixé par le créateur, par questionnaire** (les joueurs ne le choisissent pas) :

- **🎲 Libre** — l'hôte attribue les points à l'équipe de son choix.
- **🔄 Tour par tour** — l'équipe active est mise en avant ; le tour tourne après chaque question.
- **🔔 Buzzer** — la première équipe à appuyer sur sa touche (`1` à `6`) répond.

**Points** = difficulté : 🎈 Facile 10 · 🎯 Moyen 20 · 🧠 Difficile 30 · 🔥 Expert 40.
Avec un **timer** actif, la valeur décroît de 100 % à 50 % pendant le décompte.

---

## 🚀 Lancer le jeu

### Le plus simple
Double-clique sur `index.html`. Le jeu marche **hors ligne** si tes médias sont embarqués.

### Via un petit serveur (recommandé pour l'IA et la galerie)
```bash
npm start                       # http://localhost:3000
# ou
python3 -m http.server 8000     # http://localhost:8000
```
Le mode serveur est **nécessaire** pour lire `.env` (clé IA) et charger des quiz par lien.

---

## ✍️ Créer un quiz (mode Créateur)

Dans **🛠️ Créateur** : donne un titre au thème, ajoute des **questionnaires** (titre, catégorie,
icône, **mode**, chrono), puis des **questions**. Trois façons de remplir un questionnaire :

1. **À la main** — éditeur de question : type, difficulté, réponse, **explication**, options,
   médias (image / son / vidéo / **YouTube** / lien).
2. **🤖 Générer un questionnaire (IA)** — donne un sujet, un mode, le nombre de questions et les
   types voulus. L'IA produit un questionnaire **dans le bon style** (paliers de difficulté,
   explications, quelques emoji-rebus). Elle **n'invente pas d'URL** de média.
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
   Selon le **mode du questionnaire** : attribution libre, tour par tour, ou buzzer.
4. Pour chaque question : média + réponse → **Révéler** (réponse + **explication**) → attribuer.
5. Le classement final s'affiche à la fin. La partie en cours est **sauvegardée** (reprise possible).

---

## 📚 Galerie, URL et partage

- **📚 Galerie** — thèmes publics depuis un index JSON ([`examples/gallery.json`](./examples/gallery.json)).
- **URL** — colle le lien « raw » d'un `.json` (CORS requis côté serveur distant).
- **🔗 Lien de partage** — encode le thème dans l'URL (`#q=…`) ; idéal pour les thèmes légers.

---

## 📄 Format JSON

```json
{
  "titre": "Soirée culture & scandales",
  "questionnaires": [
    {
      "titre": "Scandales & histoire",
      "categorie": "Culture générale",
      "icone": "🕵️",
      "mode": "libre",
      "chrono": 0,
      "questions": [
        { "type": "choix", "difficulte": 1, "question": "Quelle centrale a explosé en 1986 ?",
          "options": ["Fukushima", "Tchernobyl", "Three Mile Island"], "correct": 1,
          "explication": "La pire catastrophe nucléaire civile." },
        { "type": "reveal", "difficulte": 2, "question": "🕵️‍♂️📜🇺🇸",
          "reponse": "Watergate", "explication": "A mené à la chute de Nixon." }
      ]
    }
  ]
}
```

| Niveau        | Champ         | Description                                                                 |
|---------------|---------------|-----------------------------------------------------------------------------|
| Thème         | `titre`       | Titre du thème (obligatoire).                                               |
| Thème         | `questionnaires` | Liste des questionnaires (obligatoire).                                  |
| Questionnaire | `titre` · `categorie` · `icone` | Identité du questionnaire.                                |
| Questionnaire | `mode`        | `libre` (défaut) · `tour` · `buzzer` — **imposé aux joueurs**.              |
| Questionnaire | `chrono`      | Timer par défaut en secondes (0 = off).                                    |
| Question      | `type`        | `reveal` (défaut) · `choix` · `multi` · `vraifaux` · `texte` · `estimation`.|
| Question      | `difficulte`  | 1-4 → points (10/20/30/40).                                                |
| Question      | `question`    | L'énoncé (texte ou emojis).                                                |
| Question      | `explication` | Le topo affiché après la réponse.                                          |
| Question      | `reponse` / `options`+`correct` / `valeur` | Selon le type.                                |
| Question      | `image` · `son` · `video` · `youtube` (+`ytStart`/`ytEnd`) · `lien` · `imageReponse` | Médias. |

> **Rétro-compatible** : les anciens fichiers `{ "themes": [...] }` (v2/v3) sont **migrés
> automatiquement** — chaque ancien thème devient un questionnaire en mode libre.

Des exemples sont dans [`examples/`](./examples), dont
[`theme-scandales.json`](./examples/theme-scandales.json) (3 questionnaires, modes variés,
emoji-rebus, blind test).

---

## 📁 Structure du projet

```
quiz-party/
├── index.html                     # L'application complète (Créateur + Jouer)
├── examples/
│   ├── theme-scandales.json       # Thème v4 de référence (3 questionnaires)
│   ├── quiz-apero.json            # Ancien format (migré auto)
│   ├── quiz-types-demo.json       # Démo des types de questions
│   └── gallery.json               # Index de la galerie
├── .env.example                   # Modèle pour .env (clé IA locale)
├── package.json
├── .gitignore                     # .env est ignoré
└── README.md
```

## 📝 Licence

MIT — fais-en ce que tu veux.
