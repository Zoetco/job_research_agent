# job_research_agent

## Vision
Application locale qui accompagne une personne en recherche d'emploi : centraliser et prioriser les offres, personnaliser CV et lettre de motivation, suivre les candidatures.
Public cible : des **jeunes diplômé·es** en première recherche d'emploi, motivé·es, avec des bases en informatique mais **non techniques** (autonomes grâce à une documentation pas à pas). Détails dans `docs/vision.md`.

## Architecture (hybride)
- **Application locale** (interface, sans IA) : CV, éditeur de lettre, suivi, statistiques.
- **Claude Code** (abonnement de l'utilisateur) : agents et workflows IA (`interview_ai`, `brief_ai` → `scorer_ai`, `career_manager_ai`), distribués plus tard sous forme de plugin.
- Les deux communiquent **uniquement via des fichiers** (local) et **Google Sheets** (données tabulaires).
- Données tabulaires non sensibles (offres, candidatures) → Google Sheets. Données personnelles longues (profil, CV, lettres, notes) → dossier local `perso/`.

## Contraintes non négociables
- **Zéro coût** au-delà de l'abonnement Claude : pas d'API Anthropic payante, pas de facturation Google Cloud, pas d'hébergement.
- **Les agents ne rédigent jamais la lettre de motivation finale** : ils proposent plan, angles, exemples et critiques ; l'utilisateur écrit.
- **Aucune donnée personnelle dans ce dépôt** (public) : elles vivent dans `../perso/` (dépôt séparé, privé). Pour les tests et démos, utiliser des données fictives.
- Aucun secret (clés, identifiants Google) dans le code ni dans Git.

## Stack
Python, venv `.venv/`, Typst pour les CV. Framework d'interface : à décider (ADR).

## Façon de travailler
- Je suis la Product Owner et je décide de l'architecture : **mode plan avant toute implémentation**, et pose-moi des questions plutôt que de supposer.
- Les décisions importantes sont documentées dans `docs/adr/` (une page par décision).
- Petites itérations : une user story → une branche → tests → code → revue. **Je commite moi-même** après avoir lu les changements.
- Explique tes choix : ce projet sert aussi à apprendre.
- Réponds en français ; code, noms de variables et commits en anglais.
