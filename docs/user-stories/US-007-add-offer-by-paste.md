# US-007 — Ajouter une offre en collant son texte

- **Statut** : validée
- **Références** : [vision §3.2](../vision.md), [backlog](../backlog.md) v1

## Story

**En tant que** jeune diplômé·e qui repère une offre intéressante,
**je veux** l'ajouter en collant simplement son texte, tel quel,
**afin de** la mettre de côté en quelques secondes, sans recopier d'informations dans des champs.

## Critères d'acceptation

- [ ] L'application propose une zone de texte et un bouton **« Ajouter »**. Je colle le texte de l'offre en un seul bloc, sans champs à remplir.
- [ ] Un ajout avec une zone de texte vide est refusé, avec un message clair.
- [ ] Une fois ajoutée, l'offre apparaît dans la liste des offres avec sa date d'ajout, le début de son texte et la mention « en attente de brief ».
- [ ] Je n'ai besoin d'aucune information technique (comme un identifiant) pour retrouver mon offre.
- [ ] Je peux modifier le texte d'une offre, par exemple si j'ai collé le mauvais texte. Si l'offre avait déjà un brief, elle repasse « en attente de brief » pour que le prochain `/tri` le refasse.
- [ ] Je peux supprimer une offre, après confirmation.
- [ ] Quand je rouvre l'application, je retrouve toutes mes offres.
