#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Login, Beranda, dan Profil #h(4pt) #pic("autentikasi")

#grid(
  columns: (auto, auto, auto, 1fr),
  column-gutter: 10pt,
  phone(g("login.png"), height: 6.9cm, caption: [Login]),
  phone(g("beranda.png"), height: 6.9cm, caption: [Beranda dan menu fitur]),
  phone(g("profil.png"), height: 6.9cm, caption: [Profil (akun uji)]),
  [
    #tcard([Login])[Validasi di klien → `POST /auth/login` → token Sanctum disimpan dan dikirim sebagai `Bearer`.]
    #tcard([Token perangkat])[Dicari berdasarkan `device_id`, sehingga satu perangkat = satu baris.]
    #tcard([Profil])[`GET /auth/me` memuat relasi `roles` agar peran langsung tampil.]
    #tcard([Beranda])[Disusun dari widget terpisah; modul lain cukup menambah kartu menu.]
  ],
)
