// Mobilytics user manual: front cover, contributors page and back cover.
// The words on these pages come from docs/_quarto.yml (see typst-show.typ).
// This file only holds the layout. Sizes are written in CSS pixels of an
// A4 page (794 x 1123 px), the same numbers as the design canvas.

#let px = 0.75pt
#let head-font = ("Space Grotesk", "Inter")
#let body-font = ("Inter",)
#let dark = rgb("#1f2a17")

// Shades of the brand colour, worked out from the one colour in _brand.yml
#let shades(accent) = (
  accent: accent,
  tint: accent.lighten(88%),
  soft: accent.lighten(68%),
  ink: accent.darken(20%),
)

// The four route curves of the cover, in page pixels
#let route-tint   = ((-40, 1180), (120, 900), (260, 860), (420, 760), (700, 560), (860, 420))
#let route-soft   = ((-40, 1060), (160, 860), (300, 800), (470, 700), (720, 520), (860, 300))
#let route-accent = ((60, 1180), (200, 980), (360, 940), (520, 860), (760, 700), (860, 640))
#let route-dashed = ((-40, 980), (140, 820), (280, 760), (440, 660), (700, 440), (860, 180))

// One curve: start, cubic to the middle point, then a smooth cubic to the end
#let route(p, stroke) = curve(
  stroke: stroke,
  curve.move((p.at(0).at(0) * px, p.at(0).at(1) * px)),
  curve.cubic((p.at(1).at(0) * px, p.at(1).at(1) * px), (p.at(2).at(0) * px, p.at(2).at(1) * px), (p.at(3).at(0) * px, p.at(3).at(1) * px)),
  curve.cubic(auto, (p.at(4).at(0) * px, p.at(4).at(1) * px), (p.at(5).at(0) * px, p.at(5).at(1) * px)),
)

// Point on a route at t: 0..1 is the first cubic, 1..2 the second
#let route-point(p, t) = {
  let cubic(a, b, c, d, s) = {
    let k = 1 - s
    (k * k * k * a + 3 * k * k * s * b + 3 * k * s * s * c + s * s * s * d)
  }
  let pick(i) = (p.at(i).at(0), p.at(i).at(1))
  let (p0, c1, c2, p3) = (pick(0), pick(1), pick(2), pick(3))
  if t <= 1 {
    (cubic(p0.at(0), c1.at(0), c2.at(0), p3.at(0), t), cubic(p0.at(1), c1.at(1), c2.at(1), p3.at(1), t))
  } else {
    let r = (2 * p3.at(0) - c2.at(0), 2 * p3.at(1) - c2.at(1))
    let (c4, p5) = (pick(4), pick(5))
    let s = t - 1
    (cubic(p3.at(0), r.at(0), c4.at(0), p5.at(0), s), cubic(p3.at(1), r.at(1), c4.at(1), p5.at(1), s))
  }
}

// Evenly spread stop positions between t0 and t1
#let spread(n, t0, t1) = if n <= 1 { (t1,) } else { range(n).map(i => t0 + (t1 - t0) * i / (n - 1)) }

// A stop name with a thin white edge, anchored at its left or right end
#let stop-label(x, y, name, anchor: left) = context {
  let t(fill, extra) = text(font: body-font, size: 13 * px, weight: 600, fill: fill, stroke: extra)[#name]
  let w = measure(t(dark, none)).width
  let dx = if anchor == right { x * px - w } else { x * px }
  place(top + left, dx: dx, dy: y * px - 10 * px, t(white, 3pt + white))
  place(top + left, dx: dx, dy: y * px - 10 * px, t(dark, none))
}

#let stop-circle(x, y, r, colour, w) = place(top + left,
  dx: (x - r) * px, dy: (y - r) * px,
  circle(radius: r * px, fill: white, stroke: (w * px) + colour))

#let is-interchange(name) = repr(name).contains("Centraal")

#let mark(c, size: 22, label-size: 18) = stack(dir: ltr, spacing: 10 * px,
  box(width: size * px, height: size * px, radius: 6 * px, fill: c.accent),
  box(height: size * px, align(horizon, text(font: head-font, weight: 600, size: label-size * px, tracking: 0.02em, fill: dark)[Mobilytics])),
)

#let kicker(c, body, size: 14) = text(font: body-font, size: size * px, weight: 600, tracking: 0.14em, fill: c.ink, upper(body))

// The App version / App-id / Doc-id / Built table
#let version-table(c, app-version, app-id, doc-id, built) = block(width: 380 * px, {
  line(length: 100%, stroke: (2 * px) + c.accent)
  v(14 * px)
  set text(font: body-font, size: 16 * px, weight: 600, fill: dark)
  let mono(x) = text(font: ("DejaVu Sans Mono",), size: 15 * px, x)
  grid(columns: (1fr, auto), row-gutter: 10 * px,
    [App version], align(right)[#app-version],
    [App-id], align(right, mono(app-id)),
    [Doc-id], align(right, mono(doc-id)),
    [Built], align(right)[#built],
  )
})

// ── Front cover ────────────────────────────────────────────────────────────
#let mobilytics-cover(
  accent: rgb("#397f06"),
  title: [Mobilytics Desktop],
  subtitle: [User manual],
  author: [],
  major: none,
  app-version: [latest],
  app-id: [–],
  doc-id: [–],
  built: [],
  north: (),
  south: (),
) = {
  let c = shades(accent)
  block(width: 100%, height: 100%, {
    // route art
    place(top + left, route(route-tint, (paint: c.tint, thickness: 120 * px, cap: "round")))
    place(top + left, route(route-soft, (paint: c.soft, thickness: 44 * px, cap: "round")))
    place(top + left, route(route-accent, (paint: c.accent, thickness: 14 * px, cap: "round")))
    place(top + left, route(route-dashed, (paint: c.ink, thickness: 3 * px, cap: "round", dash: (2 * px, 10 * px))))
    // Den Haag stops on the upper line
    let ts = spread(north.len(), 0.35, 1.4)
    for (i, name) in north.enumerate() {
      let (x, y) = route-point(route-soft, ts.at(i))
      let big = is-interchange(name)
      stop-circle(x, y, if big { 13 } else { 9 }, c.ink, 4)
      stop-label(x - 16, y - 16, name, anchor: right)
    }
    // Rotterdam stops on the lower line
    let ts = spread(south.len(), 0.45, 1.4)
    for (i, name) in south.enumerate() {
      let (x, y) = route-point(route-accent, ts.at(i))
      let big = is-interchange(name)
      stop-circle(x, y, if big { 15 } else { 9 }, c.accent, if big { 6 } else { 5 })
      if i == south.len() - 1 { stop-label(x - 18, y - 20, name, anchor: right) }
      else { stop-label(x + 16, y + 28, name) }
    }
    // text block
    place(top + left, dx: 72 * px, dy: 72 * px, block(width: 650 * px, {
      mark(c)
      v(60 * px)
      kicker(c, subtitle)
      v(14 * px)
      block(width: 520 * px, par(leading: 0.22em, text(font: head-font, weight: 600, size: 72 * px, tracking: -0.02em, fill: dark)[
        #title#if major != none [ #text(size: 40 * px, tracking: 0em, fill: c.accent)[v#major]]
      ]))
      v(20 * px)
      text(font: body-font, size: 18 * px, fill: dark, author)
      v(40 * px)
      version-table(c, app-version, app-id, doc-id, built)
    }))
  })
}

// ── Contributors page (page 2) ─────────────────────────────────────────────
#let mobilytics-contributors(accent: rgb("#397f06"), subtitle: [User manual], intro: [], people: ()) = {
  let c = shades(accent)
  // fill the whole text area of page 2 so the heading starts at the top
  layout(size => block(width: 100%, height: size.height, {
    set align(top + left)   // orange-book places this page bottom-aligned
    grid(columns: (1fr, auto), align: horizon, mark(c, size: 18, label-size: 15), kicker(c, subtitle, size: 13))
    v(96 * px)
    text(font: head-font, weight: 600, size: 48 * px, tracking: -0.02em, fill: dark)[Contributors]
    v(14 * px)
    block(width: 520 * px, text(font: body-font, size: 16 * px, fill: rgb("#444441"), intro))
    v(40 * px)
    set text(font: body-font, size: 15 * px, fill: dark)
    let head(x) = text(size: 12 * px, weight: 600, tracking: 0.1em, fill: c.ink, upper(x))
    table(
      columns: (34%, 33%, 1fr),
      stroke: (x, y) => (bottom: if y == 0 { (2 * px) + c.accent } else { 1pt + rgb("#d3d1c7") }),
      inset: (x: 0pt, y: 14 * px),
      align: left,
      head[Name], head[Role], head[Affiliation],
      ..people.map(p => (text(weight: 600, p.name), p.role, p.affiliation)).flatten(),
    )
  }))
}

// ── Back cover ─────────────────────────────────────────────────────────────
#let mobilytics-back(
  accent: rgb("#397f06"),
  title: [Mobilytics Desktop],
  about: [],
  online: [],
  disclaimer: [],
  copyright: [],
  app-version: [latest],
  app-id: [–],
  doc-id: [–],
  built: [],
) = {
  let c = shades(accent)
  page(margin: 0pt, header: none, footer: none, numbering: none, background: none, {
    // the front cover's routes, turned around
    place(top + left, rotate(180deg, origin: top + left, reflow: false,
      move(dx: -794 * px, dy: -940 * px, {
        place(top + left, route(route-tint, (paint: c.tint, thickness: 120 * px, cap: "round")))
        place(top + left, route(route-soft, (paint: c.soft, thickness: 44 * px, cap: "round")))
        place(top + left, route(route-accent, (paint: c.accent, thickness: 14 * px, cap: "round")))
        place(top + left, route(route-dashed, (paint: c.ink, thickness: 3 * px, cap: "round", dash: (2 * px, 10 * px))))
      })))
    place(bottom + left, dx: 72 * px, dy: -72 * px, block(width: 650 * px, {
      mark(c)
      v(28 * px)
      text(font: head-font, weight: 600, size: 28 * px, fill: dark)[About #title]
      v(12 * px)
      block(width: 560 * px, par(leading: 0.6em, text(font: body-font, size: 16 * px, fill: dark, about)))
      v(24 * px)
      kicker(c, [Newest version online], size: 13)
      v(4 * px)
      text(font: body-font, size: 16 * px, weight: 600, fill: dark, online)
      v(24 * px)
      block(width: 560 * px, text(font: body-font, size: 13 * px, fill: rgb("#444441"), disclaimer))
      v(28 * px)
      line(length: 100%, stroke: (2 * px) + c.accent)
      v(14 * px)
      set text(font: body-font, size: 13 * px, weight: 600, fill: dark)
      let mono(x) = text(font: ("DejaVu Sans Mono",), x)
      stack(dir: ltr, spacing: 24 * px,
        [App version #app-version], [App-id #mono(app-id)], [Doc-id #mono(doc-id)], [Built #built])
      v(10 * px)
      text(weight: 400, fill: rgb("#444441"), copyright)
    }))
  })
}
