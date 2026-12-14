#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *

== Hak Akses Berlapis (RBAC) #pic("rbac")

#block(below: 7pt)[Peran menentukan *apa yang boleh dilakukan*, *data siapa yang terlihat*, dan *menu apa yang tampil*.]

#flow(
  [*Pengguna* masuk dengan token],
  [*Peran*: dokter, perawat, petugas, admin, supervisor],
  [*Izin* dari peran ditambah izin langsung],
  [*Middleware* API memeriksa izin atau peran],
  [*Data* sesuai cakupan pengguna],
  height: 1.55cm,
  size: 7.8pt,
)

#v(7pt)
#grid(
  columns: (1fr,) * 3,
  column-gutter: 8pt,
  tcard([1 · Rute], accent: navy, height: 2.3cm)[_Middleware_ izin atau peran; permintaan tanpa kewenangan dibalas `403`.],
  tcard([2 · Cakupan data], accent: blue, height: 2.3cm)[Dokter hanya melihat pasiennya; perawat melihat semua pasien.],
  tcard([3 · Tampilan], accent: teal, height: 2.3cm)[Menu dan tab disembunyikan. Ini kenyamanan, bukan pengaman.],
)
#v(3pt)
#card(side: amber, text(size: 8.2pt)[Admin memegang seluruh izin, tetapi *bukan tenaga medis*. Karena itu penulisan formulir klinis dijaga berdasarkan *peran*, bukan izin.])
