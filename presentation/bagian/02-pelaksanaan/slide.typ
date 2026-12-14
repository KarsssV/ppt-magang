#import "../../theme.typ": *
#import "../../components.typ": *
#import "../../tim.typ": *

#heading(level: 1, supplement: [Gambaran proyek · Arsitektur · Teknologi · Tahapan · Pembagian tugas])[Pelaksanaan Magang]

== Gambaran Umum Hasta Khanza

#block(below: 9pt)[Sistem informasi pelayanan kesehatan untuk RS Bhayangkara Hasta Brata Batu, dibangun *di atas basis data SIMRS Khanza* yang sudah berjalan.]

#let app-card(name, tech, body, c) = tcard(name, accent: c, height: 3.55cm, inset: 9pt)[
  #pill(tech, color: c, size: 7pt)
  #v(4pt)
  #body
]
#grid(
  columns: (1fr,) * 4,
  column-gutter: 8pt,
  app-card([Aplikasi Mobile], [Flutter], [Dipakai tenaga medis dan pengguna umum: layanan, formulir klinis, notifikasi darurat.], blue),
  app-card([Web Manajemen], [Laravel], [Dipakai admin dan supervisor: data, konten, dan pengaturan hak akses.], blue),
  app-card([REST API], [Laravel], [Satu-satunya penghubung seluruh aplikasi klien dengan basis data.], teal),
  app-card([Desktop Emergency], [C\# WinForms], [Di unit pelayanan dan pos jaga: kirim dan terima kode RED & BLUE.], blue),
)

#v(3pt)
#card(inset: (x: 9pt, y: 7pt))[
  #label[Pengguna sistem (dibedakan berdasarkan peran)]
  #v(4pt)
  #grid(
    columns: (1fr,) * 3,
    row-gutter: 6pt,
    column-gutter: 8pt,
    ..(
      ([Dokter], [pemeriksaan, formulir IGD, tindakan]),
      ([Perawat], [pemeriksaan, triase, kajian, tindakan]),
      ([Petugas], [tindakan, kode darurat]),
      ([Admin], [konten, notifikasi, hak akses]),
      ([Supervisor], [pantau pelayanan & status darurat]),
      ([Pengguna umum], [informasi dan layanan pasien]),
    ).map(((r, d)) => text(size: 8pt)[*#r* · #text(fill: muted, d)])
  )
]

== Arsitektur Sistem

#let node(title, sub, fill: white, c: blue, height: 1.15cm) = block(
  width: 100%,
  height: height,
  radius: 5pt,
  fill: fill,
  stroke: (top: 2pt + c, rest: 0.7pt + rule),
  inset: 4pt,
  align(center + horizon, {
    set par(spacing: 3pt, leading: 0.4em)
    block(text(size: 8.4pt, weight: 700, fill: navy, title))
    block(text(size: 6.8pt, fill: muted, sub))
  }),
)

#grid(
  columns: (12.2cm, 1fr),
  column-gutter: 12pt,
  {
    set block(spacing: 3pt)
    grid(
      columns: (1fr,) * 3,
      column-gutter: 7pt,
      node([Aplikasi Mobile], [Flutter · Android & Web]),
      node([Web Manajemen], [Laravel · Tailwind CSS]),
      node([Desktop Emergency], [C\# · WinForms]),
    )
    grid(
      columns: (1fr,) * 3,
      align: center,
      arrow-d(len: 0.5cm, color: blue), arrow-d(len: 0.5cm, color: blue), arrow-d(len: 0.5cm, color: blue),
    )
    align(center, cap[HTTP/JSON + token Bearer · _desktop_ memakai _polling_])
    block(width: 100%, radius: 6pt, fill: navy, inset: (x: 8pt, y: 7pt), align(center, {
      set par(spacing: 5pt)
      block(text(size: 9.6pt, weight: 700, fill: white)[Layanan REST API · Laravel])
      block(for (i, s) in ([Sanctum], [Middleware RBAC], [Validasi], [Logika bisnis]).enumerate() {
        if i > 0 { h(3pt); text(size: 7pt, fill: teal)[→]; h(3pt) }
        box(fill: white.transparentize(86%), radius: 4pt, inset: (x: 5pt), outset: (y: 3pt), text(size: 7pt, fill: white, s))
      })
    }))
    grid(
      columns: (1fr,) * 3,
      align: center,
      arrow-d(len: 0.5cm), arrow-d(len: 0.5cm), arrow-d(len: 0.5cm),
    )
    grid(
      columns: (1fr,) * 3,
      column-gutter: 7pt,
      node([MySQL · koneksi utama], [hak akses, kode darurat, notifikasi, blog, laporan, pemetaan akun], c: teal, height: 1.4cm),
      node([MySQL · koneksi `khanza`], [pasien, registrasi, pemeriksaan, triase, tindakan], c: teal, fill: teal.lighten(93%), height: 1.4cm),
      node([Firebase Cloud Messaging], [_push notification_ ke aplikasi _mobile_], c: amber, height: 1.4cm),
    )
    v(2pt)
    grid(
      columns: (1fr,) * 3,
      column-gutter: 7pt,
      [],
      align(center, {
        cap[↕ dibaca & ditulis bersama]
        block(above: 2pt, card(inset: 3pt, text(size: 7pt)[SIMRS Khanza _desktop_ (Java)]))
      }),
      [],
    )
  },
  [
    #tcard([Satu pintu data], side: blue)[Klien tidak pernah menulis langsung ke basis data. Aturan bisnis dan hak akses terpusat di API.]
    #tcard([Skema Khanza utuh], side: teal)[Data dari Hasta Khanza langsung terlihat di SIMRS Khanza, dan sebaliknya.]
    #tcard([Dua koneksi DB], side: amber)[Tabel tambahan hanya dibuat untuk kebutuhan yang tidak ada di SIMRS Khanza.]
  ],
)

== Teknologi dan Tools

#let tech(name, role, file, color) = card(height: 2.55cm, inset: 6pt, align(center + horizon, {
  set par(spacing: 4pt, leading: 0.4em)
  block(icon(file, color))
  block(text(size: 8.6pt, weight: 700, fill: navy, name))
  block(text(size: 6.9pt, fill: muted, role))
}))

#grid(
  columns: (1fr,) * 5,
  gutter: 7pt,
  tech([Flutter], [aplikasi _mobile_], "flutter", rgb("#02569B")),
  tech([Dart], [logika & _state_], "dart", rgb("#0175C2")),
  tech([Laravel], [REST API & web], "laravel", rgb("#FF2D20")),
  tech([PHP], [bahasa _server-side_], "php", rgb("#777BB4")),
  tech([MySQL], [basis data], "mysql", rgb("#4479A1")),
  tech([Firebase FCM], [_push notification_], "firebase", rgb("#DD6B20")),
  tech([Tailwind CSS], [antarmuka web], "tailwindcss", rgb("#06B6D4")),
  tech([C\# · .NET 8], [aplikasi _desktop_], "dotnet", rgb("#512BD4")),
  tech([Git], [_version control_], "git", rgb("#F05032")),
  tech([Bruno], [uji _endpoint_ API], "bruno", rgb("#D97706")),
)

#v(3pt)
#card(inset: (x: 9pt, y: 6pt), text(size: 8pt)[*Pendukung:* REST API (HTTP/JSON) · Laravel Sanctum (token) · HeidiSQL & DBeaver (mengamati struktur basis data) · NAudio (audio _desktop_)])

== Tahapan Pelaksanaan

#label[Metodologi magang (Bab I)]
#v(1pt)
#flow(
  [*Perumusan masalah* \ pelajari sistem berjalan],
  [*Studi literatur* \ teknologi yang dipakai],
  [*Analisis & perancangan* \ halaman, endpoint, data],
  [*Implementasi* \ mobile, web, API],
  [*Pengujian & evaluasi* \ _black-box_, perbaikan],
  [*Kesimpulan & saran*],
  height: 1.5cm,
  gap: 0.34cm,
  size: 7.4pt,
)

#v(8pt)
#label(color: blue)[Linimasa pekerjaan tim · 3 Agustus – 3 November 2026]
#v(1pt)
#let fase(waktu, title, items) = tcard(title, accent: blue, height: 4.1cm, inset: 8pt)[
  #pill(waktu, color: blue)
  #v(4pt)
  #points(..items, size: 7.7pt, gap: 3.5pt)
]
#grid(
  columns: (1fr,) * 4,
  column-gutter: 8pt,
  fase([3 – 18 Agustus], [Fondasi & darurat], ([RBAC dan autentikasi], [API _panic alert_], [Code Red & Code Blue], [Banner dan suara darurat])),
  fase([19 – 31 Agustus], [Penanganan darurat], ([Tangani / batalkan kode], [Banner bertumpuk], [Banner beranda], [Profil pengguna])),
  fase([1 – 30 September], [Notifikasi & bug], ([Perbaikan _bug_ notifikasi & banner], [Notifikasi & kotak masuk], [Blog, request & bug report], [Pemeriksaan & resep])),
  fase([1 Okt – 3 Nov], [IGD & penutupan], ([Pasien IGD, triase, kajian], [Tindakan rawat inap & jalan], [Pengujian & perbaikan], [Penyusunan laporan])),
)

== Pembagian Tugas Tim

#block(below: 9pt)[Tiga mahasiswa bekerja bersama pengembang utama Hasta Khanza. Tanda *+ nama* berarti modul dikerjakan bersama.]

#grid(
  columns: (1fr,) * 3,
  column-gutter: 10pt,
  ..anggota.pairs().map(((id, a)) => card(accent: a.warna, height: 6.1cm, inset: 10pt, {
    set par(spacing: 0pt)
    block(below: 9pt, height: 0.8cm, text(size: 9.6pt, weight: 700, fill: navy, hyphenate: false, a.nama))
    let baris = ()
    for (kunci, orang) in modul {
      if id in orang {
        let lain = orang.filter(x => x != id).map(x => anggota.at(x).panggilan)
        baris.push([#nama-modul.at(kunci)#if lain.len() > 0 [ #text(fill: muted)[\+ #lain.join(", ")]]])
      }
    }
    points(..baris, size: 8pt, gap: 4.5pt, color: a.warna)
  })),
)
