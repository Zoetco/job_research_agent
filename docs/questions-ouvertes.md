# Questions ouvertes

Questions repérées pendant le travail mais qui relèvent d'un autre domaine, ou qu'on a choisi de traiter plus tard.
Les skills `po` et `adr` lisent ce fichier au démarrage et le mettent à jour.

- **Domaine** : `PRODUIT` (skill `po`) ou `ARCHI` (skill `adr`)
- **Statut** : `ouverte` ou `résolue` (avec un lien vers la vision, la story ou l'ADR qui la tranche)

| ID | Domaine | Question | Soulevée par / où | Date | Statut |
|----|---------|----------|-------------------|------|--------|
| Q-001 | PRODUIT | CV : la sélection proposée par `cv_tailor_ai` est-elle présentée pré-cochée, à valider par la personne ? | ADR 0001 (découplage) | 2026-12-01 | ouverte, à trancher dans la story CV |
| Q-002 | PRODUIT | Dans quelle langue est la lettre (celle de l'offre, comme le CV ?) | po, relecture | 2026-12-01 | résolue : la lettre et tout l'accompagnement du coach sont dans la langue de l'offre ([US-001](user-stories/US-001-letter-preparation.md), [US-003](user-stories/US-003-letter-review-loop.md)) |
| Q-003 | PRODUIT | La personne relit-elle `profil.md` et `experiences.yaml` tels quels, ou affichés de façon lisible dans l'application ? | po, relecture | 2026-12-01 | résolue pour la v1 : elle ouvre les fichiers directement ; affichage dans l'application plus tard ([backlog](backlog.md)) |
| Q-004 | PRODUIT | Combien d'offres traiter par `/tri` pour rester dans les limites du forfait Pro ? | po, relecture | 2026-12-01 | ouverte |
| Q-005 | ARCHI | Où sont stockées les offres en v1 ? Orientation PO : pas besoin de Google Sheets en v1. | po, [backlog](backlog.md) v1 | 2026-12-01 | ouverte, à confirmer par un ADR |
| Q-006 | ARCHI | Quel format pour l'identifiant d'une offre ? Orientation PO : un numéro incrémental, jamais affiché à la personne. | po, [backlog](backlog.md) US-007 | 2026-12-01 | ouverte, à confirmer par un ADR |
| Q-007 | ARCHI | Modèle Typst du CV standard (US-010) : partir du modèle déjà commité, inspiré des modèles de `perso/`. | po, [backlog](backlog.md) US-010 | 2026-12-01 | ouverte |
| Q-008 | ARCHI | Profil vivant ([vision §3.1](vision.md)) : `interview_ai` n'est plus limité à l'onboarding, et `letter_coach_ai` peut proposer des modifications de `profil.md` et `experiences.yaml`, validées par la personne. Cela contredit l'ADR 0001 (rôle « onboarding uniquement », sorties « versions finales », flux de `letter_coach_ai`). | po, US-006 | 2026-12-01 | ouverte, à traiter avec la retouche de l'ADR 0001 |
| Q-009 | ARCHI | Structure de `experiences.yaml` : description courte FR/EN (reprise mot pour mot des CV), étiquettes libres, description détaillée en français ([vision §3.1](vision.md)). Il faut aussi savoir quelles expériences figuraient dans le CV déposé, et dans quelle langue ([US-010](user-stories/US-010-standard-cv.md)), et où ranger l'identité, les coordonnées, les langues et les compétences ([US-006](user-stories/US-006-onboarding-interview.md)). | po, US-006, US-010 | 2026-12-01 | ouverte |
