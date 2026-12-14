#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Notifikasi Kustom dan Kotak Masuk #h(4pt) #pic("notifikasi")

#block(below: 5pt)[*Masalah:* _push notification_ hanya tampil sesaat, dan admin belum bisa mengirim pemberitahuan biasa.]

#grid(
  columns: (1fr, auto, auto),
  column-gutter: 10pt,
  [
    #flow(
      [Admin pilih target: *satu pengguna* / *satu peran*],
      [API simpan status `pending`, cari token aktif],
      [Kirim FCM → `sent` / `failed` + jumlah berhasil],
      height: 1.55cm,
      gap: 0.34cm,
      size: 7.6pt,
    )
    #v(5pt)
    #tcard([Kotak masuk terpadu], accent: blue)[Satu baris per penerima di tabel `notifications`; `source_type`: `code_red`, `code_blue`, `custom`. Status alert ikut diperbarui.]
    #grid(
      columns: (1fr, 1fr),
      column-gutter: 7pt,
      tcard([Banner], height: 3cm)[_Toast_ biru, tidak berkedip, tetap tampil sampai ditutup; berbeda dari banner darurat.],
      tcard([Halaman notifikasi], height: 3cm)[Filter belum dibaca, tandai semua, tarik untuk memuat ulang, putar rekaman.],
    )
  ],
  phone(g("notifikasi.png"), height: 5.9cm, caption: [Halaman notifikasi]),
  phone(g("notifikasi_berisi.png"), height: 5.9cm, caption: [Notifikasi berisi]),
)