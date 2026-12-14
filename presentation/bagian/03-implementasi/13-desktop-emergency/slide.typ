#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Aplikasi Desktop Emergency Code #h(4pt) #pic("desktop")

#grid(
  columns: (8.6cm, 1fr),
  column-gutter: 12pt,
  [
    #frame(image(g("desktop-popup.png"), width: 8.6cm))
    #cap[Uji _popup_ darurat dengan penanda simulasi; alamat server dan nama staf ditutup]
  ],
  [
    #vflow(
      [Login dengan akun Hasta Khanza],
      [_Polling_ `GET /api/v1/code-red` tiap 3 detik (1–60)],
      [Alert *AKTIF*, bukan milik sendiri, jendela tidak fokus],
      [Alarm + _popup_ + putar _voice note_],
      [Aksi: `DITANGANI` · `NONAKTIF` · `DIBATALKAN`],
      gap: 0.28cm,
      size: 8pt,
    )
    #v(4pt)
    #card(side: blue, inset: 7pt, text(size: 7.8pt)[*Mengapa polling, bukan FCM?* Tetap bekerja di jaringan lokal rumah sakit tanpa konfigurasi _push_ di komputer unit.])
  ],
)
