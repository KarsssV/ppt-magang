// ============================================================
// DATA TIM — ubah di sini, seluruh slide ikut menyesuaikan.
// ============================================================
#import "theme.typ": *

#let judul = "Implementasi dan Pengembangan Sistem Informasi Pelayanan Kesehatan Terintegrasi pada Aplikasi Hasta Khanza Rumah Sakit Bhayangkara Hasta Brata Batu"

#let anggota = (
  karla: (nama: "Karla Vania Widjanarko", panggilan: "Karla", nrp: "5025231123", warna: teal.darken(10%)),
  jasmine: (nama: "Jasmine Firdhousy Muslich", panggilan: "Jasmine", nrp: "5025231051", warna: blue),
  alexis: (nama: "Imelda Alexis Jovita", panggilan: "Alexis", nrp: "5025231032", warna: rgb("#7C3AED")), // isi nrp: "..."
)

// Siapa mengerjakan modul apa. Satu modul boleh lebih dari satu orang,
// tetapi tulis tetap dalam bentuk daftar: ("karla",) atau ("alexis", "karla").
#let modul = (
  "autentikasi": ("karla",),
  "rbac": ("jasmine",),
  "pemetaan": ("karla",),
  "pemeriksaan": ("jasmine", "karla"),
  "resep": ("alexis",),
  "igd-pasien": ("alexis", "karla"),
  "igd-triase": ("jasmine",),
  "igd-medis": ("alexis",),
  "ranap": ("alexis", "karla"),
  "ralan": ("jasmine",),
  "darurat": ("jasmine", "alexis",),
  "status": ("alexis",),
  "desktop": ("jasmine", "alexis",),
  "notifikasi": ("karla",),
  "blog": ("karla",),
  "request": ("alexis", "karla"),
  "web-manajemen": ("karla",),
)

#let nama-modul = (
  "autentikasi": "Login & profil",
  "rbac": "Hak akses (RBAC)",
  "pemetaan": "Pemetaan akun",
  "pemeriksaan": "Pemeriksaan pasien",
  "resep": "Resep obat",
  "igd-pasien": "Pasien IGD",
  "igd-triase": "Triase & kajian keperawatan",
  "igd-medis": "Kajian medis",
  "ranap": "Tindakan rawat inap",
  "ralan": "Tindakan rawat jalan",
  "darurat": "Aktivasi kode darurat",
  "status": "Penanganan status kode",
  "desktop": "Desktop Emergency",
  "notifikasi": "Notifikasi & kotak masuk",
  "blog": "Blog",
  "request": "Request & bug report",
  "web-manajemen": "Web manajemen",
)
