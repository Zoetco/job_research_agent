# US-006 — Passer l'entretien avec le coach

- **Statut** : validée
- **Références** : [vision §3.1](../vision.md), [backlog](../backlog.md) v1, [US-005](US-005-upload-existing-documents.md)

## Story

**En tant que** jeune diplômé·e qui a déposé ses documents,
**je veux** un entretien avec un coach qui m'aide à faire le tour de mon profil,
**afin d'**avoir un profil complet sur lequel s'appuieront mes candidatures, et de prendre conscience de mes points forts.

## Critères d'acceptation

- [ ] Le coach s'appuie sur mes documents déposés. Il ne me redemande pas ce qui y figure déjà : il me demande de le préciser ou de l'approfondir.
- [ ] Il aborde tous les thèmes : qualités et compétences techniques, expériences détaillées, cours suivis et lacunes, apprentissages et recul, projet professionnel idéal.
- [ ] L'entretien se fait d'une traite, en moins de 20 minutes.
- [ ] Le ton est réaliste mais rassurant : il souligne mes points forts sans inventer ni exagérer.
- [ ] Le coach reprend de mes CV mon identité, mes coordonnées, mes langues et mes compétences, pour que mon CV puisse être généré. Il les inclut dans la synthèse.
- [ ] À la fin, le coach me présente une synthèse dans le chat. Je peux la corriger, y compris les étiquettes. Les fichiers ne sont écrits qu'après ma validation.
- [ ] `profil.md` contient mes forces, mes faiblesses, mes valeurs, mes axes de valorisation, mon projet professionnel idéal et les types d'offres que je vise.
- [ ] Dans `experiences.yaml`, chaque expérience a :
  - une description courte en français, reprise mot pour mot de mon CV (et en anglais si j'ai déposé un CV anglais) ;
  - une ou plusieurs étiquettes ;
  - une description détaillée en français.
- [ ] Pour une expérience découverte pendant l'entretien, le coach propose la description courte, que je valide.
- [ ] Sans CV anglais, aucune description en anglais n'est produite en v1.
- [ ] Si mon profil existe déjà, relancer l'entretien le complète au lieu de repartir de zéro. Le coach me présente les modifications proposées, et je les valide.
- [ ] Je retrouve les deux fichiers dans le dossier `perso/`, et je peux les ouvrir.
