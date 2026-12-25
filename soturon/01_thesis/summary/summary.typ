#import "template.typ": summary
#show: summary.with(
  id: [XXX-XXX],
  title: [〈論文題目〉],
  author: [〈氏名〉],
  supervisor: [〈教員名〉],
)

= 〈見出し〉
〈本文〉

// 本文が増えたら次の強制段送りを削除し、自動で右段に流す
#colbreak()
= 〈見出し〉
〈本文〉

#heading(numbering: none)[参考文献]
// #bibliography("references.bib", title: none, style: "ieee")
