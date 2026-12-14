#import "../../theme.typ": *
#import "../../components.typ": *
#import "../../tim.typ": *

#heading(level: 1, supplement: [Hasil · Pengujian · Kendala · Pembelajaran · Kesimpulan · Saran])[Evaluasi dan Penutup]

== Hasil Implementasi

#grid(
  columns: (1fr, 1fr, 1fr),
  column-gutter: 9pt,
  tcard([Diimplementasikan], accent: teal, height: 6.4cm, inset: 10pt)[
    #points(
      [Autentikasi, RBAC, dan pemetaan akun Khanza],
      [Pemeriksaan pasien dan resep obat],
      [IGD: pasien, triase, kajian keperawatan dan medis],
      [Tindakan rawat jalan dan rawat inap],
      [Kode darurat: aktivasi, status, dan _desktop_],
      [Notifikasi, blog, request & bug report],
      size: 8.3pt,
    )
  ],
  tcard([Sudah diuji], accent: blue, height: 6.4cm, inset: 10pt)[
    #points(
      [_Black-box testing_ per komponen],
      [*63 skenario* (11 komponen) dan *49 skenario* (6 fitur, laporan Alexis)],
      [Android, Flutter Web, peramban, dan Windows],
      [Akun dokter, perawat, petugas, admin],
      [_Endpoint_ diperiksa dengan Bruno, data dengan HeidiSQL/DBeaver],
      color: blue,
      size: 8.3pt,
    )
  ],
  tcard([Belum / keterbatasan], accent: amber, height: 6.4cm, inset: 10pt)[
    #points(
      [Belum ada _user acceptance testing_ bersama tenaga medis],
      [Diuji di lingkungan pengembangan],
      [Belum ada _audit log_ dan autentikasi dua faktor],
      [Waktu tanggap kode darurat belum dicatat],
      [Status darurat belum pasti sampai ke perangkat _offline_],
      [Hasil laboratorium dan radiologi belum ditampilkan],
      color: amber,
      size: 8.3pt,
    )
  ],
)

== Hasil Pengujian (1/2)

#grid(
  columns: (5.2cm, 1fr),
  column-gutter: 14pt,
  [
    #card(fill: navy, inset: 12pt, height: 4.3cm, align(center + horizon, {
      set par(spacing: 6pt)
      block(text(size: 40pt, weight: 700, fill: white)[63#text(size: 20pt, fill: teal)[\/63]])
      block(text(size: 9pt, fill: rgb("#C7D7EE"))[skenario _black-box_ \ sesuai hasil yang diharapkan])
    }))
    #card(inset: 7pt, text(size: 7.8pt)[Kesalahan yang ditemukan selama pengujian diperbaiki dahulu sebelum skenario dinyatakan berhasil.])
  ],
  [
    #let bar(name, n) = (
      text(size: 7.8pt, name),
      box(width: n / 6 * 5.8cm, height: 8pt, radius: 2pt, fill: teal),
      text(size: 7.8pt, weight: 700)[#n / #n],
    )
    #grid(
      columns: (4.1cm, 5.8cm, 1fr),
      column-gutter: 6pt,
      row-gutter: 4.6pt,
      align: horizon,
      ..bar([Autentikasi & halaman pengguna], 5),
      ..bar([Notifikasi & kotak masuk], 6),
      ..bar([Blog], 5),
      ..bar([Tindakan rawat inap], 6),
      ..bar([Hak akses & pemetaan akun], 6),
      ..bar([Kode darurat _mobile_], 6),
      ..bar([Laporan & permintaan], 5),
      ..bar([Instalasi Gawat Darurat], 6),
      ..bar([Pemeriksaan pasien], 6),
      ..bar([Tindakan rawat jalan], 6),
      ..bar([Desktop Emergency Code], 6),
    )
    #v(5pt)
    #cap[Sumber: buku magang Karla dan Jasmine. Kajian medis, resep, dan status kode darurat ada di slide berikutnya.]
  ],
)

== Hasil Pengujian (2/2)

#grid(
  columns: (5.2cm, 1fr),
  column-gutter: 14pt,
  [
    #card(fill: navy, inset: 12pt, height: 4.3cm, align(center + horizon, {
      set par(spacing: 6pt)
      block(text(size: 40pt, weight: 700, fill: white)[49#text(size: 20pt, fill: teal)[\/49]])
      block(text(size: 9pt, fill: rgb("#C7D7EE"))[skenario _black-box_ \ berstatus berhasil])
    }))
    #card(inset: 7pt, text(size: 7.8pt)[Sebagian fitur juga diuji pada 63 skenario sebelumnya, sehingga kedua angka tidak dijumlahkan.])
  ],
  [
    #clean-table(
      columns: (4.3cm, 1fr, 1.7cm),
      header: ([Fitur], [Yang diperiksa], [Hasil]),
      size: 8.1pt,
      inset: (x: 7pt, y: 5.5pt),
      [Kode darurat], [Kirim kode, ubah status, penolakan `403`, rekaman suara], [*8 / 8*],
      [Kajian medis IGD], [Simpan, ubah, hapus, duplikat `409`, hak tulis dokter], [*10 / 10*],
      [Request & bug report], [Kirim, validasi, hapus, filter status], [*6 / 6*],
      [Tindakan rawat inap], [Daftar, simpan, ubah, hak akses, data master], [*11 / 11*],
      [Resep obat], [Simpan, validasi, riwayat, cakupan dokter], [*7 / 7*],
      [Pasien IGD], [Daftar, pencarian, detail, navigasi formulir], [*7 / 7*],
    )
    #v(4pt)
    #cap[Sumber: laporan magang Alexis.]
  ],
)

== Kendala dan Solusi

#clean-table(
  columns: (5.4cm, 4.6cm, 1fr),
  header: ([Kendala], [Dampak], [Solusi]),
  size: 8.3pt,
  inset: (x: 8pt, y: 8.5pt),
  [*Tiga izin ditulis dengan pemisah `|`* pada satu parameter _middleware_], [Seluruh permintaan master tindakan rawat inap ditolak], [`CheckPermission` menerima daftar izin dipisah koma dan meloloskan pemilik salah satunya],
  [*Token FCM berubah* dan dicari berdasarkan nilainya], [Token tercatat ganda, token lama tetap aktif], [Kunci pencarian diganti menjadi `device_id`; token cukup diperbarui],
  [*CORS pada Flutter Web*], [Gambar artikel dan rekaman suara gagal dimuat], [Media dialirkan lewat rute `/api/v1/media/…` dan alamat di isi blog ditulis ulang],
  [*Endpoint `GET /ranap` lama bermasalah* di server], [Daftar pasien rawat inap tidak bisa diandalkan], [Memakai ulang `/dokter-patients` dengan filter `Ranap`; paginasi dan pencarian ikut berlaku],
)

== Pembelajaran dan Kompetensi

#let learn(title, c, ..items) = tcard(title, accent: c, height: 5.4cm, inset: 10pt)[
  #points(..items, color: c, size: 8.4pt, gap: 8pt)
]
#v(0.3cm)
#grid(
  columns: (1fr,) * 4,
  column-gutter: 9pt,
  learn([Teknis], blue, [Aplikasi _mobile_ dengan Flutter], [REST API dan web dengan Laravel], [Otorisasi berbasis peran], [Notifikasi dengan FCM]),
  learn([Kolaborasi tim], teal, [Pembagian fitur dengan pembimbing lapangan], [_Branch_ per fitur dengan Git], [Membangun di atas kode rekan, dan sebaliknya]),
  learn([Rekayasa perangkat lunak], blue, [Alur analisis hingga pengujian], [Bekerja dengan sistem yang sudah berjalan tanpa mengubah skemanya], [Menelusuri dan memperbaiki galat]),
  learn([Kebutuhan pengguna], teal, [Kewenangan tiap peran di rumah sakit], [Mengikuti alur form SIMRS yang sudah dikenal], [Informasi darurat harus jelas dan tidak terlewat]),
)

== Kesimpulan

#let concl(n, title, body) = card(side: teal, inset: (x: 10pt, y: 8pt), grid(
  columns: (20pt, 4.3cm, 1fr),
  column-gutter: 8pt,
  align: horizon,
  badge(n),
  text(size: 9.4pt, weight: 700, fill: navy, title),
  text(size: 8.4pt, body),
))

#concl(1, [Fitur terimplementasi], [Pemeriksaan, resep, triase, kajian, dan tindakan kini bisa dicatat lewat _mobile_.])
#concl(2, [Integrasi satu pintu], [_Mobile_, web, dan _desktop_ memakai satu REST API; data Khanza tetap terpakai tanpa perubahan skema.])
#concl(3, [Akses terkendali], [RBAC berlapis dan pemetaan akun menentukan pasien serta peran tiap pengguna.])
#concl(4, [Informasi lebih luas], [Kode darurat, notifikasi yang bisa dibaca ulang, dan blog; _mobile_ berjalan di Android dan Web.])
#v(3pt)
#card(fill: navy, inset: 9pt, text(size: 8.8pt, fill: white)[*Kerja tim:* dikerjakan tiga mahasiswa bersama pengembang utama Hasta Khanza, di atas sistem yang sudah berjalan.])

== Saran Pengembangan

#let idea(title, body, c: blue) = tcard(title, accent: c, height: 3.1cm, inset: 9pt)[#body]
#grid(
  columns: (1fr,) * 4,
  gutter: 8pt,
  idea([UAT & pelatihan], [Uji bersama dokter, perawat, dan petugas sebelum dipakai luas.], c: teal),
  idea([Data penunjang], [Hasil laboratorium, radiologi, dan ringkasan rekam medis.]),
  idea([SATUSEHAT], [Integrasi dengan platform Kementerian Kesehatan.]),
  idea([Waktu tanggap], [Catat selang aktivasi–penanganan kode darurat beserta dasbornya.]),
  idea([Pengingat], [Jadwal tindakan atau pemeriksaan ulang pasien rawat inap.]),
  idea([Layanan pasien], [Pendaftaran kunjungan dan informasi antrean daring.]),
  idea([Keamanan], [_Audit log_ data klinis dan autentikasi dua faktor untuk akun berhak luas.], c: teal),
  idea([Pengujian otomatis], [_Unit_ dan _feature test_ pada API agar fitur lama tidak rusak.]),
)
