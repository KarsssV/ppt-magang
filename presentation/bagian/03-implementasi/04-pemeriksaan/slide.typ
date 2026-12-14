#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

#let shot = none // ganti dengan: g("pemeriksaan.png")

== Pemeriksaan Pasien #pic("pemeriksaan")

#grid(
  columns: (1fr, auto),
  column-gutter: 14pt,
  [
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      tcard([Daftar pasien & formulir], accent: blue, height: 3.3cm)[
        #points(
          [Pencarian, rentang tanggal, jenis pelayanan, paginasi],
          [Kolom wajib divalidasi di klien dan server],
          [`status_lanjut` menentukan tabel rawat jalan atau inap],
          color: blue, size: 8pt, gap: 4pt,
        )
      ],
      tcard([Riwayat per pasien], accent: teal, height: 3.3cm)[
        #points(
          [Seluruh kunjungan terbaca di satu layar, bukan per nomor rawat],
          [Layar riwayat dan detail beserta _endpoint_-nya],
          size: 8pt, gap: 4pt,
        )
      ],
    )
    #v(8pt)
    #label[Cara riwayat disusun]
    #v(2pt)
    #grid(
      columns: (3.4cm, 0.5cm, 3.4cm, 0.5cm, 1fr),
      align: horizon,
      stack(
        spacing: 5pt,
        card(inset: 6pt, align(center, text(size: 7.6pt)[`pemeriksaan_ralan`])),
        card(inset: 6pt, align(center, text(size: 7.6pt)[`pemeriksaan_ranap`])),
      ),
      align(center, arrow-r()),
      card(accent: blue, align(center, text(size: 8pt)[*`unionAll`* \ + penanda `status_lanjut`])),
      align(center, arrow-r()),
      card(accent: teal, align(center, text(size: 8pt)[Urut `tgl` & `jam` terbaru \ *satu linimasa*])),
    )
  ],
  shot-or(shot, [Daftar / riwayat pemeriksaan], "pemeriksaan.png", width: 3.4cm, height: 6.9cm, caption: [Pemeriksaan]),
)
