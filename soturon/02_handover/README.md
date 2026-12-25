# 作業の再開

最初に rules.md、progress.md、decisions.md、logs/ の最新記録を読む。本人の質問は ../04_notes/my_questions.md で確認する。

## PDFの作成

soturon ディレクトリで次のどちらかを実行する。

- 一度だけ出力する場合は `typst compile --root . 01_thesis/main.typ`
- 保存時に自動更新する場合は `typst watch --root . 01_thesis/main.typ`（終了は Ctrl+C）

出力先は 01_thesis/main.pdf。各章の本文は chapters/ に書き、章の追加や並べ替えは main.typ で行う。資料の参照例は `#image("/03_materials/figures/example.png")`。

## 卒論概要

01_thesis/summary/summary.typ を保存して summary.pdf を作成する。端末で確認するときは soturon から `typst compile --root . 01_thesis/summary/summary.typ` を実行する。卒論と概要はそれぞれ独立して出力する。

表紙は `chapters/00_cover.typ`、参考文献は `chapters/08_references.typ`、謝辞は `chapters/09_acknowledgments.typ` で編集する。参考文献データは卒論直下の `references.bib` に登録し、08_references.typ から `../references.bib` で参照する。組版の確認には main.pdf を使う。

## 章単体のプレビュー

各章の冒頭に次の2行を置く。新しい章にも同じ設定を使う。

```typst
#import "../template.typ": typography
#show: typography
```

端末で章単体を出力する場合は soturon から `typst compile --root . 01_thesis/chapters/01_introduction.typ` を実行する。単体では余白や折り返しが変わる場合がある。目次・通し番号・最終配置は main.pdf で確認する。
