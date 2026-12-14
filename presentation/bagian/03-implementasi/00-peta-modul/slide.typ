#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *

#heading(level: 1, supplement: [Modul aplikasi · Alur fitur · Tampilan · Integrasi frontend dan backend])[Implementasi Sistem]

== Peta Modul Aplikasi

#let group(title, c, ..kunci) = card(accent: c, height: 6.25cm, inset: 8pt, {
  set par(spacing: 0pt)
  block(below: 6pt, height: 0.8cm, text(size: 9.8pt, weight: 700, fill: navy, title))
  for k in kunci.pos() {
    block(below: 3.5pt, width: 100%, height: 0.72cm, radius: 4pt, fill: soft.lighten(25%), inset: (x: 5pt, y: 3pt), grid(
      columns: (1fr, auto),
      column-gutter: 3pt,
      align: (left + horizon, right + horizon),
      rows: 100%,
      text(size: 7.8pt, nama-modul.at(k)),
      stack(dir: ltr, spacing: 2pt, ..modul.at(k).map(titik)),
    ))
  }
})

#grid(
  columns: (1fr,) * 4,
  column-gutter: 8pt,
  group([Akses & Informasi], teal, "autentikasi", "rbac", "pemetaan", "blog", "request"),
  group([Pemeriksaan & Tindakan], blue, "pemeriksaan", "resep", "ranap", "ralan"),
  group([Instalasi Gawat Darurat], teal, "igd-pasien", "igd-triase", "igd-medis"),
  group([Darurat & Komunikasi], blue, "darurat", "status", "desktop", "notifikasi"),
)
#v(3pt)
#align(center, anggota.pairs().map(((id, a)) => [#titik(id) #text(size: 7.6pt)[#a.panggilan]]).join(h(12pt)))
