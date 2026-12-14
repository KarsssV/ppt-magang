#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *

== Integrasi Frontend dan Backend: Alur Code Red

#grid(
  columns: (11.6cm, 1fr),
  column-gutter: 10pt,
  sequence(
    ([Aplikasi Mobile], [REST API Laravel], [MySQL], [FCM & penerima]),
    (
      (0, 1, [① `POST /code-red` multipart + token]),
      (1, 1, [② validasi & simpan audio]),
      (1, 2, [③ `panic_alerts` = AKTIF]),
      (1, 3, [④ kirim topik `emergency`]),
      (1, 2, [⑤ log `SENT`/`FAILED` + kotak masuk]),
      (1, 0, [⑥ JSON: status simpan & notifikasi]),
    ),
    width: 11.6cm,
    row: 0.98cm,
  ),
  [
    #tcard([Simpan dulu, baru kirim], side: teal, size: 7.8pt, inset: 7pt)[Gangguan Firebase tidak menghilangkan data kejadian.]
    #tcard([Respons terpisah], side: blue, size: 7.8pt, inset: 7pt)[Aplikasi bisa menampilkan "tersimpan, namun notifikasi gagal dikirim".]
    #tcard([Pola umum], side: navy, size: 7.8pt, inset: 7pt)[Token `Bearer` → izin → validasi → kueri → JSON. Validasi dilakukan di klien *dan* server.]
    #tcard([Media], side: amber, size: 7.8pt, inset: 7pt)[Audio dialirkan lewat `/api/v1/media/…` agar header CORS terpasang.]
  ],
)
