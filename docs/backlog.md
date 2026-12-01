# Backlog

Carte des user stories du MVP, découpée en versions. Référence : [vision](vision.md).

**Stratégie** : une tranche fine de bout en bout d'abord (v1), utilisable pour une vraie candidature, puis on approfondit chaque étape. La PO est l'utilisatrice test pendant le développement.

## v1 — tranche fine de bout en bout

Ordonnée selon les dépendances : chaque story a besoin de la précédente.

| # | Story | Étape | Remarque |
|---|-------|-------|----------|
| 1 | [US-005](user-stories/US-005-upload-existing-documents.md) Déposer mes CV et lettres existants | Onboarding | dépôt dans le dossier `perso/` (chemin indiqué) |
| 2 | [US-006](user-stories/US-006-onboarding-interview.md) Passer l'entretien avec le coach | Onboarding | complet mais faisable en moins de 20 min, d'une traite ; produit `profil.md` et `experiences.yaml` ; relançable pour compléter le profil, sans repartir de zéro ; CV anglais seulement si un CV anglais a été déposé |
| 3 | [US-007](user-stories/US-007-add-offer-by-paste.md) Ajouter une offre en collant son texte | Collecte | un seul bloc de texte, sans champs ; l'application attribue un identifiant, invisible pour la personne |
| 4 | [US-008](user-stories/US-008-offer-brief.md) Obtenir le brief des offres en attente | Tri | commande `/tri`, qui fait seulement le brief en v1 (sans score) ; `brief_ai` en extrait aussi le titre et l'entreprise |
| 5 | [US-009](user-stories/US-009-review-briefs-and-shortlist.md) Consulter les briefs et retenir une offre | Tri | la personne lit les briefs et choisit elle-même ; retenir ou archiver |
| 6 | [US-010](user-stories/US-010-standard-cv.md) Générer mon CV standard pour une offre retenue | CV | identique pour toutes les offres, langue de l'offre, une seule page ; expériences du CV déposé uniquement |
| 7 | [US-001](user-stories/US-001-letter-preparation.md) Préparer ma lettre avec le coach | Lettre | |
| 8 | [US-002](user-stories/US-002-letter-draft-and-save.md) Rédiger et sauvegarder ma lettre | Lettre | |
| 9 | [US-003](user-stories/US-003-letter-review-loop.md) Faire relire ma lettre en boucle | Lettre | **sans** l'historique des relectures : la nouvelle relecture remplace la précédente |
| 10 | [US-004](user-stories/US-004-letter-final-version.md) Enregistrer la version finale | Lettre | passe l'offre en statut « envoyée » avec la date ; **sans** export PDF ni bouton Copier : le texte se copie à la main depuis l'éditeur |

## Plus tard — MVP complet

Sans ordre fixé pour l'instant.

- Marquer une candidature « envoyée » à la main (candidature sans lettre)
- Score expliqué et classement des offres
- Ajout d'une offre par lien, avec récupération automatique du texte
- Prise en compte des offres ajoutées directement dans Google Sheets
- CV personnalisé par `cv_tailor_ai` ([Q-001](questions-ouvertes.md))
- Historique des relectures de la lettre
- Export PDF et bouton Copier pour la lettre finale
- Relecture rassurante du profil ([Q-003](questions-ouvertes.md)), consultable dans l'application
- Propositions d'enrichissement du profil par `letter_coach_ai` après chaque lettre, validées par la personne
- Descriptions en anglais proposées par le coach quand aucun CV anglais n'a été déposé
- Dépôt des documents depuis l'application, et ouverture du dossier `perso/` en un clic
- Pause et reprise de l'entretien d'onboarding
- Entretien d'onboarding approfondi
- Écran d'accueil avec guidage, et menu de navigation entre les étapes (pas de guidage d'une étape à l'autre en v1)
- Tutoriel d'installation et d'utilisation

## Après le MVP

Suivi détaillé des candidatures, relances, préparation des entretiens, statistiques de réponses, tableaux de bord.
