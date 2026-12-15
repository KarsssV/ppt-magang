#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *

== Hak Akses Berlapis (RBAC) #pic("rbac")

#block(below: 7pt)[Role menentukan *apa yang boleh dilakukan*, *data siapa yang terlihat*, dan *menu apa yang tampil*.]

#flow(
  [*Pengguna* masuk dengan token],
  [*Role*: dokter, perawat, admin, supervisor, user biasa/pegawai],
  [*Permission* berupa role yg menaungi kumpulan permission perilaku spesifik],
  [*Middleware* API memeriksa permission atau role],
  [*Data* yg dilihat sesuai cakupan pengguna],
  height: 1.55cm,
  size: 7.8pt,
)

#v(7pt)
#grid(
  columns: (1fr,) * 3,
  column-gutter: 8pt,
  tcard([1 · Rute], accent: navy, height: 2.3cm)[_Middleware_ cek permission atau role; permintaan tanpa kewenangan dibalas `403`.],
  tcard([2 · Cakupan data], accent: blue, height: 2.3cm)[Dokter hanya melihat pasiennya; perawat melihat semua pasien.],
  tcard([3 · Tampilan], accent: teal, height: 2.3cm)[Menu dan tab muncul sesuai peran.],
)
#v(3pt)
#card(side: amber, text(size: 8.2pt)[Admin memegang seluruh permission, tetapi *bukan tenaga medis*. Karena itu penulisan formulir klinis dijaga berdasarkan *role*, bukan permission.])
