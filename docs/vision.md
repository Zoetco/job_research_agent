# Vision — job_research_agent

## 1. Problème
Pour un·e jeune diplômé·e, chaque candidature coûte cher :
- **Personnaliser** CV et lettre pour chaque offre est long et épuisant.
- **Savoir se valoriser** est difficile : quoi mettre en avant, comment se présenter quand on ne coche pas 100 % des compétences demandées ?
- **Choisir où postuler** est flou : les offres sont dispersées, et on ne peut pas avancer sur tous les fronts.
- **Dimension émotionnelle** : chaque candidature engage du temps et de l'espoir ; multiplier les candidatures peu adaptées multiplie les déceptions.

**Notre pari :** prendre le temps de *vraiment* connaître le profil (forces, faiblesses, expériences, valeurs, apprentissages) pour :
1. aider à **prioriser** les offres *avant* de personnaliser ;
2. **accompagner** la personnalisation (et non la faire à la place de la personne).

Le suivi détaillé des candidatures n'est pas dans le MVP : on garde seulement la trace des candidatures envoyées et leur date. Le reste viendra après le MVP.

## 2. Persona
**Jeune diplômé·e en première recherche d'emploi**
- Peu d'expérience professionnelle : ses atouts sont surtout sa **capacité d'apprentissage, son autonomie, sa curiosité et sa motivation** à rejoindre une équipe. Il faut l'aider à les mettre en valeur.
- Peut souffrir d'un **syndrome de l'imposteur·rice** : l'outil doit le/la **rassurer sur ses points forts, de façon réaliste**, et lui donner du **recul** sur son profil, notamment quand il/elle relit `profil.md` et `experiences.yaml`.
- Motivé·e, avec des bases en informatique, mais ni développeur·se ni à l'aise avec les outils techniques.
- **Autonome** : pas d'aidant·e. Une documentation et un tutoriel d'installation et d'utilisation l'accompagnent, mais **la qualité de l'accompagnement passe avant la simplicité d'installation**.

## 3. Parcours utilisateur
L'application est le point de départ de chaque étape. Elle sait où en est la personne et lui indique quoi faire ensuite : une action dans l'application, ou la commande à taper dans Claude Code quand c'est au tour d'un agent IA. Par exemple : profil absent → lancer l'entretien ; offres en attente → lancer le tri ; brouillon sauvegardé → demander une relecture. Quand un agent a terminé, la personne retrouve le résultat dans l'application, sans manipulation technique.

### 3.1 Onboarding (volontairement approfondi, puis enrichi au fil du temps)
1. **Dépôt des documents existants** dans le dossier personnel (`perso/`), dont l'application indique le chemin. Ce dossier est le lieu unique de toutes les données personnelles. Formats acceptés : PDF, Word ou texte.
   - **CV en français : obligatoire.** CV en anglais : facultatif. Sans lui, le coach propose des descriptions en anglais, que la personne valide.
   - **Lettres déjà écrites : facultatives, mais précieuses.** Elles donnent du contexte au coach, ainsi que le style d'écriture et les accroches que la personne aime utiliser. L'accompagnement est pensé pour 3 à 6 lettres.
2. **Entretien avec le coach IA** (`interview_ai`) pour cerner le profil dans sa globalité. `profil.md` et `experiences.yaml` servent ensuite de contexte à tous les autres agents.
   - qualités (soft skills) et compétences techniques (hard skills) ;
   - description détaillée des expériences professionnelles, associatives et académiques ;
   - cours suivis : théorie abordée ou non, lacunes sur certains sujets ;
   - ce que la personne a appris et le recul qu'elle en a tiré ;
   - **projet professionnel idéal (« dream job »)**, demandé ouvertement : type de travail et de poste recherchés, valeurs importantes au travail (ex. équilibre vie pro / vie perso), ce que la personne veut apprendre ou développer dans ses premières années. Aucune offre n'y correspondra à 100 %, mais ce cap sert de boussole pour le tri.

   Le coach reprend aussi des CV déposés les informations fixes du CV : identité, coordonnées, langues et compétences. À la fin, il présente une **synthèse** dans le chat. La personne la corrige, et c'est seulement ensuite que les fichiers sont écrits.
3. **Résultats** :
   - `profil.md` : synthèse du profil (forces, faiblesses, valeurs, axes de valorisation, projet professionnel idéal, types d'offres visées) ;
   - `experiences.yaml` : liste des expériences et formations. Chacune a :
     - une **description courte pour le CV**, reprise mot pour mot des CV déposés, en français et en anglais. Pour une expérience découverte pendant l'entretien, ou pour l'anglais en l'absence de CV anglais, le coach propose lui-même la description courte ;
     - une ou plusieurs **étiquettes** proposées librement par le coach (ex. « tech », « durable », « produit », « management »), que la personne peut corriger lors de la synthèse ;
     - une **description détaillée**, en français : ce que la personne a fait, ses méthodes de travail, ses apprentissages, son recul. Ce sont des preuves concrètes, à mettre en valeur dans les lettres plutôt que dans le CV, qui reste court et synthétique.
4. **Un profil vivant.** Le profil s'enrichit avec le temps. La personne peut relancer l'entretien pour le compléter, sans repartir de zéro. Après chaque lettre, `letter_coach_ai` peut proposer des ajouts ou des modifications au profil, que la personne accepte ou refuse. **Aucune modification du profil sans validation.**

### 3.2 Collecte (au fil de l'eau)
L'utilisateur·rice ajoute, quand il/elle veut, les liens des offres qui l'intéressent, depuis l'application ou **directement dans Google Sheets**.

### 3.3 Session de tri (à la demande)
Quand il/elle a du temps pour candidater, il/elle lance `/tri` dans Claude Code. Deux agents s'enchaînent sur les offres en attente :
1. `brief_ai` récupère le texte de chaque offre à partir de son lien. S'il n'y arrive pas, il demande à la personne de coller le texte. Il en fait ensuite un **brief factuel**, dans la langue de l'offre : titre, entreprise, missions, compétences demandées, contrat, lieu, télétravail, salaire, date limite, avantages, langue et lien, ainsi qu'un **résumé en quelques puces**. Une information absente est indiquée « non précisé » : le brief ne devine jamais et ne donne aucun avis.
2. `scorer_ai` note chaque offre et **explique son raisonnement**. Le score tient compte à la fois de l'adéquation compétences ↔ offre et de l'alignement avec le projet professionnel idéal.

Il/elle consulte ensuite le classement dans l'application, retient les offres pour lesquelles il/elle veut candidater et archive les autres.

### 3.4 Personnalisation (par offre retenue)
- **CV** (`cv_tailor_ai`) : personnalisation **légère**. Le CV doit rester proche du profil LinkedIn, qui est fixe : l'identité, les langues et les compétences ne changent pas d'une offre à l'autre. L'agent propose un **en-tête personnalisé** et, au besoin, une variation (par exemple une expérience associative plutôt qu'une autre), en expliquant ses choix. L'utilisateur·rice ajuste et valide, puis le CV est généré avec Typst.
- **Lettre** (`letter_coach_ai`) : c'est **l'enjeu principal de la personnalisation**. La personne y gagne du temps, sa candidature est plus pertinente, et elle est guidée et rassurée.
  1. Avant la rédaction, le coach pose des **questions ciblées** pour aider la personne à formuler sa motivation, puis propose un plan et des angles.
  2. Il fournit un **squelette détaillé** : pour chaque paragraphe, l'idée, l'expérience à citer et une ou deux phrases d'amorce.
  3. La personne **rédige** sa lettre dans l'éditeur de l'application.
  4. Elle demande des **relectures**, autant de fois que nécessaire, jusqu'à ce que la lettre soit bonne. Elle peut sauvegarder sa progression et reprendre plus tard, puis enregistrer la version finale une fois la candidature envoyée.

  Le coach est **réaliste mais rassurant**. La lettre et tout l'accompagnement du coach (questions, plan, squelette, relectures) sont dans la langue de l'offre.

  > **Pourquoi un squelette et pas un premier jet ?** Un premier jet complet ferait gagner plus de temps. Mais la personne risquerait de peu le retoucher : la lettre aurait une voix « IA » repérable, et elle s'approprierait moins ses propres arguments. À l'inverse, ne rien rédiger du tout laisserait la personne seule face à la page blanche, ce qui est difficile quand on manque de confiance. Le squelette détaillé est le compromis : elle part de quelque chose de concret et écrit avec sa propre voix.

## 4. Périmètre du MVP
- Onboarding : dépôt CV et lettres existants, entretien `interview_ai`, production de `profil.md` et `experiences.yaml` (dans `perso/`). Profil vivant : relance de l'entretien pour compléter le profil, et propositions de `letter_coach_ai` validées par la personne.
- Ajout d'offres par lien (enregistrées dans Google Sheets).
- Brief + score + tri à la demande (`/tri`), classement visible dans l'application.
- CV Typst légèrement adapté à l'offre par `cv_tailor_ai`, en français ou en anglais selon la langue de l'offre (en-tête et sélection proposés par l'IA depuis `experiences.yaml`, validés par l'utilisateur·rice).
- **Accompagnement de la lettre par `letter_coach_ai`** (questions, plan, squelette détaillé, relectures en boucle) et éditeur de lettre dans l'application, avec les retours du coach affichés à côté.
- **Trace des candidatures envoyées** : l'offre passe au statut « candidature envoyée », avec la date d'envoi. C'est automatique quand la personne enregistre la version finale de sa lettre ; elle peut aussi le faire à la main pour une candidature sans lettre.
- **Guidage pas à pas** dans l'application : à chaque étape, ce qu'il faut faire et, quand c'est le tour d'un agent, la commande à taper dans Claude Code.
- **Tutoriel** d'installation et d'utilisation pas à pas : installation de Claude Code, connexion avec l'abonnement, passage de l'application à Claude Code.

## 5. Hors périmètre (MVP)
- Suivi détaillé des candidatures au-delà du statut « envoyée » et de sa date : relances, préparation des entretiens, statistiques de réponses, tableaux de bord (après le MVP).
- Recherche ou scraping automatique d'offres, alertes.
- Envoi de candidatures ou d'e-mails à la place de l'utilisateur·rice.
- Multi-utilisateur, comptes, synchronisation, application mobile.

## 6. Contraintes
En cas de conflit, les priorités sont, dans l'ordre : **1. coût**, **2. qualité de l'accompagnement**, **3. confort d'utilisation**.

- **Zéro coût** au-delà de l'abonnement Claude **Pro** : tout doit tenir dans ses limites (pas d'API payante, pas de Google Cloud facturé, pas d'hébergement).
- **La qualité de l'accompagnement prime** sur le confort d'utilisation et sur la facilité d'installation.
- **Confort d'utilisation** : faire un maximum de choses depuis l'application. Il reste acceptable de renvoyer la personne vers Claude Code en lui indiquant la commande à taper.
- **L'IA ne rédige jamais la lettre** : elle propose des questions, un plan, un squelette détaillé et des relectures ; l'utilisateur·rice écrit. **Aucun agent ne modifie le brouillon** : le texte reste toujours celui de la personne.
- **Données personnelles hors du dépôt public** (`../perso/`, privé : CV, lettres, `profil.md`, `experiences.yaml`) ; données fictives pour tests et démos ; aucun secret dans Git.
- **Windows d'abord** : macOS et Linux plus tard.
- **Lecture d'offre robuste** : si un site bloque la récupération du lien, copier-coller du texte en secours.
- **IA transparente et bienveillante mais honnête** : le brief et le score expliquent leur raisonnement ; le coach rassure sans mentir ; l'utilisateur·rice garde la décision finale.
