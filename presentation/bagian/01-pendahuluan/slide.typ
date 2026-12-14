#import "../../theme.typ": *
#import "../../components.typ": *
#import "../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

#heading(level: 1, supplement: [Latar belakang · Tujuan dan ruang lingkup · Profil instansi])[Pendahuluan]

== Latar Belakang

#block(below: 11pt)[Rumah sakit sudah memakai *SIMRS Khanza* sehari-hari, tetapi aksesnya terbatas pada komputer yang terpasang aplikasi _desktop_-nya. Rumah sakit juga menyiapkan *akreditasi (20 Oktober 2026)*.]

#let row-lb(a, b, c) = (
  card(inset: (x: 7pt, y: 5pt), side: red.lighten(25%), height: 0.98cm, align(horizon, text(size: 8pt, a))),
  align(center + horizon, arrow-r()),
  card(inset: (x: 7pt, y: 5pt), height: 0.98cm, align(horizon, text(size: 8pt, b))),
  align(center + horizon, arrow-r()),
  card(inset: (x: 7pt, y: 5pt), side: teal, fill: teal.lighten(93%), height: 0.98cm, align(horizon, text(size: 8pt, weight: 700, fill: navy, c))),
)

#grid(
  columns: (1fr, 0.5cm, 1fr, 0.5cm, 4.3cm),
  row-gutter: 3.5pt,
  align: horizon,
  label(color: red)[Kondisi berjalan], [], label(color: muted)[Dampak], [], label[Kebutuhan],
  ..row-lb(
    [Data dicatat lewat SIMRS Khanza _desktop_ (Java)],
    [Tenaga medis harus berada di depan komputer],
    [Akses lewat aplikasi _mobile_],
  ),
  ..row-lb(
    [Formulir SIMRS tidak membatasi tampilan per peran],
    [Kewenangan dokter, perawat, petugas tidak terpisah],
    [RBAC berlapis],
  ),
  ..row-lb(
    [Kode darurat belum terintegrasi; _push notification_ hanya sesaat],
    [Informasi penting mudah terlewat],
    [Kode darurat & kotak masuk],
  ),
  ..row-lb(
    [Akun aplikasi belum terhubung ke identitas dokter/petugas],
    [Pasien tanggung jawab tiap pengguna tidak diketahui],
    [Pemetaan akun Khanza],
  ),
  ..row-lb(
    [Belum ada saluran informasi kesehatan dan pengaduan],
    [Informasi dan keluhan tidak terpusat],
    [Blog, aduan & request],
  ),
)

== Tujuan dan Ruang Lingkup

#grid(
  columns: (1fr, 7.4cm),
  column-gutter: 12pt,
  [
    #label[Tujuan magang]
    #v(2pt)
    #numbered(
      [Mengimplementasikan dan mengembangkan fitur Hasta Khanza],
      [Mengembangkan antarmuka _mobile_ dan web untuk pengguna dan administrasi],
      [Membangun dan mengintegrasikan _backend_ melalui REST API],
      [Mengintegrasikan sistem dengan basis data SIMRS Khanza],
      [Menerapkan proses pengembangan: analisis hingga pengujian fungsional],
      size: 9pt,
      gap: 9pt,
    )
  ],
  [
    #tcard([Ruang lingkup sistem], accent: blue)[
      Aplikasi _mobile_ (Flutter), web manajemen (Laravel), REST API (Laravel), aplikasi _desktop_ Emergency Code (C\#), dan basis data SIMRS Khanza (MySQL).
    ]
    #tcard([Cakupan modul], accent: teal)[
      #set par(leading: 0.95em)
      #for nama in nama-modul.values() [#pill(nama, color: blue, size: 7pt) ]
    ]
  ],
)

== Profil Instansi

#grid(
  columns: (8.2cm, 1fr),
  column-gutter: 12pt,
  [
    #frame(image(g("gedung-rs.jpg"), width: 8.2cm), radius: 8pt)
    #cap[Gedung utama RS Bhayangkara Hasta Brata Batu (dokumentasi laporan) \ Jl. RA. Kartini No. 1, Kota Batu, Jawa Timur]
    #v(2pt)
    #card(side: blue, text(size: 8.2pt)[_"Menjadi Rumah Sakit Pilihan Pertama dan Utama Khususnya untuk Anggota Polri, PNS Polri dan Keluarganya serta Masyarakat Umum di Wilayah Batu dan Sekitarnya"_])
  ],
  [
    #tcard([RS Bhayangkara Tingkat III])[
      Unsur pendukung Pusat Kedokteran dan Kesehatan (Pusdokkes) Polri, dipimpin Kepala Rumah Sakit (Karumkit).
    ]
    #tcard([Layanan dan tugas pokok])[
      #points(
        [Fungsi kedokteran dan kesehatan kepolisian],
        [Pelayanan kesehatan bagi anggota Polri, PNS Polri, keluarga, dan masyarakat umum],
        [Dukungan identifikasi korban bencana (DVI) dan penanganan trauma],
        size: 8.2pt,
        gap: 4pt,
      )
    ]
    #tcard([Relevansi dengan Hasta Khanza], accent: teal, fill: teal.lighten(94%))[
      Operasional rumah sakit memakai SIMRS Khanza. Hasta Khanza memperluas akses ke data tersebut lewat _mobile_ dan web *tanpa menggantikannya*.
    ]
  ],
)
