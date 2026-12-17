#let conf(
  doc
) = {
  // 全体ページ設定
  set page(
    paper: "a4", // ページサイズ
    margin: (top: 20mm, bottom: 25mm, left: 20mm, right: 20mm), // 余白
    numbering: "1", // ページ番号
  )

  // 本文テキスト設定
  set text(
    lang: "ja", // 日本語用各種基本設定を適用
    // 英字フォントに"Libertinus Serif" (Times New Roman互換フォント，typst組み込み)
    // 日本語フォントに "BIZ UDP明朝" を指定
    font: ("Libertinus Serif", "BIZ UDMincho"),
    size: 10.5pt, // 本文フォントサイズ
  )

  // 本文段落設定
  set par(
    first-line-indent: (
      amount: 1em,
      all: true,
    ), // 段落の最初に１文字分インデントする
    spacing: 1.0em, // 段落間のスペース
  )

  // 見出しの設定
  set heading(numbering: "1.")
  show heading: set text(
    // 英字フォントに"Libertinus Serif" (Times New Roman互換フォント，typst組み込み)
    // 日本語フォントに "BIZ UDPゴシック" を指定
    font: ("Libertinus Serif", "BIZ UDGothic"),
    size: 12pt, // 見出しフォントサイズ
  )
  show heading: set block(below: 1.0em) // 見出しの下の空白
  show heading.where(level: 1): it => {
    pagebreak(weak: true)
    it
  } // 最上位見出しの前で改ページする

  // 図表の設定
  show figure.caption: set text(size: 9pt) // 見出しのサイズ
  show figure.where(
    kind: table
  ): set figure.caption(position: top) // 表の見出し位置
  show figure: set block(above: 1.0em, below: 1.0em) // 図表の前後の空白

  // コードブロックの構文ハイライトを無効化（モノクロ印刷時の可読性のため）
  set raw(theme: none)
  // コードブロック(Raw Text)の枠線設定
  show raw.where(block: true): code => block(
    width: 100%,
    stroke: 0.6pt + black, // または 四方枠なら 0.6pt + black
    inset: (y: 8pt, x: 6pt),
    align(left, code),
  )

  // 式番号
  set math.equation(numbering: "(1)")

  doc
}

// 本文用表紙
#let cover(
  thesis_title: [],
  teacher_name: [],
  student_num: [],
  student_name: [],
  extra: [],
  doc
) = {
  // フッターを無効化（ページ番号を非表示）
  set page(footer: none)
  // タイトル設定
  show title: set text(size: 20pt, weight: "regular")
  show title: set align(center)

  extra
  v(10em)
  title[
    #thesis_title
  ]

  let kinto(width, body) = {
    // 文字列を1文字ずつの配列にして 1fr で結合する
    let chars = body.clusters()
    box(width: width, chars.join(h(1fr)))
  }

  align(
    bottom + right,
    grid(
      columns: (auto, auto, auto),
      column-gutter: 0.8em, // 「：」の前後の余白
      row-gutter: 0.8em,    // 行間

      kinto(5em, "指導教員名"), [：], kinto(6em, teacher_name),
      kinto(5em, "学籍番号"), [：], kinto(6em, student_num),
      kinto(5em, "氏名"),     [：], kinto(6em, student_name),
    )
  )

  set page(footer: auto) // 以降フッター（ページ番号）を表示
  pagebreak()

  // 目次
  show outline.entry.where(
    level: 1
  ): set block(above: 1.2em)
  outline()
  pagebreak()

  doc
}
