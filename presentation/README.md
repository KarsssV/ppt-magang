# Presentasi Laporan Magang Tim: Hasta Khanza

Slide Typst dengan [Diatypst 0.11.0](https://typst.app/universe/package/diatypst/), rasio 16:9, untuk Karla, Jasmine, dan Alexis.

```bash
typst compile main.typ presentasi-magang.pdf
```

Cara menambah atau mengubah slide ada di [PANDUAN.md](PANDUAN.md).

## Struktur

```
presentation/
├── main.typ          urutan bagian
├── tim.typ           nama, NRP, dan pemilik tiap modul
├── theme.typ         warna, font, header, footer
├── components.typ    kartu, alur, diagram, tabel
├── assets/logos/
└── bagian/
    ├── 00-pembuka/
    ├── 01-pendahuluan/
    ├── 02-pelaksanaan/
    ├── 03-implementasi/   satu folder per fitur: slide.typ + gambar/
    ├── 04-hasil-evaluasi/
    ├── 05-penutup/
    ├── 06-cadangan/       untuk tanya jawab
    └── _contoh/           template slide baru
```

Diagram digambar langsung dengan Typst.

## Sumber isi dan aset

- Isi slide: buku magang Karla dan Jasmine, serta kode proyek untuk fitur yang tidak dibahas di buku.
- Data pasien, nama staf, dan alamat server pada gambar sudah ditutup.
- Ikon teknologi dari [Simple Icons](https://simpleicons.org); logo ITS dan rumah sakit dari berkas proyek.
