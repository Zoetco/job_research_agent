# US-008 — Obtenir le brief des offres en attente

- **Statut** : validée
- **Références** : [vision §3.3](../vision.md), [ADR 0001](../adr/0001-app-claude-code-integration.md), [backlog](../backlog.md) v1, [US-007](US-007-add-offer-by-paste.md)

## Story

**En tant que** jeune diplômé·e qui a mis des offres de côté,
**je veux** obtenir pour chacune un brief clair et factuel,
**afin de** comprendre rapidement ce que chaque offre propose et demande, sans relire de longs textes en vrac.

## Critères d'acceptation

- [ ] Quand des offres sont en attente de brief, l'application m'indique la commande `/tri` à taper dans Claude Code.
- [ ] `/tri` traite toutes les offres en attente. Une offre qui a déjà un brief n'est pas retraitée.
- [ ] Le brief contient, quand l'information est disponible : le titre du poste, l'entreprise, les missions, les compétences demandées, le type de contrat, le lieu, le télétravail, le salaire, la date limite de candidature, les avantages, la langue de l'offre et le lien vers l'offre.
- [ ] Le brief contient aussi un **résumé de l'offre en quelques puces**.
- [ ] Une information absente du texte est indiquée « non précisé ». Le brief ne devine jamais.
- [ ] Le brief est strictement factuel : ni avis ni jugement sur l'offre, y compris dans le résumé.
- [ ] Le brief est rédigé dans la langue de l'offre (une offre en anglais a un brief en anglais).
- [ ] Le brief se lit en une à deux minutes.
- [ ] De retour dans l'application, la liste affiche le titre et l'entreprise de chaque offre traitée, à la place du début de son texte.
