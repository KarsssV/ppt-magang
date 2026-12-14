#import "../../theme.typ": *
#import "../../components.typ": *
#import "../../tim.typ": *

== Cadangan: Matriks Hak Akses

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  clean-table(
    columns: (1fr, 4.1cm),
    header: ([Operasi], [Izin / penjaga]),
    size: 8.2pt,
    [Lihat daftar & riwayat pemeriksaan], [`read-doctor-patient`],
    [Buat pemeriksaan], [`create-doctor-patient`],
    [Lihat daftar & detail IGD], [`read-igd`],
    [Baca triase], [`read-igd-triase`],
    [Baca kajian keperawatan], [`read-igd-keperawatan`],
    [Tulis triase & kaj. keperawatan], [`role:dokter,perawat`],
    [Tulis kajian medis], [`role:dokter`],
  ),
  clean-table(
    columns: (1fr, 4.6cm),
    header: ([Operasi], [Izin / penjaga]),
    size: 8.2pt,
    [Baca master tindakan], [salah satu dari 3 izin `read`],
    [Formulir dokter], [`create-tindakan-…-dokter`],
    [Formulir petugas], [`create-tindakan-…-petugas`],
    [Ubah & hapus tindakan], [`update-tindakan-…`],
    [Notifikasi kustom], [`send-custom-notification`],
    [Blog], [`create/update/delete-blog`],
    [Resep obat], [`read/create-doctor-resep`],
  ),
)
#v(5pt)
#card(side: amber, text(size: 8.2pt)[Admin memegang seluruh izin, tetapi *bukan tenaga medis*. Karena itu operasi tulis formulir klinis dijaga berdasarkan *peran*, bukan izin.])

== Cadangan: Pemetaan Tabel Basis Data

#clean-table(
  columns: (5cm, 1fr),
  header: ([Komponen], [Tabel utama]),
  size: 8.4pt,
  inset: (x: 7pt, y: 3pt),
  [Autentikasi], [`users`, `device_tokens`],
  [Hak akses & pemetaan akun], [`roles`, `permissions`, tabel relasi, `akun_khanza`, `dokter`, `petugas`],
  [Kode darurat], [`panic_alerts`, `notification_logs`],
  [Notifikasi], [`custom_notifications`, `notifications`, `device_tokens`],
  [Blog · Laporan], [`blogs` · `report_requests`],
  [Pemeriksaan], [`reg_periksa`, `pasien`, `dokter`, `penjab`, `pemeriksaan_ralan`, `pemeriksaan_ranap`],
  [IGD], [`data_triase_igd` (+ primer, sekunder, skala), `penilaian_awal_keperawatan_igd`, `penilaian_medis_igd`],
  [Resep obat], [`resep_obat`, `resep_dokter`, `resep_dokter_racikan`, `resep_dokter_racikan_detail`],
  [Tindakan rawat inap], [`jns_perawatan_inap`, `rawat_inap_dr`, `rawat_inap_pr`, `rawat_inap_drpr`],
  [Tindakan rawat jalan], [`jns_perawatan`, `rawat_jl_dr`, `rawat_jl_pr`, `rawat_jl_drpr`],
)
#v(4pt)
#cap[Tabel SIMRS Khanza hanya dibaca/ditulis sesuai aturan kolom yang ada; strukturnya tidak diubah. Tabel tambahan memakai kunci utama UUID (kecuali `device_tokens`).]

== Cadangan: Potongan Kode Penting

#grid(
  columns: (1fr, 1fr),
  column-gutter: 10pt,
  [
    #block(below: 4pt)[#text(weight: 700, fill: navy)[Izin majemuk] · `CheckPermission`]
    #card(inset: 8pt)[
      #set text(size: 9.6pt)
      ```php
      $allowed = $user !== null
          && collect($permissions)->some(
              fn (string $p) =>
                  $user->hasPermission($p));

      if (! $allowed) {
          return response()->json([...], 403);
      }
      return $next($request);
      ```
    ]
  ],
  [
    #block(below: 4pt)[#text(weight: 700, fill: navy)[Token per perangkat] · `registerToken`]
    #card(inset: 8pt)[
      #set text(size: 9.6pt)
      ```php
      $deviceToken = DeviceToken
          ::where('user_id', $userId)
          ->where('device_id', $request->device_id)
          ->first();

      if ($deviceToken) {
          $deviceToken->update([
              'device_token' =>
                  $request->device_token,
              'is_active' => true,
          ]);
      } else { DeviceToken::create([...]); }
      ```
    ]
  ],
)
