// Mobilytics version of Quarto's typst-show.typ partial for the book.
// It passes the words from _quarto.yml to the pages in cover.typ.
// To change a word on the covers, edit _quarto.yml, not this file.
#import "cover.typ": mobilytics-cover, mobilytics-contributors, mobilytics-back
#import "@preview/orange-book:0.7.1": book, part, chapter, appendices

#let mob-accent = brand-color.at("primary", default: rgb("#397f06"))
#let mob-app-version = [$if(app-version)$$app-version$$else$latest$endif$]
#let mob-major = $if(app-major)$[$app-major$]$else$none$endif$
#let mob-app-id = [$if(app-id)$$app-id$$else$–$endif$]
#let mob-doc-id = [$if(doc-id)$$doc-id$$else$–$endif$]
#let mob-built = [$if(built)$$built$$else$–$endif$]

#show: book.with(
  title: [],
  subtitle: none,
  author: "",
  main-color: mob-accent,
  cover-background: none,
  cover: mobilytics-cover(
    accent: mob-accent,
    title: [$title$],
    subtitle: [$if(subtitle)$$subtitle$$else$User manual$endif$],
    author: [$if(cover-author)$$cover-author$$else$$for(by-author)$$it.name.literal$$sep$, $endfor$$endif$],
    major: mob-major,
    app-version: mob-app-version,
    app-id: mob-app-id,
    doc-id: mob-doc-id,
    built: mob-built,
    north: ($for(cover.stops-north)$[$it$], $endfor$),
    south: ($for(cover.stops-south)$[$it$], $endfor$),
  ),
  copyright: mobilytics-contributors(
    accent: mob-accent,
    subtitle: [$if(subtitle)$$subtitle$$else$User manual$endif$],
    intro: [$contributors-intro$],
    people: ($for(contributors)$(name: [$it.name$], role: [$it.role$], affiliation: [$it.affiliation$]), $endfor$),
  ),
$if(toc-depth)$
  outline-depth: $toc-depth$,
$endif$
)

#show: rest => {
  rest
  mobilytics-back(
    accent: mob-accent,
    title: [$title$],
    about: [$back-cover.about$],
    online: [$back-cover.online$],
    disclaimer: [$back-cover.disclaimer$],
    copyright: [$back-cover.copyright$],
    app-version: mob-app-version,
    app-id: mob-app-id,
    doc-id: mob-doc-id,
    built: mob-built,
  )
}
