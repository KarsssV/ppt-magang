#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *

== Pemetaan Akun Khanza #h(4pt) #pic("pemetaan")

#block(below: 6pt)[*Masalah:* akun Hasta Khanza belum dikenali sebagai dokter atau petugas tertentu di SIMRS Khanza.]

#flow(
  [*Admin* mencari dokter / petugas berdasarkan nama di web],
  [Disimpan ke `akun_khanza`, *terenkripsi AES* (cara yang sama dengan Khanza)],
  [Dicocokkan ke `dokter.kd_dokter` dan `petugas.nip`],
  [*Peran disinkronkan otomatis*: dokter, petugas, perawat],
  [*Cakupan data* pasien mengikuti identitas],
  height: 1.75cm,
  size: 7.8pt,
)

#v(8pt)
#grid(
  columns: (1fr, 1fr),
  column-gutter: 9pt,
  tcard([Dijaga agar aman], side: teal, height: 2.6cm)[
    #points(
      [Peran *admin* tidak pernah diberikan atau dicabut oleh sinkronisasi],
      [Kunci AES dibaca dari konfigurasi, bukan ditulis di kode],
      size: 8.2pt,
    )
  ],
  tcard([Dikelola lewat web manajemen], side: blue, height: 2.6cm)[
    #points(
      [Halaman pengguna dan peran],
      [Halaman pemetaan akun dengan pencarian nama dokter atau petugas],
      color: blue,
      size: 8.2pt,
    )
  ],
)
