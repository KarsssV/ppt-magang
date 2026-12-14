#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

#let shot = none // ganti dengan: g("resep.png")

== Pemberian Resep Obat #pic("resep")

#grid(
  columns: (1fr, auto),
  column-gutter: 14pt,
  [
    #block(below: 7pt)[Resep dibuat dari aplikasi _mobile_ dan *ditulis langsung ke tabel resep SIMRS Khanza*.]
    #flow(
      [*Pilih pasien* rawat jalan atau inap],
      [*Isi obat*: cari, jumlah, aturan pakai],
      [*Validasi* di server],
      [*Simpan* dalam satu transaksi],
      height: 1.4cm,
      size: 8pt,
    )
    #v(8pt)
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 8pt,
      tcard([Yang divalidasi], accent: blue, height: 3.3cm)[
        #points(
          [Pasien termasuk cakupan pengguna],
          [Jenis rawat sesuai data registrasi],
          [Obat dan metode racik ada di data master],
          [Perawat wajib memilih dokter penulis resep],
          color: blue, size: 8pt, gap: 4pt,
        )
      ],
      tcard([Penyimpanan], accent: teal, height: 3.3cm)[
        #points(
          [Nomor resep otomatis: tanggal + 4 digit, dikunci agar tidak ganda],
          [API mendukung obat satuan dan racikan],
          [Daftar resep difilter per tanggal; riwayat pemberian obat per pasien],
          size: 8pt, gap: 4pt,
        )
      ],
    )
  ],
  shot-or(shot, [Formulir pemberian resep], "resep.png", width: 3.4cm, height: 6.9cm, caption: [Beri resep]),
)
