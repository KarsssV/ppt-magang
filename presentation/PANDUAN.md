# Panduan untuk Tim: Menambah dan Mengubah Slide

Untuk Karla, Jasmine, dan Alexis. Setiap fitur punya folder sendiri, jadi kalian bisa mengerjakan bagian masing-masing tanpa saling menimpa.

## 1. Persiapan (sekali saja)

1. Pasang Typst: `winget install --id Typst.Typst` di Windows, atau unduh dari <https://typst.app>.
2. Ambil seluruh folder `presentation/`.
3. Opsional: pasang ekstensi **Tinymist** di VS Code untuk pratinjau.

Font yang dipakai **Segoe UI** dan **Cascadia Code** (bawaan Windows 11). Di Mac atau Linux, tata letak bisa bergeser karena font pengganti; ganti `font-main` dan `font-mono` di `theme.typ` lalu periksa ulang.

## 2. Kompilasi

Jalankan dari folder `presentation/`:

```bash
typst compile main.typ presentasi-magang.pdf
# atau pratinjau otomatis:
typst watch main.typ presentasi-magang.pdf
```

Selalu kompilasi `main.typ`, bukan `slide.typ` di dalam folder.

## 3. Bagian masing-masing

Folder di `bagian/03-implementasi/`:

| Folder | Pemilik | Yang masih perlu |
|---|---|---|
| `00-peta-modul` | otomatis dari `tim.typ` | |
| `01-autentikasi` | Karla | |
| `02-hak-akses` | Jasmine | periksa isi |
| `03-pemetaan-akun` | Karla | |
| `04-pemeriksaan` | Jasmine, Karla | screenshot |
| `05-resep-obat` | Alexis | screenshot, periksa isi |
| `06-igd-pasien` | Alexis, Karla | periksa isi |
| `07-igd-triase-keperawatan` | Jasmine | periksa isi |
| `08-igd-kajian-medis` | Alexis | screenshot, periksa isi |
| `09-tindakan-rawat-inap` | Alexis, Karla | periksa isi |
| `10-tindakan-rawat-jalan` | Jasmine | periksa isi |
| `11-kode-darurat-aktivasi` | Karla | |
| `12-kode-darurat-status` | Alexis | screenshot, periksa isi |
| `13-desktop-emergency` | Jasmine | periksa isi |
| `14-notifikasi` | Karla | screenshot banner |
| `15-blog` | Karla | |
| `16-request-bug-report` | Alexis, Karla | periksa isi |
| `17-integrasi` | bersama | |

"Periksa isi" artinya slide disusun dari kode dan buku magang, belum dicek oleh orang yang mengerjakannya.

## 4. Menambahkan screenshot

1. Tutup dulu nama pasien, no. RM, no. rawat, nama staf, alamat server, email, dan token. Pakai data dummy.
2. Simpan gambar ke folder `gambar/` di dalam folder fitur.
3. Di `slide.typ` folder itu, ubah baris paling atas:

```typst
#let shot = none                      // sebelum
#let shot = g("resep.png")            // sesudah
```

Kotak "Screenshot belum tersedia" otomatis berganti gambar.

## 5. Menambah slide baru

1. Salin `bagian/_contoh/` ke `bagian/03-implementasi/18-nama-fitur/`.
2. Ubah judul dan isi `slide.typ`. Ganti `#pic("blog")` dengan kunci modul kalian.
3. Daftarkan di `main.typ`, pada urutan yang diinginkan:

```typst
#include "bagian/03-implementasi/18-nama-fitur/slide.typ"
```

4. Jika modulnya baru, tambahkan di `tim.typ`, pada `modul` dan `nama-modul` dengan kunci yang sama:

```typst
"laboratorium": ("jasmine",),     // di modul
"laboratorium": "Laboratorium",   // di nama-modul
```

Kalau ingin modul itu muncul di Peta Modul, tambahkan juga kuncinya di `00-peta-modul/slide.typ`. Tiap kolom muat paling banyak lima modul.

Satu fitur bisa punya beberapa slide: tulis beberapa `== Judul` dalam satu `slide.typ`.

## 6. Mengubah pembagian tugas, nama, atau NRP

Cukup ubah `tim.typ`. Sampul, pembagian tugas, peta modul, label di judul slide, dan footer ikut berubah.

**Alexis: isi NRP** di `tim.typ`, ganti `nrp: none` menjadi `nrp: "..."`.

Label yang ditulis sebagai kalimat biasa di dalam slide (misalnya "API tindakan: Alexis. Aplikasi mobile: Karla.") perlu diubah manual.

## 7. Komponen yang bisa dipakai

| Komponen | Kegunaan |
|---|---|
| `tcard([Judul], accent: blue)[isi]` | Kartu berjudul |
| `points([a], [b], size: 8pt)` | Daftar butir |
| `flow([1], [2], [3])` | Alur mendatar |
| `vflow([1], [2])` | Alur menurun |
| `phone(g("x.png"), height: 6.7cm, caption: [..])` | Screenshot ponsel |
| `frame(image(g("x.png"), width: 11cm))` | Screenshot web atau desktop |
| `shot-or(shot, [judul], "x.png")` | Screenshot atau kotak pengganti |
| `clean-table(columns: (..), header: (..), ..)` | Tabel |

## 8. Aturan supaya rapi

- Satu `== Judul` = satu halaman. Kalau isinya terlalu panjang, ia tumpah ke halaman baru dengan judul yang sama. Kurangi teks atau pecah jadi dua slide.
- Setelah mengubah, buka PDF dan periksa slide kalian serta slide sesudahnya.
- Jangan mengarang hasil uji, angka performa, atau jumlah pengguna.
- Kirim balik hanya folder fitur kalian (dan `tim.typ` bila diubah) supaya mudah digabung.
