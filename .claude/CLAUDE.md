# job_research_agent

## Vision
Application locale qui accompagne une personne en recherche d'emploi : centraliser et prioriser les offres, personnaliser CV et lettre de motivation, suivre les candidatures.
Public cible : des **jeunes diplômé·es** en première recherche d'emploi, motivé·es, avec des bases en informatique mais **non techniques** (autonomes grâce à une documentation pas à pas). Détails dans `docs/vision.md`.

## Architecture (hybride)
- **Application locale** (interface, sans IA) : CV, éditeur de lettre, suivi, statistiques.
- **Claude Code** (abonnement de l'utilisateur, **mode interactif uniquement**) : agents IA `interview_ai` (onboarding), `brief_ai` → `scorer_ai` (commande `/tri`), `cv_tailor_ai`, `letter_coach_ai`, distribués plus tard sous forme de plugin. L'application n'exécute jamais d'IA : elle guide la personne vers Claude Code (voir `docs/adr/0001-app-claude-code-integration.md`).
- Les deux communiquent **uniquement via des fichiers** (local) et **Google Sheets** (données tabulaires).
- Données tabulaires non sensibles (offres, candidatures) → Google Sheets. Données personnelles longues (profil, CV, lettres, notes) → dossier local `perso/`.

## Contraintes non négociables
- **Zéro coût** au-delà de l'abonnement Claude **Pro** (cible : tout doit tenir dans ses limites) : pas d'API Anthropic payante, pas de mode headless (`claude -p`), pas de facturation Google Cloud, pas d'hébergement.
- **Les agents ne rédigent jamais la lettre de motivation** : ils proposent plan, angles, questions, un **squelette détaillé** (idée, expérience à citer et une ou deux phrases d'amorce par paragraphe) et des relectures ; l'utilisateur écrit. Aucun agent n'écrit dans le brouillon de l'utilisateur.
- **Aucune donnée personnelle dans ce dépôt** (public) : elles vivent dans `../perso/` (dépôt séparé, privé). Pour les tests et démos, utiliser des données fictives.
- Aucun secret (clés, identifiants Google) dans le code ni dans Git.

## Stack
Python, venv `.venv/`, Typst pour les CV. Framework d'interface : à décider (ADR).

## Façon de travailler
- Je suis la Product Owner et je décide de l'architecture : **mode plan avant toute implémentation**, et pose-moi des questions plutôt que de supposer.
- Les décisions importantes sont documentées dans `docs/adr/` (une page par décision).
- Les user stories sont dans `docs/user-stories/` (un fichier par story).
- Petites itérations : une user story → une branche → tests → code → revue. **Je commite moi-même** après avoir lu les changements.
- Explique tes choix : ce projet sert aussi à apprendre.
- Réponds en français ; code, noms de variables et commits en anglais.
