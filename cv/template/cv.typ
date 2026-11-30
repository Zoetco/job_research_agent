// Template de CV — reproduit la mise en page de perso/cv/CV Zoé Boutin Emploi 2026.
// Données : YAML (par défaut /perso/cv/cv.yaml, chemin relatif à --root).
//
// typst compile --root <dossier ostrich> --input lang=fr --input variante=data-scientist \
//   job_research_agent/cv/template/cv.typ cv.pdf
//
// Entrées (--input) : lang (fr|en), variante (clé de `variantes` dans le YAML),
// data (chemin du YAML), debug (texte en rouge, pour superposer à l'original).

// ---------- Paramètres ----------
#let lang = sys.inputs.at("lang", default: "fr")
#let data = yaml(sys.inputs.at("data", default: "/perso/cv/cv.yaml"))
#let variante-id = sys.inputs.at("variante", default: "data-scientist")
#let variante = data.variantes.at(variante-id)
#let debug = "debug" in sys.inputs

// ---------- Style ----------
#let encre = if debug { red } else { black }
#let bleu = if debug { red } else { rgb("#548DD4") }
#let lien = if debug { red } else { rgb("#0563C1") }

#let labels = (
  fr: (
    langues: "Langues", aptitudes: "Aptitudes personnelles", competences: "Compétences",
    sports: "Sports", hobbies: "Hobbies", experience: "Expérience professionnelle",
    formation: "Formation / Parcours scolaire", extrascolaire: "Extrascolaire",
  ),
  en: (
    langues: "Languages", aptitudes: "Soft skills", competences: "Technical skills",
    sports: "Sports", hobbies: "Hobbies", experience: "Professional experience",
    formation: "Education", extrascolaire: "Extracurricular activities",
  ),
)
#let L = labels.at(lang)

// ---------- Utilitaires ----------
// Texte bilingue {fr, en} ou chaîne simple.
#let tr(v) = if type(v) == dictionary { v.at(lang, default: v.values().first()) } else { str(v) }
// Texte interprété comme markup Typst (italique, exposant, liens...).
#let md(v) = eval(tr(v), mode: "markup")
// Filtrage par angle : sans `angles` → toujours affiché.
#let visible(item) = {
  let a = if type(item) == dictionary { item.at("angles", default: none) } else { none }
  a == none or a.any(x => x in variante.angles)
}
#let garder(items) = items.filter(visible)

// Mise en page « à la Word » : chaque bloc commence à la hauteur de capitale
// de sa première ligne et finit sur la ligne de base de la dernière. `gap(d, s)`
// place la ligne de base suivante (taille s) à la distance d de la précédente.
#let cap = 0.644
#let gap(d, s) = v(d - cap * s, weak: false)
// Paragraphe de taille s, interligne d (distance entre lignes de base).
#let bloc(s, d, ..args, corps) = block(spacing: 0pt, {
  set text(size: s)
  set par(leading: d - cap * s, ..args.named())
  corps
})

#set document(title: data.identite.nom + " – CV", author: data.identite.nom)
#set page(paper: "a4", margin: (top: 1.5cm, bottom: 0.8cm, left: 1cm, right: 1cm), fill: if debug { none } else { white })
#set text(font: "Calibri", size: 11pt, lang: lang, hyphenate: false, fill: encre, ligatures: false, kerning: false)
#set par(spacing: 0pt)
#set block(spacing: 0pt)
#show link: it => text(fill: lien, underline(it))

#let titre-section(t) = bloc(11pt, 0pt, text(fill: bleu, weight: "bold", upper(t)))

// Distances entre lignes de base relevées sur le PDF d'origine (en pt).
#let HAUT = 7pt         // décalage du haut de page (ligne de base du nom)

// ---------- Colonne de gauche (11 pt) ----------
#let S = 11pt
#let P = 15.53pt        // interligne
#let ligne(corps, d: P) = { gap(d, S); bloc(S, P, corps) }
#let section-g(t, d) = { gap(d, S); titre-section(t) }
#let puce(sym, corps, d: P, sep: 0.62cm) = {
  gap(d, S)
  bloc(S, P, grid(columns: (sep, 1fr), sym, corps))
}

// Le modèle Word a un retrait droit négatif : le texte déborde un peu sur la gouttière.
#let colonne-gauche = pad(right: -4pt, {
  let id = data.identite
  v(HAUT)
  bloc(24pt, 0pt, strong(id.nom))
  ligne(md(id.nationalite), d: 22pt)
  ligne(emph(id.telephone))
  ligne(link("mailto:" + id.email, id.email))
  ligne(if id.linkedin != "" { link(id.linkedin, "Linkedin") } else { text(fill: lien, underline[Linkedin]) })

  section-g(L.langues, 31pt)
  ligne(md(data.langues.natives.titre), d: 15pt)
  for l in data.langues.natives.items { puce([•], md(l), d: 16pt) }
  for (i, l) in data.langues.autres.enumerate() { ligne(md(l), d: if i == 0 { 16pt } else { P }) }

  section-g(L.aptitudes, 21pt)
  ligne(md(data.aptitudes), d: 20pt)

  section-g(L.competences, 22pt)
  for niv in data.competences {
    let items = garder(niv.items)
    if items.len() > 0 {
      ligne(underline(md(niv.niveau)), d: 19.5pt)
      for c in items { puce(text(font: "Courier New", size: 10pt)[o], md(c.nom), sep: 0.5cm) }
    }
  }

  section-g(L.sports, 22pt)
  ligne(md(data.sports), d: 15pt)
  section-g(L.hobbies, 22pt)
  ligne(md(data.hobbies), d: 15pt)
})

// ---------- Colonne de droite ----------
#let T = 11pt           // en-têtes d'entrée
#let PT = 14pt          // interligne des en-têtes (quand ils passent à la ligne)
#let D = 10pt           // descriptions
#let PD = 14.3pt        // interligne des descriptions
#let ENTREE = 20.5pt    // ligne de base précédente → en-tête suivant
#let APRES-SECTION = 22pt
#let SOUS-CADRE = 8pt   // marge sous la ligne de base de l'accroche

#let en-tete(corps) = bloc(T, PT, corps)
// Word coupe les lignes justifiées de façon gloutonne en tolérant des espaces
// resserrées : on reproduit ça avec des espaces plus étroites (étirées ensuite
// par la justification) et le coupeur « simple ».
// (Une description qui tient sur une ligne garde des espaces normales.)
#let description(corps) = pad(right: -3.7pt, layout(zone => {
  let une-ligne = measure(text(size: D, corps)).width <= zone.width
  bloc(D, PD, justify: true, linebreaks: "simple", text(spacing: if une-ligne { 100% } else { 66% }, corps))
}))

#let colonne-droite = {
  v(HAUT)
  bloc(24pt, 0pt, strong(md(variante.titre)))
  gap(32pt - 5pt, 14pt)
  block(
    width: 100%, stroke: 0.5pt + encre, inset: (x: 4pt, top: 5pt, bottom: SOUS-CADRE),
    align(center, bloc(14pt, 0pt, md(variante.accroche))),
  )
  // `d` = distance de la ligne de base précédente au titre de section suivant
  let d = 36pt - SOUS-CADRE

  let exps = garder(data.experiences)
  if exps.len() > 0 {
    gap(d, T)
    titre-section(L.experience)
    d = APRES-SECTION
    for e in exps {
      let t = if "organisme" in e { e.organisme + " – " + tr(e.poste) } else { tr(e.poste) }
      gap(d, T)
      en-tete[*#md(t),* #e.dates, #box(md(e.lieu))]
      if "description" in e {
        gap(12.5pt, D)
        description(md(e.description))
      }
      d = ENTREE
    }
    d = 27pt
  }

  let forms = garder(data.formation)
  if forms.len() > 0 {
    gap(d, T)
    titre-section(L.formation)
    d = APRES-SECTION
    for f in forms {
      gap(d, T)
      en-tete[*#f.dates - #md(f.etablissement),* #box(md(f.lieu))]
      gap(15.5pt, T)
      bloc(T, PT, emph(md(f.diplome)))
      d = ENTREE
      let subs = garder(f.at("sous_items", default: ()))
      if subs.len() > 0 {
        gap(16pt, T)
        bloc(T, P, {
          set text(style: "italic")
          grid(
            columns: (1.25cm, 3.75cm, 1fr), row-gutter: P - cap * T,
            ..subs.map(s => ([], md(s.date), md(s.texte))).flatten(),
          )
        })
        d = 22pt
      }
    }
    d = 31pt
  }

  let extras = garder(data.extrascolaire)
  if extras.len() > 0 {
    gap(d, T)
    titre-section(L.extrascolaire)
    d = APRES-SECTION
    for x in extras {
      gap(d, T)
      en-tete[*#x.dates - #md(x.titre),* #box(md(x.lieu))]
      for (i, l) in x.lignes.enumerate() {
        gap(if i == 0 { 12.5pt } else { 14pt }, D)
        bloc(D, 14pt, md(l))
      }
      d = ENTREE
    }
  }
}

#grid(
  columns: (5.3cm, 1fr), column-gutter: 0.8cm,
  colonne-gauche, colonne-droite,
)
