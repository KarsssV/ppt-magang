#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

#let shot = none // ganti dengan: g("kajian-medis.png")

== IGD: Kajian Awal Medis #pic("igd-medis")

#grid(
  columns: (1fr, auto),
  column-gutter: 14pt,
  [
    #block(below: 7pt)[Formulir dibagi *tujuh bagian* yang bisa dibuka dan ditutup sendiri-sendiri.]
    #grid(
      columns: (1fr,) * 4,
      gutter: 6pt,
      ..(
        [Data pasien & anamnesis],
        [Riwayat kesehatan],
        [Pemeriksaan fisik],
        [Status lokalis],
        [Pemeriksaan penunjang],
        [Diagnosis / asesmen],
        [Tatalaksana],
      ).enumerate().map(((i, t)) => card(inset: 5pt, height: 1.15cm, align(center + horizon, text(size: 7.8pt)[*#(i + 1)* · #t]))),
    )
    #v(8pt)
    #grid(
      columns: (1fr,) * 3,
      column-gutter: 8pt,
      tcard([Data Khanza], accent: blue, height: 2.9cm)[Disimpan ke `penilaian_medis_igd` sehingga terbaca juga di SIMRS Khanza.],
      tcard([Hak tulis], accent: navy, height: 2.9cm)[Buat, ubah, dan hapus hanya untuk peran *dokter*.],
      tcard([Cegah ganda], accent: teal, height: 2.9cm)[Satu kajian per tanggal untuk tiap nomor rawat; duplikat ditolak.],
    )
  ],
  shot-or(shot, [Formulir kajian medis IGD], "kajian-medis.png", width: 3.4cm, height: 6.9cm, caption: [Kajian medis]),
)
