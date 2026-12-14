#import "../../theme.typ": *
#import "../../components.typ": *
#import "../../tim.typ": *

// ---------- Sampul ----------
#page(header: none, footer: none, margin: 0cm, fill: navy)[
  #set par(spacing: 0pt)
  #place(bottom + left, dx: -2.4cm, dy: 2.6cm, circle(radius: 3cm, fill: teal.transparentize(85%)))
  #grid(
    columns: (1fr, 4.6cm),
    rows: (100%,),
    block(width: 100%, height: 100%, inset: (x: 1cm, y: 0.85cm))[
      #block(below: 13pt, text(size: 7.6pt, weight: 700, fill: teal, tracking: 1.2pt)[LAPORAN MAGANG · EF234722 · 6 SKS])
      #block(below: 13pt, {
        set par(leading: 0.55em)
        text(size: 16.5pt, weight: 700, fill: white, hyphenate: false, judul)
      })
      #block(below: 0pt, line(length: 2.4cm, stroke: 2.5pt + teal))
      #v(1fr)
      #grid(
        columns: (1fr,) * 3,
        column-gutter: 8pt,
        ..anggota.values().map(a => block(width: 100%, inset: (left: 6pt), stroke: (left: 2pt + teal), {
          block(below: 4pt, height: 0.85cm, align(bottom, text(size: 9pt, weight: 700, fill: white, hyphenate: false, a.nama)))
          block(text(size: 7.6pt, fill: rgb("#C7D7EE"))[NRP #if a.nrp == none [(belum diisi)] else [#a.nrp]])
        })),
      )
      #v(10pt)
      #block(below: 4pt, text(size: 8.4pt, fill: white, weight: 700)[Teknik Informatika · Institut Teknologi Sepuluh Nopember])
      #block(below: 4pt, text(size: 8pt, fill: rgb("#C7D7EE"))[RS Bhayangkara Hasta Brata Batu · 3 Agustus – 3 November 2026])
      #block(text(size: 8pt, fill: rgb("#C7D7EE"))[Pembimbing Lapangan: Eko Ari Irawan, S.Kom.])
    ],
    block(width: 100%, height: 100%, fill: white, align(center + horizon, {
      image("../../assets/logos/its.png", width: 3.5cm)
      v(0.7cm)
      image("../../assets/logos/rs-bhayangkara.png", width: 2.4cm)
    })),
  )
]

// ---------- Agenda ----------
== Agenda Presentasi

#let agenda-item(no, title, items) = card(accent: if calc.odd(no) { blue } else { teal }, height: 5.3cm, inset: 10pt, {
  set par(spacing: 0pt)
  block(below: 8pt, text(size: 20pt, weight: 700, fill: blue.lighten(45%))[0#no])
  block(below: 10pt, height: 1.15cm, text(size: 10.5pt, weight: 700, fill: navy, title))
  points(..items, size: 8.4pt)
})

#v(0.5cm)
#grid(
  columns: (1fr,) * 4,
  column-gutter: 9pt,
  agenda-item(1, [Pendahuluan], ([Latar belakang], [Tujuan & ruang lingkup], [Profil instansi])),
  agenda-item(2, [Pelaksanaan & Kontribusi], ([Gambaran Hasta Khanza], [Arsitektur & teknologi], [Tahapan & pembagian tugas])),
  agenda-item(3, [Implementasi Sistem], ([Akses & informasi], [Pelayanan klinis], [Darurat & notifikasi], [Integrasi API])),
  agenda-item(4, [Hasil, Evaluasi & Penutup], ([Pengujian & hasil], [Kendala & solusi], [Pembelajaran], [Kesimpulan & saran])),
)
