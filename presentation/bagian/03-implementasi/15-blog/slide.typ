#import "../../../theme.typ": *
#import "../../../components.typ": *
#import "../../../tim.typ": *
#let g(file) = read("gambar/" + file, encoding: none)

== Blog Informasi Kesehatan #pic("blog")

#grid(
  columns: (11cm, 1fr),
  column-gutter: 12pt,
  [
    #frame(image(g("blog-admin.png"), width: 11cm))
    #cap[Web manajemen: artikel berhasil diterbitkan (data uji)]
  ],
  [
    #tcard([Kelola artikel])[Buat, ubah, dan hapus; status `draft` atau `published`; _slug_ unik; editor TinyMCE.]
    #tcard([Tanggal terbit])[Tidak berubah saat artikel disunting.]
    #tcard([Tampil di dua platform])[Alamat media ditulis ulang agar gambar tampil juga di Flutter Web.]
    #tcard([Cakupan])[REST API, web manajemen, dan aplikasi _mobile_.]
  ],
)
