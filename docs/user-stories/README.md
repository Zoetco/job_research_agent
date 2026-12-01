# User stories

Une story par fichier : `US-NNN-titre-en-kebab-case.md`. L'ordre et les versions sont dans le [backlog](../backlog.md).

## Format d'une story

- **Titre**
- **Statut** : `brouillon` → `validée` → `faite`
- **Références** : vision, ADR
- **Story** : **En tant que** … **je veux** … **afin de** …
- **Critères d'acceptation** : cases à cocher, observables et testables

Une story décrit le comportement visible, jamais la solution technique.

## Définition de « terminé »

Une story est terminée quand :

- [ ] tous ses critères d'acceptation sont vérifiés ;
- [ ] elle a été testée avec des **données fictives** ;
- [ ] **aucune donnée personnelle** ne se retrouve dans le dépôt (les vraies données restent dans `perso/`) ;
- [ ] quand l'étape passe par Claude Code, le **guidage suit le format commun** (ci-dessous) ;
- [ ] la PO l'a testée elle-même et a relu les changements.

## Format commun du guidage

Quand c'est au tour d'un agent IA, l'application :

1. affiche la commande à taper dans Claude Code, avec un bouton **Copier** ;
2. explique en une phrase ce qui va se passer ;
3. au retour, montre le résultat à la personne, sans manipulation technique.

Chaque story précise en une ligne **quand** et **quelle** commande est proposée.
