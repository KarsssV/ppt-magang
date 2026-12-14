// ============================================================
// Komponen reusable untuk slide.
// ============================================================
#import "theme.typ": *
#import "tim.typ": *

// ---------- Teks kecil ----------
#let small(body) = text(size: 8pt, fill: muted, body)
#let cap(body) = text(size: 7pt, fill: muted, body)
#let label(body, color: teal.darken(20%)) = text(size: 7pt, weight: 700, fill: color, tracking: 0.7pt, upper(body))

// ---------- Pill / penanda kepemilikan pekerjaan ----------
#let pill(body, color: blue, size: 7pt) = box(
  fill: color.lighten(86%),
  radius: 20pt,
  inset: (x: 5pt),
  outset: (y: 2.4pt),
  text(size: size, weight: 700, fill: color.darken(28%), body),
)

// Penanda pemilik modul; datanya diambil dari tim.typ.
#let pic(kunci) = {
  h(4pt)
  modul.at(kunci).map(id => pill(anggota.at(id).panggilan, color: anggota.at(id).warna)).join(h(3pt))
}
// Titik inisial untuk peta modul.
#let titik(id) = box(width: 11pt, height: 11pt, radius: 6pt, baseline: 2.5pt, fill: anggota.at(id).warna, align(center + horizon, text(size: 6pt, weight: 700, fill: white, anggota.at(id).panggilan.first())))

// ---------- Kartu ----------
#let card(
  body,
  fill: white,
  inset: 8pt,
  width: 100%,
  height: auto,
  accent: none,
  side: none,
) = {
  let base = 0.7pt + rule
  block(
    width: width,
    height: height,
    fill: fill,
    radius: 6pt,
    inset: inset,
    breakable: false,
    stroke: if accent != none {
      (top: 2.2pt + accent, rest: base)
    } else if side != none {
      (left: 2.6pt + side, rest: base)
    } else { base },
    body,
  )
}

// Judul kartu + isi.
#let tcard(title, body, accent: none, side: none, height: auto, inset: 8pt, fill: white, size: 8.2pt) = card(
  accent: accent,
  side: side,
  height: height,
  inset: inset,
  fill: fill,
  {
    set par(spacing: 0pt)
    block(below: 5pt, text(size: 9.2pt, weight: 700, fill: navy, title))
    set text(size: size)
    set par(spacing: 4pt)
    body
  },
)

// ---------- Daftar ----------
#let badge(n, color: blue) = box(
  width: 13pt,
  height: 13pt,
  radius: 7pt,
  fill: color,
  align(center + horizon, text(size: 7pt, weight: 700, fill: white, str(n))),
)

#let points(..items, size: 8.6pt, gap: 6pt, color: teal) = {
  set text(size: size)
  set par(spacing: 0pt, leading: 0.5em)
  grid(
    columns: (7pt, 1fr),
    column-gutter: 4pt,
    row-gutter: gap,
    ..items
      .pos()
      .map(i => (
        box(inset: (top: 0.28em), rect(width: 4pt, height: 4pt, radius: 1pt, fill: color)),
        i,
      ))
      .flatten()
  )
}

#let numbered(..items, size: 8.6pt, gap: 6pt, color: blue) = {
  set par(spacing: 0pt, leading: 0.5em)
  grid(
    columns: (13pt, 1fr),
    column-gutter: 6pt,
    row-gutter: gap,
    align: (left + horizon, left + horizon),
    ..items.pos().enumerate().map(((i, it)) => (badge(i + 1, color: color), text(size: size, it))).flatten()
  )
}

// ---------- Panah & alur ----------
#let arrow-r(len: 0.42cm, color: muted) = box(width: len, height: 6pt, {
  place(left + horizon, line(length: len - 4pt, stroke: 1.1pt + color))
  place(right + horizon, polygon(fill: color, (0pt, 0pt), (5pt, 3pt), (0pt, 6pt)))
})

#let arrow-d(len: 0.34cm, color: muted) = box(width: 6pt, height: len, {
  place(top + center, line(angle: 90deg, length: len - 4pt, stroke: 1.1pt + color))
  place(bottom + center, polygon(fill: color, (0pt, 0pt), (6pt, 0pt), (3pt, 5pt)))
})

// Alur horizontal: setiap item menjadi kotak yang dihubungkan panah.
#let flow(..items, height: 1.3cm, gap: 0.46cm, size: 7.8pt, fill: white, accent: none) = {
  let cols = ()
  let cells = ()
  for (i, it) in items.pos().enumerate() {
    if i > 0 {
      cols.push(gap)
      cells.push(align(center + horizon, arrow-r(len: gap - 0.06cm)))
    }
    cols.push(1fr)
    cells.push(card(height: height, inset: 5pt, fill: fill, accent: accent, align(center + horizon, {
      set par(spacing: 3pt, leading: 0.45em)
      text(size: size, it)
    })))
  }
  grid(columns: cols, align: horizon, ..cells)
}

// Alur vertikal ringkas.
#let vflow(..items, size: 8pt, gap: 0.3cm) = stack(
  spacing: 1.5pt,
  ..items
    .pos()
    .enumerate()
    .map(((i, it)) => {
      let box-it = card(inset: (x: 7pt, y: 5.5pt), {
        set par(spacing: 2pt, leading: 0.45em)
        text(size: size, it)
      })
      if i == 0 { (box-it,) } else { (align(center, arrow-d(len: gap)), box-it) }
    })
    .flatten()
)

// ---------- Gambar aplikasi ----------
#let frame(body, radius: 6pt) = box(clip: true, radius: radius, stroke: 0.9pt + rgb("#CBD5E1"), body)

#let phone(path, height: 6.2cm, caption: none) = {
  let pic = frame(image(path, height: height))
  if caption == none { pic } else {
    grid(columns: 1, align: center, row-gutter: 4pt, pic, cap(caption))
  }
}

#let placeholder(title, file, width: 3.1cm, height: 6.2cm) = block(
  width: width,
  height: height,
  radius: 6pt,
  inset: 6pt,
  fill: soft.lighten(35%),
  stroke: (paint: blue.lighten(45%), thickness: 0.9pt, dash: "dashed"),
  align(center + horizon, {
    set par(spacing: 5pt)
    block(text(size: 8pt, weight: 700, fill: navy)[Screenshot belum tersedia])
    block(text(size: 7.4pt, fill: muted, title))
    block(text(size: 6pt, fill: muted, font: font-mono, file))
  }),
)

// Tampilkan screenshot bila path diisi, selain itu placeholder.
#let shot-or(path, title, file, width: 3.1cm, height: 6.2cm, caption: none) = if path == none {
  placeholder(title, file, width: width, height: height)
} else {
  phone(path, height: height, caption: caption)
}

// ---------- Ikon teknologi (Simple Icons, CC0) ----------
#let icon(name, color, size: 0.62cm) = image(
  bytes(read("assets/logos/" + name + ".svg").replace("<svg ", "<svg fill=\"" + color.to-hex() + "\" ")),
  format: "svg",
  height: size,
)

// ---------- Tabel bersih ----------
#let clean-table(columns: (), header: (), size: 8pt, inset: (x: 6pt, y: 4.2pt), align-cols: left + horizon, ..cells) = {
  set text(size: size)
  set par(spacing: 0pt, leading: 0.45em)
  block(
    radius: 6pt,
    clip: true,
    stroke: 0.7pt + rule,
    table(
      columns: columns,
      inset: inset,
      align: align-cols,
      stroke: (x, y) => (top: if y > 0 { 0.6pt + rule }),
      fill: (x, y) => if y == 0 { navy } else { white },
      table.header(..header.map(h => text(fill: white, weight: 700, h))),
      ..cells,
    ),
  )
}

// ---------- Diagram sekuens ----------
// lanes: array judul; msgs: (from, to, label) dengan indeks lane.
// from == to menggambar catatan proses pada lane tersebut.
#let sequence(lanes, msgs, width: 12cm, row: 0.82cm, head: 0.72cm) = {
  let n = lanes.len()
  let lw = width / n
  let cx(i) = lw * i + lw / 2
  let height = head + row * msgs.len() + 0.15cm
  block(width: width, height: height, breakable: false, {
    for (i, name) in lanes.enumerate() {
      place(top + left, dx: cx(i), dy: head, line(
        angle: 90deg,
        length: height - head,
        stroke: (paint: rgb("#CBD5E1"), thickness: 0.8pt, dash: "dashed"),
      ))
      place(top + left, dx: lw * i + 3pt, block(
        width: lw - 6pt,
        height: head - 0.08cm,
        radius: 5pt,
        fill: navy,
        align(center + horizon, {
          set par(leading: 0.4em)
          text(size: 7.6pt, weight: 700, fill: white, name)
        }),
      ))
    }
    for (k, m) in msgs.enumerate() {
      let (a, b, body) = m
      let y = head + row * k + row * 0.74
      if a == b {
        place(top + left, dx: cx(a) - lw * 0.46, dy: y - 0.4cm, block(
          width: lw * 0.92,
          height: 0.54cm,
          radius: 4pt,
          fill: soft,
          stroke: 0.6pt + blue.lighten(55%),
          inset: (x: 2pt),
          align(center + horizon, {
            set par(leading: 0.35em)
            text(size: 6.8pt, body)
          }),
        ))
      } else {
        let x1 = cx(a)
        let x2 = cx(b)
        let lx = calc.min(x1.cm(), x2.cm()) * 1cm
        let span = calc.abs(x2.cm() - x1.cm()) * 1cm
        place(top + left, dx: lx, dy: y, line(length: span, stroke: 1pt + blue))
        let head-shape = if b > a {
          polygon(fill: blue, (0pt, 0pt), (6pt, 3pt), (0pt, 6pt))
        } else {
          polygon(fill: blue, (6pt, 0pt), (0pt, 3pt), (6pt, 6pt))
        }
        place(top + left, dx: if b > a { x2 - 6pt } else { x2 }, dy: y - 3pt, head-shape)
        place(top + left, dx: lx, dy: y - 0.72cm, block(width: span, height: 0.63cm, align(center + bottom, {
          set par(leading: 0.35em)
          text(size: 7pt, body)
        })))
      }
    }
  })
}
