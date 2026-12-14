#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Aktivasi Kode Darurat di Mobile #h(4pt) #pic("darurat")

#grid(
  columns: (auto, auto, auto, 1fr),
  column-gutter: 9pt,
  phone(g("codered-form.png"), height: 6.7cm, caption: [Lokasi & unit]),
  phone(g("codered-rekam.png"), height: 6.7cm, caption: [Merekam suara]),
  phone(g("codered-selesai.png"), height: 6.7cm, caption: [Siap dikirim]),
  [
    #tcard([Lokasi GPS], side: red)[Diambil otomatis; bila izin ditolak, kode darurat *tetap terkirim*.]
    #tcard([Voice note lintas platform], side: red)[Android: WAV. Web: M4A/AAC atau WebM/Opus, dipilah dengan _conditional import_.]
    #tcard([Penanda simulasi], side: red)[Latihan dibedakan dari kejadian asli, juga di web manajemen.]
    #card(inset: 6pt, cap[API _alert_ dan integrasi dikerjakan bersama; dasar pengiriman FCM dari pengembang utama.])
  ],
)
