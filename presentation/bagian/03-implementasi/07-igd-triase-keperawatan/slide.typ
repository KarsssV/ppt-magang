#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== IGD: Triase dan Kajian Keperawatan #h(4pt) #pic("igd-triase")

#grid(
  columns: (auto, auto, auto, 1fr),
  column-gutter: 9pt,
  phone(g("triase-primer.png"), height: 6.5cm, caption: [Triase primer]),
  phone(g("triase-skala.png"), height: 6.5cm, caption: [Pemeriksaan skala]),
  phone(g("kajian-nyeri.png"), height: 6.5cm, caption: [Skala nyeri]),
  [
    #tcard([Triase])[Primer: skala 1–2. Sekunder: skala 3–5. Disimpan dalam *satu transaksi*, mengikuti formulir Khanza.]
    #tcard([Kajian keperawatan])[Tujuh bagian; hasil risiko jatuh _Get Up and Go_ dihitung otomatis.]
    #tcard([Hak tulis])[Hanya peran dokter dan perawat.]
    #tcard([Alur akses], side: teal)[Dibuka dari layar detail pasien IGD.]
  ],
)
