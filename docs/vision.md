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

Le suivi des candidatures n'est pas dans le MVP : c'est un bonus pour plus tard.

## 2. Persona
**Jeune diplômé·e en première recherche d'emploi**
- Peu d'expérience professionnelle : ses atouts sont surtout sa **capacité d'apprentissage, son autonomie, sa curiosité et sa motivation** à rejoindre une équipe. Il faut l'aider à les mettre en valeur.
- Peut souffrir d'un **syndrome de l'imposteur·rice** : l'outil doit le/la **rassurer sur ses points forts, de façon réaliste**, et lui donner du **recul** sur son profil, notamment quand il/elle relit `profil.md` et `experiences.yaml`.
- Motivé·e, avec des bases en informatique, mais ni développeur·se ni à l'aise avec les outils techniques.
- **Autonome** : pas d'aidant·e. Une documentation et un tutoriel d'installation et d'utilisation l'accompagnent, mais **la qualité de l'accompagnement passe avant la simplicité d'installation**.

## 3. Parcours utilisateur
### 3.1 Onboarding (une fois, volontairement approfondi)
1. **Dépôt des documents existants** : CV (en français, et en anglais si possible) et plusieurs lettres de motivation déjà écrites. Ils servent de base au coach pour poser ses questions.
2. **Entretien avec le coach IA** (`interview_ai`) pour cerner le profil dans sa globalité :
   - qualités (soft skills) et compétences techniques (hard skills) ;
   - description détaillée des expériences professionnelles, associatives et académiques ;
   - cours suivis : théorie abordée ou non, lacunes sur certains sujets ;
   - ce que la personne a appris et le recul qu'elle en a tiré ;
   - **projet professionnel idéal (« dream job »)**, demandé ouvertement : type de travail et de poste recherchés, valeurs importantes au travail (ex. équilibre vie pro / vie perso), ce que la personne veut apprendre ou développer dans ses premières années. Aucune offre n'y correspondra à 100 %, mais ce cap sert de boussole pour le tri.
3. **Résultats** :
   - `profil.md` : synthèse du profil (forces, faiblesses, valeurs, axes de valorisation, projet professionnel idéal) ;
   - `experiences.yaml` : liste des expériences et formations, chacune avec une **description courte réutilisable** telle quelle dans un CV, **en français et en anglais**.

### 3.2 Collecte (au fil de l'eau)
L'utilisateur·rice ajoute, quand il/elle veut, les liens des offres qui l'intéressent.

### 3.3 Session de tri (à la demande)
Quand il/elle a du temps pour candidater, il/elle lance le brief (`brief_ai`) et le scoring (`scorer_ai`) des offres en attente, puis choisit celles qu'il/elle retient. Le score tient compte à la fois de l'adéquation compétences ↔ offre et de l'alignement avec le projet professionnel idéal.

### 3.4 Personnalisation (par offre retenue)
- **CV** : le coach **pré-coche** les éléments de `experiences.yaml` pertinents pour l'offre et explique ses choix ; l'utilisateur·rice ajuste et valide, puis le CV est généré (Typst).
- **Lettre** : le coach propose plan, angles, exemples et critiques ; l'utilisateur·rice rédige.

## 4. Périmètre du MVP
- Onboarding : dépôt CV et lettres existants, entretien `interview_ai`, production de `profil.md` et `experiences.yaml` (dans `perso/`).
- Ajout d'offres par lien (enregistrées dans Google Sheets).
- Brief + score + tri à la demande, classement visible dans l'application.
- CV Typst adapté à l'offre, en français ou en anglais selon la langue de l'offre (sélection pré-cochée par l'IA depuis `experiences.yaml`, validée par l'utilisateur·rice), et éditeur de lettre assisté.

## 5. Hors périmètre (MVP)
- Suivi des candidatures, relances, statistiques, `career_manager_ai` (bonus, plus tard).
- Recherche ou scraping automatique d'offres, alertes.
- Envoi de candidatures ou d'e-mails à la place de l'utilisateur·rice.
- Multi-utilisateur, comptes, synchronisation, application mobile.

## 6. Contraintes
- **Zéro coût** au-delà de l'abonnement Claude (pas d'API payante, pas de Google Cloud facturé, pas d'hébergement).
- **L'IA ne rédige jamais la lettre finale** : elle propose, l'utilisateur·rice écrit.
- **Données personnelles hors du dépôt public** (`../perso/`, privé : CV, lettres, `profil.md`, `experiences.yaml`) ; données fictives pour tests et démos ; aucun secret dans Git.
- **Windows d'abord** : macOS et Linux plus tard.
- **Lecture d'offre robuste** : si un site bloque la récupération du lien, copier-coller du texte en secours.
- **IA transparente et bienveillante mais honnête** : le brief et le score expliquent leur raisonnement ; le coach rassure sans mentir ; l'utilisateur·rice garde la décision finale.
- **La qualité de l'accompagnement prime** sur la facilité d'installation.
