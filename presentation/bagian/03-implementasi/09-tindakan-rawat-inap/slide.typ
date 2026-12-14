#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Tindakan Rawat Inap #h(4pt) #pic("ranap")

#grid(
  columns: (auto, auto, auto, 1fr),
  column-gutter: 9pt,
  phone(g("ranap-daftar.png"), height: 6.7cm, caption: [Daftar pasien]),
  phone(g("ranap-form.png"), height: 6.7cm, caption: [Formulir tindakan]),
  phone(g("ranap-riwayat.png"), height: 6.7cm, caption: [Riwayat tindakan]),
  [
    #points(
      [*Tab sesuai peran:* Dokter, Petugas, Dokter & Petugas, Riwayat],
      [*Checklist* master tindakan bertarif; bisa dicari],
      [*Jam rawat berjalan* di widget terpisah, sehingga hanya jam yang digambar ulang],
      [Daftar pasien memakai ulang `/dokter-patients` dengan filter `Ranap`],
      [Widget ini menjadi dasar widget bersama rawat jalan],
      size: 8.1pt,
    )
    #v(4pt)
    #card(inset: 6pt, cap[API tindakan: Alexis. Aplikasi mobile: Karla. Identitas pasien dan nama staf ditutup.])
  ],
)
