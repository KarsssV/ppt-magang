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
    #block(below: 7pt)[Formulir dibagi empat langkah agar pengisian panjang tetap mudah diikuti.]
    #flow(
      [*1 · Data pasien* \ anamnesis, keluhan utama],
      [*2 · Riwayat* \ penyakit, obat, alergi],
      [*3 · Fisik* \ GCS, tanda vital, organ],
      [*4 · Rencana* \ penunjang, diagnosis, tatalaksana],
      height: 1.75cm,
      size: 7.8pt,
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
