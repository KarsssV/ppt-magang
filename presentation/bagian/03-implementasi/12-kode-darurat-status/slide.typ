#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

#let shot = none // ganti dengan: g("status-kode.png")

== Penanganan Status Code Red dan Blue #pic("status")

#grid(
  columns: (1fr, auto),
  column-gutter: 14pt,
  [
    #block(below: 7pt)[Kode yang *AKTIF* dapat ditindaklanjuti oleh pengguna yang berwenang.]
    #clean-table(
      columns: (3.1cm, 3.2cm, 1fr),
      header: ([Status baru], [Tombol di _mobile_], [Siapa yang boleh]),
      size: 8.4pt,
      inset: (x: 8pt, y: 6pt),
      [`DITANGANI`], [_Handle_], [Admin atau pemegang izin `update-code-red-alert`],
      [`DIBATALKAN`], [_Cancel_], [Pembuat kode, admin, atau pemegang izin],
      [`NONAKTIF`], [_Deactivate_], [Admin atau pemegang izin],
    )
    #v(8pt)
    #grid(
      columns: (1fr,) * 3,
      column-gutter: 8pt,
      tcard([Diperiksa server], accent: navy, height: 2.6cm)[Setiap perubahan status dicek lewat _policy_ sebelum disimpan.],
      tcard([Disiarkan ulang], accent: blue, height: 2.6cm)[Perubahan dikirim ke perangkat lain dan kotak masuk ikut diperbarui.],
      tcard([Tombol sesuai hak], accent: teal, height: 2.6cm)[Tiap perangkat menanyakan izinnya ke `/code-red/{id}/permissions`.],
    )
  ],
  shot-or(shot, [Tombol tangani / batalkan], "status-kode.png", width: 3.4cm, height: 6.9cm, caption: [Status kode]),
)
