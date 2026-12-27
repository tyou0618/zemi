#import "@preview/slydst:0.1.4": *
#import "@preview/codelst:2.0.2": sourcecode
#set text(font: "IPAexMincho", 8.0pt, weight: "black")
#set par(justify: true)
#show "、": ", "
#show "。": ". "

#show: slides.with(
  title: "全体ゼミでの振り返り",
  authors: "923044 高宮悠聖",
  date: "2026年12月25日",
)

== 今週行ったこと( 12/25 )
#text(size: 13pt)[
  - 心理バイアスの追加
  - 論文作成
  - 今後の予定
]


#let flow(body) = block(width: 100%, inset: 5pt, radius: 3pt, fill: rgb("eef4fa"), stroke: .4pt + rgb("b5cadc"), body)
#let note(body) = block(width: 100%, inset: 5pt, radius: 3pt, fill: rgb("f5f5f5"), text(size: 8pt, body))
#set table(inset: 3pt, stroke: .35pt + rgb("bcbcbc"))

== 心理バイアスの追加
#text(size: 11pt)[
  - 前回まではシステムの流れを作成していただけで学習更新をしていなかった
    - 更新できるように変更したが、あくまでまだ数値は適当に入れているだけなので更新することによる精度向上はなかった
  - アンケート実験がなかなかできなかったが今日する予定
    - その正解データをもとに心理バイアスの数値の設定を行う予定
]


== 論文作成
#text(size: 11pt)[
  - 先輩たちの論文を読みながら1章を作成中
    - 日曜までには一旦作成して提出予定
]


== 今後の予定
#text(size: 11pt)[
  - システムの主要部分のみをgithubでパソコンに移送して作成を家で行う
  - 論文作成も同様に行う
  - 今年中に心理バイアスを乗せた予測システムの完成
]

