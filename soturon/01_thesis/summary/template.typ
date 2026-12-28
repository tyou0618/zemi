#let summary(id: [], title: [], author: [], supervisor: [], body) = {
  set page(paper: "a4", margin: (x: 20mm, top: 64pt, bottom: 80pt))
  set text(lang: "ja", font: "Noto Serif JP", size: 9pt,
    top-edge: 0.88em, bottom-edge: 0.12em)
  // 原稿の句読点は組版時に半角へ統一
  show regex("[、，]"): _ => ","
  show regex("[。．]"): _ => "."
  show regex("[A-Za-z0-9]+"): set text(font: "Times New Roman")
  set par(spacing: 0pt, leading: 1.5pt)
  text(size: 12pt, id)
  v(8pt)
  align(center, text(size: 14pt, font: "Noto Sans JP", title))
  v(20pt)
  align(center, text(size: 10pt)[#author #h(1em) 指導教員: #supervisor])
  v(31pt)
  set par(justify: true, first-line-indent: (amount: 1em, all: true))
  set heading(numbering: "1.")
  show heading: set text(size: 10pt, font: "Noto Sans JP", weight: "medium")
  show heading: set block(above: 8pt, below: 10pt)
  show heading: set align(center)
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.caption: set figure.caption(separator: [: ])
  columns(2, gutter: 14mm, body)
}
