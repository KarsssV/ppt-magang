// Salin folder ini untuk membuat slide baru. Ikuti PANDUAN.md.
// Untuk folder di dalam bagian/03-implementasi/ pakai "../../../";
// untuk folder langsung di dalam bagian/ pakai "../../".
#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

// Belum punya screenshot? biarkan none. Sudah punya: g("nama.png")
#let shot = none

== Judul Slide #pic("blog")

#grid(
  columns: (1fr, auto),
  column-gutter: 14pt,
  [
    #block(below: 7pt)[Satu kalimat masalah atau inti fitur.]
    #flow(
      [*Langkah 1*],
      [*Langkah 2*],
      [*Langkah 3*],
    )
    #v(8pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      tcard([Poin utama], accent: blue)[#points([Butir pertama], [Butir kedua], size: 8pt)],
      tcard([Catatan], accent: teal)[Penjelasan singkat.],
    )
  ],
  shot-or(shot, [Nama layar], "nama.png", width: 3.4cm, height: 6.9cm, caption: [Keterangan]),
)
