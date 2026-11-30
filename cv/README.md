## CV

Dossier avec le template Typst pour le CV et ses variantes.

- **Mise en page** : [template/cv.typ](template/cv.typ). Reproduit le modèle Word `perso/cv/CV Zoé Boutin Emploi 2026` (A4, Calibri, colonnes de 5,3 cm et 12,9 cm).
- **Données** : `perso/cv/cv.yaml` (dépôt perso). Ce fichier est bilingue FR/EN, et chaque expérience, compétence ou engagement y est tagué par `angles` (data, tech, durable, environnement, géomatique, associatif…).
- **Variantes** : définies dans le YAML (`variantes:`). Chacune fixe un titre, une accroche et la liste des angles à afficher. Un élément sans `angles` est toujours affiché.

### Générer un CV

Depuis le dossier `ostrich/` (le `--root` doit englober `perso/` et `job_research_agent/`) :

```sh
typst compile --root . --input lang=fr --input variante=data-scientist \
  job_research_agent/cv/template/cv.typ job_research_agent/cv/out/cv-data-scientist-fr.pdf
```

Entrées disponibles :

| `--input`  | Valeurs                                                         | Défaut               |
|------------|-----------------------------------------------------------------|----------------------|
| `lang`     | `fr`, `en`                                                      | `fr`                 |
| `variante` | une clé de `variantes` (`data-scientist`, `durable`, `tech`…)   | `data-scientist`     |
| `data`     | chemin du YAML, relatif à `--root`                              | `/perso/cv/cv.yaml`  |
| `debug`    | n'importe quelle valeur : texte en rouge, sans fond, pour superposer le rendu au PDF d'origine | — |

Pour un aperçu en direct : `typst watch` avec les mêmes arguments.

Les textes du YAML sont interprétés comme du markup Typst : `_italique_`, `#super[e]`, liens `https://…` automatiques, `~` pour une espace insécable.
