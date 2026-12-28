// 卒論全体と章単体で共通の文字組み
#let typography(body) = {
  set text(lang: "ja", font: "Noto Serif JP", size: 12pt, top-edge: 0.88em, bottom-edge: 0.12em)
  // 原稿の句読点は組版時に半角へ統一
  show regex("[、，]"): _ => ","
  show regex("[。．]"): _ => "."
  show regex("[A-Za-z0-9]+"): set text(font: "Times New Roman")
  set par(justify: true, leading: 4.6pt, spacing: 4.6pt, first-line-indent: (amount: 1em, all: true))
  set heading(numbering: (..ns) => if ns.pos().len() == 1 {
    [第 #ns.pos().first() 章]
  } else { numbering("1.1", ..ns) })
  show heading: set text(font: "Noto Sans JP", weight: "medium")
  show heading.where(level: 1): set text(size: 24pt)
  show heading.where(level: 2): set text(size: 17pt)
  show heading.where(level: 3): set text(size: 14pt)
  show heading.where(level: 1): set block(below: 27pt)
  show heading.where(level: 2): set block(above: 20pt, below: 17pt)
  show outline: set par(first-line-indent: 0pt)
  show outline.entry: set block(above: 9pt)
  show outline.entry.where(level: 1): set block(above: 22pt)
  set figure(numbering: n => context [#counter(heading).get().first().#n])
  show figure.caption: set figure.caption(separator: [: ])
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set text(size: 10pt)
  body
}

// ページ設定は卒論全体に一度だけ適用する
#let thesis(body) = {
  set page(paper: "a4", margin: (x: 20mm, top: 69pt, bottom: 70pt), footer-descent: 18pt, number-align: center)
  typography(body)
}

#let chapter-start() = {
  pagebreak()
  counter(figure.where(kind: image)).update(0)
  counter(figure.where(kind: table)).update(0)
  v(46pt)
}
