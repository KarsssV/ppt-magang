#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Tindakan Rawat Jalan #pic("ralan")

#grid(
  columns: (auto, auto, auto, 1fr),
  column-gutter: 9pt,
  phone(g("ralan-daftar.png"), height: 6.7cm, caption: [Daftar pasien]),
  phone(g("ralan-form.png"), height: 6.7cm, caption: [Formulir (data dummy)]),
  phone(g("ralan-riwayat.png"), height: 6.7cm, caption: [Riwayat tindakan]),
  [
    #points(
      [*Satu menu Tindakan* dengan pilihan rawat jalan atau rawat inap],
      [Widget sama dengan rawat inap; berbeda rute dan izin],
      [Tab disusun dari *izin dan peran* pengguna],
      [Jam diambil saat *disimpan*, kecuali diisi manual],
      [Semua kode divalidasi dulu, jadi *tidak ada simpan sebagian*],
      size: 8.1pt,
    )
    #v(4pt)
    #card(inset: 6pt, cap[Identitas pasien dan nama staf ditutup.])
  ],
)
