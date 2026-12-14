#import "../../theme.typ": *
#import "../../components.typ": *
#import "../../tim.typ": *

#page(header: none, footer: none, margin: 0cm, fill: navy)[
  #set par(spacing: 0pt)
  #place(top + right, dx: 3cm, dy: -3cm, circle(radius: 4.4cm, fill: white.transparentize(95%)))
  #place(bottom + left, dx: -2cm, dy: 2.2cm, circle(radius: 2.8cm, fill: teal.transparentize(84%)))
  #align(center + horizon)[
    #block(below: 14pt, text(size: 34pt, weight: 700, fill: white)[Terima Kasih])
    #block(below: 14pt, line(length: 2.4cm, stroke: 2.5pt + teal))
    #block(below: 26pt, text(size: 12pt, fill: rgb("#C7D7EE"))[Kami siap menerima pertanyaan dan masukan.])
    #block(below: 5pt, text(size: 9.5pt, weight: 700, fill: white, anggota.values().map(a => a.nama).join([#h(8pt)·#h(8pt)])))
    #block(text(size: 8pt, fill: rgb("#C7D7EE"))[Teknik Informatika ITS])
  ]
]
