#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Pemeriksaan Pasien #pic("pemeriksaan")

#grid(
  columns: (1fr, auto, auto, auto),
  column-gutter: 8pt,
  align: top,
  [
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      align: top,
      tcard([Daftar pasien & formulir], accent: blue)[
        #points(
          [Pencarian, rentang tanggal, jenis pelayanan, paginasi],
          [Kolom wajib divalidasi di klien dan server],
          [`status_lanjut` menentukan tabel rawat jalan atau inap],
          color: blue, size: 8pt, gap: 4pt,
        )
      ],
      tcard([Riwayat per pasien], accent: teal)[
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
      columns: (1fr, auto, 1fr, auto, 1fr),
      column-gutter: 4pt,
      align: horizon,
      stack(
        spacing: 5pt,
        card(inset: 5pt, width: 100%, align(center, text(size: 7.4pt)[`pemeriksaan_ralan`])),
        card(inset: 5pt, width: 100%, align(center, text(size: 7.4pt)[`pemeriksaan_ranap`])),
      ),
      arrow-r(),
      card(inset: 6pt, width: 100%, accent: blue, align(center, text(size: 7.8pt)[*`unionAll`* \ + penanda `status_lanjut`])),
      arrow-r(),
      card(inset: 6pt, width: 100%, accent: teal, align(center, text(size: 7.8pt)[Urut `tgl` & `jam` terbaru \ *satu linimasa*])),
    )
  ],
  phone(g("daftar-pasien.png"), height: 5.5cm, caption: [Daftar Pasien]),
  phone(g("detail-pemeriksaan.png"), height: 5.5cm, caption: [Detail pemeriksaan]),
  phone(g("formulir-pemeriksaan.png"), height: 5.5cm, caption: [Formulir pemeriksaan]),
)