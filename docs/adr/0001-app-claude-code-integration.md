# ADR 0001 — Intégration entre l'application locale et Claude Code

- **Statut** : accepté
- **Date** : 2026-12-01

## Contexte

L'architecture du projet est hybride :
- une **application locale** (interface, sans IA) ;
- des **agents IA** qui tournent dans **Claude Code**, avec l'abonnement de l'utilisateur·rice.

Il faut décider comment la personne passe de l'une à l'autre, si l'application peut déclencher l'IA elle-même, et comment les agents sont découpés.

### Agents du MVP

Les comportements attendus de chaque agent (ton, règles de rédaction, parcours) sont décrits dans [`docs/vision.md`](../vision.md). On ne retient ici que leur rôle et leurs flux de données.

- **`interview_ai`**
  - Rôle : entretien d'onboarding, uniquement.
  - Entrées : CV et lettres de motivation existants, entretien avec la personne.
  - Sorties : `profil.md` et `experiences.yaml` (versions finales). Ces deux fichiers servent de contexte commun à tous les autres agents.
- **`brief_ai`** (1ʳᵉ étape de `/tri`)
  - Rôle : récupérer le texte de chaque offre, puis en faire un brief factuel. Chaque offre n'est traitée qu'une fois.
  - Entrées : liens des offres en attente (Google Sheets). Le texte est collé par la personne si la récupération échoue.
  - Sorties : texte et brief de chaque offre.
- **`scorer_ai`** (2ᵉ étape de `/tri`)
  - Rôle : noter chaque offre, expliquer son raisonnement et produire le classement.
  - Entrées : briefs des offres, `profil.md`, `experiences.yaml`.
  - Sorties : score expliqué et classement.
- **`cv_tailor_ai`**
  - Rôle : personnalisation légère du CV pour une offre retenue.
  - Entrées : `profil.md`, `experiences.yaml`, brief de l'offre.
  - Sorties : en-tête proposé et sélection pré-cochée, que la personne valide dans l'application avant de générer le CV avec Typst.
- **`letter_coach_ai`** (anciennement `career_manager_ai`)
  - Rôle : accompagner la rédaction de la lettre de motivation.
  - Entrées : `profil.md`, `experiences.yaml`, brief de l'offre, brouillon de la personne.
  - Sorties : plan, angles, questions, squelette de lettre, relectures.

### Contraintes qui s'appliquent

- **Zéro coût** au-delà de l'abonnement Claude **Pro** : l'API Anthropic payante est interdite. Toute l'utilisation doit tenir dans les limites d'un abonnement Pro, sans supposer un abonnement Max.
- **Qualité de l'accompagnement avant tout.** `interview_ai` et `letter_coach_ai` sont la valeur ajoutée du produit. La qualité de l'entretien et de l'accompagnement de la lettre passe avant le confort.
- **Confort d'utilisation** : faire un maximum de choses depuis l'application. Ce critère passe après les deux précédents. Il est acceptable que l'application dise simplement « va dans Claude Code et tape telle commande ».

### Règles d'usage de Claude en date du 2026-12-01

- L'usage **interactif** de Claude Code compte dans les limites normales de l'abonnement.
- Depuis le 15 juin 2026, l'usage **headless** (`claude -p`, Agent SDK) puise dans une **enveloppe mensuelle séparée et plafonnée**. Une fois l'enveloppe épuisée, l'usage s'arrête, ou il est facturé si l'« usage supplémentaire » est activé.
- Une application tierce n'a **pas le droit** d'utiliser la connexion claude.ai de l'utilisateur·rice pour envoyer ses propres requêtes. Ce serait interdit par les conditions d'Anthropic.
- Ces règles ont changé plusieurs fois en 2026.

## Options étudiées

### 1. Comment déclencher l'IA

**A. La personne bascule elle-même dans Claude Code (interactif).** L'application affiche un guide, par exemple « Ouvre Claude Code et tape `/interview` ». Ensuite, elle relit les fichiers et Google Sheets mis à jour.
- ➕ Aucun coût en plus de l'abonnement, et conforme aux conditions d'utilisation.
- ➕ **Meilleure qualité** : conversation longue et adaptative, accès naturel aux fichiers et aux commandes, et la personne peut recadrer l'agent en direct.
- ➕ C'est cohérent avec la distribution prévue des agents sous forme de plugin Claude Code.
- ➖ Il faut changer de fenêtre : c'est moins confortable.

**B. L'application lance Claude Code en arrière-plan (`claude -p`).**
- ➕ Plus confortable : tout se passe depuis l'application.
- ➖ L'enveloppe headless est plafonnée et peut être épuisée par un tri sur beaucoup d'offres. Si l'usage supplémentaire est activé, **ça peut coûter de l'argent**.
- ➖ Si une variable `ANTHROPIC_API_KEY` traîne sur la machine, les appels sont facturés à l'API.
- ➖ Ça repose sur une politique d'Anthropic instable : c'est fragile pour le cœur du produit.

**C. Le chat de l'entretien est intégré dans l'application (headless, tour par tour).**
- ➕ Expérience « tout-en-un ».
- ➖ Mêmes risques de coût et de politique que l'option B.
- ➖ **Moins bonne qualité** : contexte moins riche, gestion des fichiers moins naturelle, risque de coupure.

### 2. Brief et score : un agent ou deux

**Deux agents (`brief_ai` puis `scorer_ai`) enchaînés dans une seule commande `/tri`.**
- ➕ Le brief est fait une seule fois par offre, alors que le score peut être recalculé sans rescraper, par exemple si le profil évolue.
- ➕ Chaque agent a une consigne courte et ciblée (extraction factuelle d'un côté, jugement de l'autre) : meilleure qualité et moins de consommation.
- ➖ Deux agents à maintenir.

**Un seul agent qui fait tout.**
- ➕ Plus simple.
- ➖ La consigne est plus longue et mélange les deux tâches. Pour recalculer un score, il faut tout relancer.

### 3. Où arrivent les retours de `letter_coach_ai`

**R1. Uniquement dans le chat Claude Code.**
- ➕ Très simple à construire.
- ➖ Allers-retours pénibles entre les fenêtres, retours perdus à la fermeture, pas d'historique.

**R2. Dans le chat et dans des fichiers affichés à côté de l'éditeur de l'application.**
- ➕ On corrige avec les retours sous les yeux, historique des relectures, reprise possible plus tard.
- ➖ Formats de fichiers à définir, affichage côte à côte à construire.

**R3. Tout dans VS Code / Claude Code** (l'éditeur de l'application n'est plus utilisé).
- ➕ Pas de changement de fenêtre pendant la boucle.
- ➖ Déroutant pour une personne non technique, et contraire à « faire un maximum dans l'application ».

## Décision

1. **Option A : Claude Code est utilisé uniquement en mode interactif.** Tous les agents se lancent depuis Claude Code. **L'application n'exécute jamais d'IA.** Elle lit et écrit des fichiers locaux et Google Sheets, et elle **guide** la personne vers Claude Code en lui indiquant la commande à taper. Le mode headless est écarté pour le MVP. On pourra le reconsidérer plus tard dans un nouvel ADR, si la politique d'Anthropic se stabilise.
2. **Brief et score : deux agents**, `brief_ai` puis `scorer_ai`, enchaînés dans une seule commande `/tri`.
3. **Retours de la lettre : option R2.** Le dialogue a lieu dans le chat Claude Code. Le squelette et chaque relecture sont aussi écrits dans des fichiers que l'application affiche à côté de l'éditeur.
4. **Règle stricte : aucun agent n'écrit jamais dans le brouillon de la personne.** Les agents lisent le brouillon et écrivent uniquement dans leurs propres fichiers. Ça évite d'écraser son texte, et ça garantit techniquement la règle produit « le coach fournit un squelette, la personne rédige » (voir [`docs/vision.md`](../vision.md)).

## Conséquences

- **Contrat par fichiers** : l'application et les agents ne communiquent que par des fichiers (dans `perso/`) et par Google Sheets. Les formats doivent être documentés et stables : arborescence d'une candidature, brouillon, squelette, relectures, sélection du CV, briefs et scores. Leur définition fera l'objet d'ADR ultérieurs.
- **Guidage dans l'interface** : l'application doit savoir à quelle étape se trouve la personne et afficher la bonne commande au bon moment. Par exemple : « profil absent → lance `/interview` », « 5 offres en attente → lance `/tri` », ou « brouillon enregistré → demande une relecture ».
- **Rafraîchissement** : l'application relit Google Sheets **au démarrage et via un bouton « Actualiser »**. Elle doit aussi prendre en compte les liens ajoutés **directement dans Google Sheets**, et pas seulement ceux saisis dans l'interface. Elle relit de la même façon les fichiers produits par les agents.
- **Récupération du texte des offres** : les offres viennent de sites très variés, sans structure commune. Un scraping classique sans IA serait donc peu fiable. La récupération fait partie de **`brief_ai`**, qui demande à la personne de coller le texte s'il échoue. Elle n'est pas faite dans l'application.
- **Sobriété** : tout doit tenir dans les limites d'un abonnement **Pro**. Les consignes des agents doivent être ciblées et ne pas refaire inutilement un travail déjà fait (un brief par offre, un score recalculable seul).
- **Éditeur de lettre** : c'est un élément central de l'interface. Il doit afficher le brouillon et les retours du coach côte à côte, et sauvegarder. C'est un critère important pour l'ADR 0002.
- **Documentation utilisateur** : le tutoriel doit expliquer l'installation de Claude Code, la connexion avec l'abonnement, et le passage de l'application à Claude Code. Il doit aussi mettre en garde contre la présence d'une variable `ANTHROPIC_API_KEY`.
- **Choix du framework d'interface** : comme l'application n'a pas à piloter de processus IA ni à afficher de conversation en direct, presque tous les frameworks conviennent. L'éditeur de lettre avec affichage côte à côte et le guidage par étapes deviennent les critères principaux. Le choix est traité dans l'ADR 0002.
