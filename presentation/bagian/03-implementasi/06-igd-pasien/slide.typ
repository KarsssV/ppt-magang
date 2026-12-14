#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== IGD: Daftar dan Detail Pasien #h(4pt) #pic("igd-pasien")

#grid(
  columns: (auto, auto, 1fr),
  column-gutter: 11pt,
  phone(g("igd-daftar.png"), height: 6.9cm, caption: [Daftar pasien IGD (data dummy)]),
  phone(g("igd-detail.png"), height: 6.9cm, caption: [Detail pasien]),
  [
    #block(below: 5pt)[#label[Alur akses pasien IGD]]
    #vflow(
      [Kartu menu *IGD* di beranda],
      [`GET /api/v1/igd` · pencarian dan paginasi],
      [Detail berdasarkan *nomor rawat*: identitas + ringkasan kajian medis, triase, keperawatan],
      [Tombol menuju tiga formulir klinis],
    )
    #v(3pt)
    #card(side: amber, inset: 7pt, text(size: 7.8pt)[`401` dan `403` diperlakukan sebagai penolakan akses; kode lain dilaporkan beserta kode HTTP agar mudah ditelusuri.])
  ],
)
