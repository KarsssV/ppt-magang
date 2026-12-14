// ============================================================
// Presentasi Laporan Magang Tim — Hasta Khanza
// Compile: typst compile main.typ presentasi-magang.pdf
// Isi slide ada di folder bagian/. File ini hanya mengatur urutan.
// ============================================================
#import "theme.typ": *
#import "tim.typ": *

#show: hk-theme.with(
  title: judul,
  authors: anggota.values().map(a => a.nama),
  footer-left: [Laporan Magang · Hasta Khanza],
  footer-right: [#anggota.values().map(a => a.panggilan).join(" · ")],
)

#include "bagian/00-pembuka/slide.typ"
#include "bagian/01-pendahuluan/slide.typ"
#include "bagian/02-pelaksanaan/slide.typ"
#include "bagian/03-implementasi/00-peta-modul/slide.typ"
#include "bagian/03-implementasi/01-autentikasi/slide.typ"
#include "bagian/03-implementasi/02-hak-akses/slide.typ"
#include "bagian/03-implementasi/03-pemetaan-akun/slide.typ"
#include "bagian/03-implementasi/04-pemeriksaan/slide.typ"
#include "bagian/03-implementasi/05-resep-obat/slide.typ"
#include "bagian/03-implementasi/06-igd-pasien/slide.typ"
#include "bagian/03-implementasi/07-igd-triase-keperawatan/slide.typ"
#include "bagian/03-implementasi/08-igd-kajian-medis/slide.typ"
#include "bagian/03-implementasi/09-tindakan-rawat-inap/slide.typ"
#include "bagian/03-implementasi/10-tindakan-rawat-jalan/slide.typ"
#include "bagian/03-implementasi/11-kode-darurat-aktivasi/slide.typ"
#include "bagian/03-implementasi/12-kode-darurat-status/slide.typ"
#include "bagian/03-implementasi/13-desktop-emergency/slide.typ"
#include "bagian/03-implementasi/14-notifikasi/slide.typ"
#include "bagian/03-implementasi/15-blog/slide.typ"
#include "bagian/03-implementasi/16-request-bug-report/slide.typ"
#include "bagian/03-implementasi/17-integrasi/slide.typ"
#include "bagian/04-hasil-evaluasi/slide.typ"
#include "bagian/05-penutup/slide.typ"
#include "bagian/06-cadangan/slide.typ"
