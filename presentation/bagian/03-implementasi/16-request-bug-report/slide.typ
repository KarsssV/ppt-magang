#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Request Fitur dan Bug Report #pic("request")

#grid(
  columns: (auto, auto, 1fr),
  column-gutter: 11pt,
  phone(g("aduan-form.png"), height: 6.9cm, caption: [Formulir _mobile_]),
  phone(g("aduan-daftar.png"), height: 6.9cm, caption: [Daftar laporan]),
  [
    #tcard([Isi laporan], accent: blue)[Jenis (_bug_, permintaan fitur, lainnya), unit pelapor, unit tujuan, judul, deskripsi, dan tangkapan layar opsional (maks. 5 MB).]
    #label[Status laporan]
    #v(2pt)
    #flow([`open`], [`in_progress`], [`resolved`], [`closed`], height: 0.85cm, gap: 0.3cm, size: 6.8pt)
    #v(6pt)
    #tcard([Web manajemen], accent: teal)[Saring laporan, ubah status, dan catat laporan atas nama pengguna, termasuk tanggal mundur.]
    #card(inset: 6pt, cap[API dan formulir _mobile_: Alexis. Web manajemen: Karla.])
  ],
)
