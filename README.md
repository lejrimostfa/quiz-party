# 🎉 Quiz Party

Un **créateur et jeu de quiz** en équipes, pour les soirées entre amis.
Toute l'application tient dans **un seul fichier** : [`index.html`](./index.html) — aucune
installation, aucune base de données, aucun serveur obligatoire.

Trois entrées, une UX simple :

- **🛠️ Créateur** — crée des quiz **à la main ou avec l'IA** (texte **et génération d'images**),
  organisés en thèmes. Un bouton **💾 Enregistrer** garde le brouillon dans le navigateur.
- **▶️ Jouer** — crée les équipes, joue les questions et compte les points sur l'échelle
  **Cash / Carré / Duo** (l'équipe parie avant de répondre), avec **buzzer** et **timer**.
- **🏆 Classement** — le **palmarès des équipes** au fil des parties : chaque partie terminée est
  enregistrée localement (victoires, parties jouées, total de points, record), avec l'historique
  des dernières parties.

Une partie se joue sur **un écran partagé** (TV ou laptop), l'hôte anime.

---

## 🧩 Le modèle : quiz → thèmes → questions

Trois niveaux :

```
QUIZ  « Quizz d'anniversaire »
 └ THÈME  « Histoire »  — un mode + des questions
 └ THÈME  « Géo »       — un mode + des questions
 └ THÈME  « Films »     — un mode + des questions
```

- Un **fichier = un quiz** (l'événement : « Quizz entre potes », « Quizz d'anniversaire »).
- Un quiz contient plusieurs **thèmes** (le sujet : histoire, géo, films…). Chaque thème a **un
  mode de jeu** et ses questions ; il peut mélanger plusieurs **types** de questions.
- Chaque **question** a un **type** (qui fixe les paliers de points), une **difficulté** (une prime
  qui s'ajoute), d'éventuels médias, et une **explication** (le topo affiché après la réponse).

**Le mode est fixé par le créateur, par thème** (les joueurs ne le choisissent pas) :

- **🔄 Tour par tour** — on fait le tour de table ; l'équipe active est mise en avant.
- **🔢 Au choix** — l'équipe active choisit un **numéro** dans une grille et on lui pose la
  question attribuée à ce numéro, puis c'est au tour de l'équipe suivante.
- **🔔 Buzzer** — la première équipe à appuyer sur sa touche (`1` à `6`) répond.

### Les points : l'échelle Cash / Carré / Duo

**L'équipe annonce à quel prix elle joue _avant_ de répondre.** C'est elle qui décide, et la valeur
ne fait que descendre — jamais remonter.

- **💰 Cash — 10 pts** : elle répond **sans voir les propositions**.
- **🔲 Carré — 5 pts** : elle répond **après avoir vu les 4 propositions**.
- **⚖️ Duo — 3 pts** : un **joker** retire **2 mauvaises** propositions, il en reste 2.

Tant qu'elle n'a pas répondu, elle peut redescendre d'un palier (« on ne trouve pas, montre-nous
les 4 »). Le joker Duo est **libre** : son coût, ce sont les points.

**La difficulté n'est plus qu'une prime** qui s'ajoute au palier : 🎈 Facile **+0** · 🎯 Moyen **+1** ·
🧠 Difficile **+2** · 🔥 Expert **+4**.

|          | Facile | Moyen | Difficile | Expert |
|----------|:------:|:-----:|:---------:|:------:|
| 💰 Cash  | 10 | 11 | 12 | 14 |
| 🔲 Carré | 5  | 6  | 7  | 9  |
| ⚖️ Duo   | 3  | 4  | 5  | 7  |

**Les paliers disponibles dépendent du type** (l'éditeur les affiche pour chaque question) :

| Type | Paliers | Pourquoi |
|---|---|---|
| `reveal`, `texte`, `estimation` | Cash | pas de propositions par nature |
| `choix` (4 options) | Cash → Carré → Duo | le cas nominal |
| `choix` (3 options) | Cash → Carré | retirer 2 mauvaises ne laisserait que la bonne |
| `choix` (2 options) | Duo | c'est déjà un duo |
| `multi` | Cash → Carré | éliminer casserait les bonnes réponses multiples |
| `vraifaux` | Duo | 2 propositions = 50 % = c'est un duo |

En **mode buzzer**, l'échelle devient une **enchère descendante** : personne ne buzze à 10 →
l'animateur ouvre les 4 propositions (5 pts) → puis le Duo (3 pts). Descendre annule le buzz en
cours, l'enchère repart.

Le **timer**, lui, ne touche plus aux points : c'est une simple **deadline**.

---

## 🚀 Lancer le jeu

### Le plus simple
Double-clique sur `index.html`. Le jeu marche **hors ligne** si tes médias sont embarqués.

### Via un petit serveur (recommandé)
```bash
npm start                       # http://127.0.0.1:3000 (python, liste le dossier quizzes/)
npm run start:lan               # idem mais accessible depuis le réseau local (pour jouer sur une TV)
```
Le mode serveur est **nécessaire** pour : lire `.env` (clé IA), charger des quiz par lien,
**lister automatiquement le dossier `quizzes/`** (la bibliothèque), et **enregistrer directement**
tes quiz sur le disque (voir plus bas). `npm start` écoute sur **`127.0.0.1`** exprès : l'API
d'écriture de fichiers exige une adresse « sécurisée » (`localhost`/`127.0.0.1`) — **pas** `[::]`,
`0.0.0.0`, ni une IP réseau. Ouvre donc bien **http://localhost:3000** (ou `127.0.0.1:3000`).

### 💾 Enregistrer sans déplacer de fichier (Chrome/Edge)
Dans le Créateur, **« 💾 Enregistrer (fichier) »** écrit **directement** dans le fichier choisi.
Au 1er clic, sélectionne (ou crée) le `.json` **dans `quizzes/`** ; ensuite chaque sauvegarde — et
l'**auto-save** — écrit sur le disque, **sans rien déplacer à la main**. Le fichier est mémorisé et
rebranché automatiquement à la réouverture. Sur **Safari/Firefox** (pas d'API), repli = le `.json`
est téléchargé, à déposer dans `quizzes/`.

---

## ✍️ Créer un quiz (mode Créateur)

Dans **🛠️ Créateur**, on navigue **par profondeur** (fil d'Ariane en haut) — à chaque niveau on ne
voit que ce niveau, sous forme de cards :

```
🎉 Mon quiz        → cards des THÈMES     + ＋ thème
🎉 › 📗 Thème       → mode + chrono + liste des QUESTIONS + ＋ question
```

On peut aussi **partir d'un quiz existant** (menu déroulant alimenté par le dossier `quizzes/`).
Chaque thème a un **titre**, un **mode** et un **chrono**. Trois façons de le remplir :

1. **À la main** — éditeur de question : type, difficulté, réponse, **explication**, options,
   médias (image / son / vidéo / **YouTube** / lien).
2. **🤖 Générer un thème (IA)** — c'est volontairement minimal : choisis un **sujet**, un
   **type** (mixte ou un type précis), un **mode**, une **difficulté** (variées en paliers,
   **🎲 aléatoire/surprise**, ou un niveau imposé) et le **nombre de questions**, puis « ✨ Générer ».
   Le prompt inclut une **liste compressée** des énoncés déjà présents pour que l'IA **évite les
   redondances** (en plus du filtre client). En mode **surprise**, la difficulté reste **cachée
   jusqu'à l'ouverture** de la question (voir plus bas).
   Le thème s'ajoute au quiz ; tu peux ensuite **modifier ou supprimer** chaque question — dont sa
   **difficulté**, via un sélecteur **coloré** (🟢 Facile / 🔵 Moyen / 🟠 Difficile / 🔴 Expert).
   Les questions générées qui **existent déjà** dans le quiz en cours sont **filtrées automatiquement**
   (comparaison de texte normalisée, côté navigateur, **sans coût de tokens**) ; le nombre de doublons
   ignorés est indiqué.
   L'IA produit le bon style (paliers, explications, emoji-rebus) et **n'invente pas d'URL** de média.
   Types spéciaux « à deviner » : **🧩 Rébus emoji**, **📸 Image** (l'IA fournit un `imageQuery` →
   l'image Wikipédia sert d'énigme), **🎧 Son / blind test** et **🎬 Vidéo** (l'IA donne la réponse
   et un `youtube` **vide** que l'hôte complète). Tous sont des questions `reveal` avec média.
3. **📝 Importer depuis texte (IA)** — colle un quiz écrit à la main (réponses + explication après
   « — », QCM `a) b) c)`, Vrai/Faux) → l'IA le **structure** en un thème.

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

### 🎧 Lecteur YouTube
Le lecteur masque le titre de la vidéo (et l'image entière sur une question 🎧) pour ne pas
vendre la mèche. Sous le lecteur : une **barre de position** pour zapper directement au passage
intéressant, et un lien **↗ YouTube** toujours disponible.

⚠️ **Toutes les vidéos ne sont pas intégrables.** Beaucoup de clips officiels (chaînes VEVO,
labels) interdisent la lecture hors de youtube.com : le lecteur renvoie l'erreur `150`/`101`.
Dans ce cas la carte l'affiche noir sur blanc (« Le propriétaire interdit la lecture hors de
YouTube ») **dès l'ouverture de la question**, avant même d'appuyer sur Écouter — vérifie tes
extraits avant la soirée et remplace-les par un upload tiers (lyric video, reprise, chaîne
non-officielle).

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

1. **▶️ Jouer** → la bibliothèque s'affiche : clique le quiz à jouer (ou charge un fichier / une URL).
2. Nomme tes équipes (jusqu'à 6).
3. **Commencer** : on joue thème par thème, questions **de la plus facile à la plus difficile**
   (sauf en mode **🎲 surprise** — voir ci-dessous). Selon le **mode du thème** : tour par tour,
   au choix (grille de numéros), ou buzzer.
4. Pour chaque question : l'énoncé s'affiche **sans les propositions**. L'équipe annonce son
   **palier** (Cash / Carré / Duo), tu cliques dessus → **Révéler** (réponse + **explication**)
   → attribuer les points du palier atteint.
5. **Sons** : 👏 applaudissements quand une équipe marque, 🔔 buzz quand c'est raté (synthétisés,
   aucun fichier). Bouton **🔊/🔇** dans les contrôles pour couper.
6. Le **⏱️ chrono est réglable en direct** (boutons **−/＋**, `↺` pour revenir au réglage du thème) :
   l'hôte peut durcir ou faciliter le temps de réponse en cours de partie, même si le thème n'avait
   pas de chrono. Le réglage vaut pour les questions suivantes et survit à une reprise.
7. **🎲 Difficulté surprise** (option du thème, activable à la création ou via la difficulté
   « aléatoire » de l'IA) : les questions **ne sont pas rangées** du plus facile au plus difficile,
   les **points sont masqués** sur le plateau « au choix », et **la couleur/le niveau ne se révèlent
   qu'à l'ouverture** de la question. Les joueurs ne savent pas à l'avance ce qui est difficile.
8. Le classement final s'affiche à la fin. La partie en cours est **sauvegardée** (reprise possible).

---

## 📚 Bibliothèque

**La bibliothèque _est_ l'écran Jouer.** Il n'y a pas de quiz par défaut : à l'ouverture, l'app
**liste automatiquement** tous les `.json` du dossier [`quizzes/`](./quizzes) (aucun ajout manuel),
avec leur nombre de thèmes, de questions et leurs modes. **Un clic choisit le quiz**, la carte
bascule sur son détail, et « ↩︎ Changer de quiz » ramène à la liste.

Pas besoin de composer quoi que ce soit en amont : si le quiz a plusieurs thèmes, tu choisis
lesquels jouer et dans quel ordre **sur le plateau de thèmes, en cours de partie**. Pour bâtir une
soirée à partir de plusieurs sources, assemble tes thèmes une bonne fois dans le **🛠️ Créateur**.

Si le dossier est vide ou que tu es en `file://` (sans serveur), la liste est vide : utilise
**📂 Charger un .json**, l'**URL**, ou **🎲 Essayer l'exemple** (un petit quiz de démo intégré au
code, pour voir à quoi ça ressemble).

- Pour ajouter un quiz : dépose son `.json` dans `quizzes/` — il apparaît au prochain scan.
- 🗑️ **retire un quiz de la liste** sans rien effacer : le `.json` reste dans le dossier, seul
  l'affichage change. Un bandeau « 🙈 N quiz retirés · Tout réafficher » permet de revenir en
  arrière. Pour supprimer un quiz pour de bon, efface le fichier à la main.
- Fallback : si le serveur ne liste pas les dossiers, l'app lit `quizzes/index.json` (liste de
  fichiers). En double-clic (`file://`), utilise plutôt « Charger un JSON » ou l'URL.
- **URL** — dans la bibliothèque, « Charger un seul fichier depuis une URL » (lien « raw » ; CORS requis).
- **🔗 Lien de partage** — encode le thème dans l'URL (`#q=…`) ; idéal pour les thèmes légers.

---

## 📄 Format JSON

```json
{
  "titre": "Quizz d'anniversaire",
  "themes": [
    {
      "titre": "Histoire",
      "mode": "tour",
      "chrono": 0,
      "questions": [
        { "type": "choix", "difficulte": 1, "question": "Arme emblématique du samouraï ?",
          "options": ["Katana", "Nunchaku", "Fléau"], "correct": 0,
          "explication": "Le sabre courbe japonais." },
        { "type": "reveal", "difficulte": 2, "question": "🕵️‍♂️📜🇺🇸",
          "reponse": "Watergate", "explication": "A mené à la chute de Nixon." }
      ]
    },
    { "titre": "Cinéma", "mode": "buzzer", "chrono": 15, "questions": [ ... ] }
  ]
}
```

| Niveau   | Champ         | Description                                                                 |
|----------|---------------|-----------------------------------------------------------------------------|
| Quiz     | `titre`       | Nom du quiz (obligatoire).                                                  |
| Quiz     | `themes`      | Liste des thèmes (obligatoire).                                             |
| Thème    | `titre`       | Nom du thème / sujet (histoire, géo, films…).                              |
| Thème    | `mode`        | `tour` (défaut) · `pick` (au choix) · `buzzer` — **imposé aux joueurs**.    |
| Thème    | `chrono`      | Timer par défaut en secondes (0 = off) — **réglable en direct** en partie.  |
| Thème    | `surprise`    | `true` = difficulté masquée jusqu'à l'ouverture (pas de tri, points cachés). |
| Thème    | `questions`   | Liste des questions du thème.                                              |
| Question | `type`        | `reveal` (défaut) · `choix` · `multi` · `vraifaux` · `texte` · `estimation`.|
| Question | `difficulte`  | 1-4 → prime ajoutée au palier (+0/+1/+2/+4). Sert aussi au tri et à l'affichage. |
| Question | `question`    | L'énoncé (texte ou emojis).                                                |
| Question | `explication` | Le topo affiché après la réponse.                                          |
| Question | `reponse` / `options`+`correct` / `valeur` | Selon le type.                                |
| Question | `image` · `son` · `video` · `youtube` (+`ytStart`/`ytEnd`) · `lien` · `imageReponse` | Médias. |

> **Rétro-compatible** : les anciens formats sont **migrés automatiquement** au chargement —
> un fichier avec `questionnaires` est aplati (chaque questionnaire devient un thème) ; un
> fichier v2/v3 `{ "themes": [{ "nom", "questions" }] }` devient un thème en mode tour.

La **bibliothèque** [`quizzes/`](./quizzes) est vide au départ : dépose tes propres `.json`
dedans (au format ci-dessus) et ils apparaissent automatiquement. Des exemples de format sont
dans [`examples/`](./examples).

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
