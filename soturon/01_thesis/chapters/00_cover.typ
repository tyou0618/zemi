#import "../template.typ": typography
#show: typography

// 題目は2行分の高さで中央揃え
#let field(y, size, body) = place(top + center, dy: y - 71pt, text(size: size, body))
#field(315pt, 16pt)[2026年度 卒業論文]
#place(top + center, dy: 302pt, block(width: 100%, height: 68pt)[
  #set par(leading: 11pt)
  #align(center + horizon, text(size: 36pt, weight: "bold")[心理的行動特性を考慮した \
    歩行者行動予測の研究])
])
#field(541pt, 18pt)[大阪工業大学 ロボティクス＆デザイン工学部]
#field(566pt, 18pt)[システムデザイン工学科]
#field(591pt, 18pt)[知能ロボティクス研究室]
#field(626pt, 24pt)[髙宮 悠聖]
#field(701pt, 18pt)[指導教員]
#field(736pt, 18pt)[小林 裕之 ]
