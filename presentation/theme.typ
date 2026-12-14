// ============================================================
// Tema presentasi: warna, tipografi, dan kerangka Diatypst.
// ============================================================
#import "@preview/diatypst:0.11.0": slides

// ---------- Palet health-tech ----------
#let navy = rgb("#142B45")
#let blue = rgb("#2563EB")
#let soft = rgb("#EAF2FF")
#let teal = rgb("#14B8A6")
#let bg = rgb("#F8FAFC")
#let ink = rgb("#1E293B")
#let muted = rgb("#64748B")
#let rule = rgb("#E2E8F0")
#let red = rgb("#DC2626")
#let amber = rgb("#B45309")

#let font-main = "Segoe UI"
#let font-mono = "Cascadia Code"

// Judul section aktif (heading level 1) untuk "kicker" di header.
#let _current(level, pg) = {
  let found = query(heading.where(level: level)).filter(h => h.location().page() <= pg)
  if found.len() > 0 { found.last().body } else { none }
}

#let _header = context {
  let pg = here().page()
  let title = _current(2, pg)
  let section = _current(1, pg)
  if title != none {
    block(width: 100%, height: 1.6cm, inset: (top: 0.34cm), {
      set par(spacing: 0pt, leading: 0.4em)
      if section != none {
        block(below: 4pt, text(size: 6.8pt, weight: 700, fill: teal.darken(20%), tracking: 0.9pt, upper(section)))
      }
      block(below: 0pt, text(size: 15.5pt, weight: 700, fill: navy, title))
    })
  }
}

#let _footer(left-text, right-text) = context {
  set text(size: 6.8pt, fill: muted)
  grid(
    columns: (1fr, auto, auto),
    column-gutter: 10pt,
    align: (left + horizon, right + horizon, right + horizon),
    left-text,
    right-text,
    box(fill: navy, radius: 3pt, inset: (x: 5pt, y: 2.5pt), text(
      fill: white,
      weight: 700,
      counter(page).display("1"),
    )),
  )
}

// Halaman pemisah section. Deskripsi dibawa oleh `supplement` heading.
#let _divider(it) = {
  counter("hk-section").step()
  page(header: none, footer: none, margin: 0cm, fill: navy, {
    place(top + right, dx: 3.2cm, dy: -3.2cm, circle(radius: 4.6cm, fill: white.transparentize(95%)))
    place(bottom + right, dx: -1.6cm, dy: 2.2cm, circle(radius: 2.6cm, fill: teal.transparentize(82%)))
    place(left + horizon, dx: 1.8cm, block(width: 13cm, {
      set par(spacing: 0pt)
      block(below: 10pt, text(size: 34pt, weight: 700, fill: teal, context counter("hk-section").display("01")))
      block(below: 10pt, text(size: 23pt, weight: 700, fill: white, it.body))
      block(below: 10pt, line(length: 2.2cm, stroke: 2.5pt + teal))
      block(text(size: 10pt, fill: rgb("#C7D7EE"), it.supplement))
    }))
  })
}

#let hk-theme(
  title: none,
  authors: (),
  footer-left: none,
  footer-right: none,
  body,
) = {
  set text(font: font-main, size: 10pt, fill: ink, lang: "id")
  set par(leading: 0.55em, spacing: 0.7em)
  set block(spacing: 7pt)

  show: slides.with(
    title: title,
    authors: authors,
    layout: "medium", // tinggi 10,5 cm
    ratio: 16 / 9,
    title-color: navy,
    bg-color: bg,
    theme: "normal",
    heading-numbering: none,
    first-slide: false, // sampul dibuat sendiri
    toc: false, // agenda dibuat sendiri
    count: none, // nomor slide ada di footer
    footer: false,
  )

  set page(
    margin: (x: 0.8cm, top: 1.72cm, bottom: 0.9cm),
    header: _header,
    header-ascent: 0.5cm, // ruang antara judul dan isi slide
    footer: _footer(footer-left, footer-right),
    footer-descent: 0.36cm,
  )
  show raw: set text(font: font-mono)
  show heading.where(level: 1): _divider

  body
}
