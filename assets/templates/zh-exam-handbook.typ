// ============================================================
// 思源版（默认/商用）：本目录为顶层思源字族模板，与 classic/ 方正版自用并存，勿互相覆盖；选版按 SKILL.md 工作流第 0 步。
// 字体策略：正文/标题/导语用 Source Han Serif SC（宋体），标签/表头/强调用 Source Han Sans（黑体）；
//   思源无楷体字族，楷体位（导语、口诀、提示）用宋体 Regular + 墨色替代，不混 KaiTi 等系统字体。
// assets/templates/classic/ 是个人自用版（方正字族）；本目录为可商用版（SIL OFL 1.1）。
// ============================================================
// 备考冲刺讲义模板（思源字族版）· Typst 0.15
// 体裁：期末/考研/证书考试的「2 小时冲刺」纸质讲义（读、背、划、自测、模拟）
// 结构：封面 → 自动目录（图例）→ 分部分（总览 / 章节速记与自测 / 主观题 /
//   速记总表 / 全真模拟卷 / 参考答案与解析）→ 页脚与 PDF 书签
// 视觉：暖纸底、朱红强调、金褐辅助；薄框卡、左色条口诀/陷阱框、虚线自测框、
//   深色表头速记总表、10 列答案速查表、两栏逐题解析
// 内化说明：版式自既有 HTML/CSS 打印讲义迁移而来；按 12-版式设计反模式，
//   圆角、投影、渐变一律改为直角纯色，装饰只保留水印、印章与细线。
// 思源版：字体用思源宋体/思源黑体真实字重（宋体 Regular/Bold，黑体 Medium/Bold）。
//   注意：部分机器本机 Source Han Serif SC 仅装 900（Heavy），请求 Regular/Bold 会回退到 900，
//   预览偏粗属环境已知；正式印刷前请安装完整字重或在另一台机器编译。
//   数字/题号用 Georgia，时间列用 Consolas。
// 用法：复制本文件，改「文档信息」与「主题色板」，再改示例内容；正文流式，
//   增删题目、调换板块不用手工调坐标（绝对定位只用于封面水印与印章）。
// 目录自动生成：part-page / toc-group / chapter-head / subhead(toc: true) /
//   table-block / ans-head(toc: true) 会自动登记目录条目与 PDF 书签。
// 编译：typst compile zh-exam-handbook.typ
// 依赖：无第三方包
// ============================================================

#let FONTSET = "source" // 思源版标记：供 typst_lint.py 按 source 分支校验

// ============================================================
// 一、文档信息（复制后先改这里）
// ============================================================
#let DOC-TITLE = "管理学原理 · 期末冲刺讲义"
#let DOC-AUTHOR = "明远学堂教研组"
#let DOC-DESC = "管理学原理期末冲刺复习讲义：速记卡、口诀、易错陷阱、章节自测、主观题、速记总表与全真模拟卷"
#let DOC-KEYWORDS = ("管理学原理", "期末冲刺", "复习讲义", "备考", "自测")
#let DOC-SHORT = "管理学原理 · 2 小时冲刺讲义"
#let DOC-DATE = "2026 年 12 月"

#set document(title: DOC-TITLE, author: DOC-AUTHOR, description: DOC-DESC, keywords: DOC-KEYWORDS)

// ============================================================
// 二、主题色板（一份文档只选一套；改这里一处换肤）
// ============================================================
#let T = (
  // 纸面与墨色
  paper: rgb("#fbf7ee"),        // 封面暖纸底
  card: rgb("#fffdf8"),         // 卡片底
  panel: rgb("#faf6ec"),        // 隔行浅米
  ink: rgb("#221d17"),          // 正文墨色
  ink-strong: rgb("#211d18"),   // 标题深墨
  ink-soft: rgb("#3b342b"),     // 导语/次强文字
  // 强调：朱红为主、金褐为辅（一稿不换主强调色）
  accent: rgb("#b23a2b"),       // 朱红：色块/细线/标记
  accent-strong: rgb("#9c2c1c"), // 深朱红：关键词/答案
  accent-deep: rgb("#a03123"),  // 陷阱框标题
  gold: rgb("#a67c1a"),         // 金褐：kicker / 标签 / 题号
  gold-deep: rgb("#8a6412"),    // 深金：小字标签
  gold-dark: rgb("#7a5a0c"),    // 口诀标题
  muted: rgb("#6b6252"),        // 辅助正文
  muted-2: rgb("#8a7f6c"),      // 页码/页脚/弱辅助
  // 线条
  line: rgb("#cdbfa3"),         // 卡片细框
  border: rgb("#b9a77f"),       // 目录点线/封面外框
  hairline: rgb("#d9cdb4"),     // 分隔/虚线框基准
  table-line: rgb("#d6cab2"),   // 表格底线
  keyborder: rgb("#d3c6aa"),    // 速查表边框
  // 组件底色
  mnemonic-bg: rgb("#fbf4dc"),
  mnemonic-border: rgb("#e0cc8e"),
  mnemonic-bar: rgb("#c79a2a"),
  trap-bg: rgb("#fbefea"),
  trap-border: rgb("#ebc5ba"),
  points-bg: rgb("#faf5e8"),
  points-border: rgb("#c9b793"),
  quiz-bg: rgb("#fcf9f0"),
  write-line: rgb("#c9b793"),
  table-head: rgb("#2c261f"),
  table-head-text: rgb("#f7f2e6"),
  mini-head: rgb("#f1e8d3"),
  chip-bg: rgb("#efe6d2"),
  chip-text: rgb("#4a4135"),
  note-bg: rgb("#f8f3e6"),
  // 类型色
  blue: rgb("#3d6a8a"),
  blue-deep: rgb("#2f5a78"),
  under-bg: rgb("#f3e8c8"),
  under-border: rgb("#d2bc7c"),
  under-text: rgb("#6b5510"),
  stamp-text: rgb("#fff8ec"),
)

// ============================================================
// 三、字族与字位（思源版：真实字重；宋体与黑体分工）
// ============================================================
#let S-SERIF = ("Source Han Serif SC",)
#let S-SANS = ("Source Han Sans",)
#let F-BODY = S-SERIF               // 正文：思源宋体
#let F-HEI = S-SANS                 // 标签/强调/表头：思源黑体
#let F-KAI = S-SERIF                // 导语/口诀/提示：思源无楷体，用宋体 Regular 替代
#let F-XBS = S-SERIF                // 章题/小节题/卡片题：思源宋体 Bold
#let F-DBS = S-SERIF                // 封面主标题/章号/部分标题：思源宋体 Bold
#let F-NUM = "Georgia"              // 题号/页码/答案：Georgia
#let F-MONO = "Consolas"            // 计划表时间列：Consolas
#let W-NORMAL = "regular"
#let W-HEI = "bold"                 // 黑体位用 Bold（Medium 也可，改这里一处切换）
#let W-KAI = "regular"
#let W-XBS = "bold"
#let W-DBS = "bold"
#let W-STRONG = "bold"

// 字位函数：组件内强调走字位（见 03-中文排版 §2.5）
#let hei(body) = text(font: F-HEI, weight: W-HEI, body)
#let kai(body) = text(font: F-KAI, weight: W-KAI, body)
#let xbs(body) = text(font: F-XBS, weight: W-XBS, body)
#let dbs(body) = text(font: F-DBS, weight: W-DBS, body)

// ============================================================
// 四、全局样式
// ============================================================
#set page(
  paper: "a4",
  margin: (top: 14mm, bottom: 19mm, left: 15mm, right: 15mm),
  footer: context {
    set text(font: F-HEI, size: 7.4pt, fill: T.muted-2, cjk-latin-spacing: none)
    line(length: 100%, stroke: 0.45pt + T.line)
    v(0.4em)
    grid(columns: (1fr, auto), align: (left + bottom, right + bottom))[
      #DOC-SHORT
    ][
      第 #counter(page).display() 页 / 共 #counter(page).final().first() 页
    ]
  },
)
#set text(lang: "zh", region: "CN", font: F-BODY, size: 9.6pt, fill: T.ink, weight: W-NORMAL)
#set par(justify: true, leading: 0.74em, spacing: 0.66em, first-line-indent: 0em)
#set list(marker: text(fill: T.accent)[•], indent: 0em, body-indent: 0.78em, spacing: 0.38em, tight: true)
#set enum(numbering: n => text(fill: T.accent)[#n.], indent: 0em, body-indent: 1.18em, spacing: 0.34em, tight: true)
#show strong: it => text(font: F-HEI, weight: W-STRONG, fill: T.accent-strong, it.body)
#show emph: it => text(font: F-KAI, weight: W-KAI, it.body)
#show link: set text(fill: T.accent)

// 书签锚点：只登记 PDF 书签，不参与正文排版（目录由 metadata 自动汇总）
#let _bm(level, title) = heading(level: level, outlined: false, bookmarked: true, title)
#show heading: it => none

// 目录登记：组件调用时写入 metadata，toc-page() 查询后自动渲染
#let _toc-mark(kind, title, desc: "", level: 1, no: "") = metadata((
  toc-kind: kind, toc-title: title, toc-desc: desc, toc-level: level, toc-no: no,
))

// ============================================================
// 五、基础零件
// ============================================================
// 小标签（直角）：红底白字 / 浅金底描边
#let _small-badge(label, kind: "auto") = {
  let must = if kind == "auto" { label in ("必背", "必考", "核心", "口诀速记", "易错陷阱") } else { kind == "must" }
  if must {
    box(fill: T.accent, inset: (x: 1.4mm, y: 0.25mm))[#text(font: F-HEI, size: 7.2pt, fill: white, tracking: 0.08em)[#label]]
  } else {
    box(fill: T.under-bg, stroke: 0.5pt + T.under-border, inset: (x: 1.35mm, y: 0.22mm))[#text(font: F-HEI, size: 7.2pt, fill: T.under-text, tracking: 0.06em)[#label]]
  }
}

// 元信息胶囊（直角小条）
#let chip(body) = box(fill: T.chip-bg, inset: (x: 0.75em, y: 0.18em))[
  #set text(font: F-HEI, size: 7.5pt, fill: T.chip-text)
  #body
]
#let chips-row(items) = block(width: 100%, above: 0pt, below: 0pt)[
  #set par(leading: 0.6em, spacing: 0.4em, justify: false)
  #for it in items [#chip(it)#h(0.5em)]
]

// 虚线/实线填空横线（图形画线，不用下划线字符；见 13-测验与练习 §1）
#let fill-line(width: 4em) = box(width: width, baseline: 28%)[
  #box(width: 100%, stroke: (bottom: 0.5pt + T.muted-2))
]

// 小注
#let note-line(body, above: 0.55em) = block(width: 100%, above: above, below: 0pt)[
  #set par(leading: 0.6em, spacing: 0.4em, justify: false)
  #text(size: 8.5pt, fill: T.muted)[#body]
]

// 红色竖条小标题（subhead 与 table-block / ans-head 共用骨架）
#let _bar-title(body, size: 13pt, bar: 1.3mm, fill: T.ink-strong) = block(
  width: 100%, sticky: true, above: 1.1em, below: 0.55em,
  stroke: (left: bar + T.accent, rest: none),
  inset: (left: 2.5mm, top: 0pt, bottom: 0pt),
)[
  #set par(leading: 0.45em, justify: false)
  #text(font: F-XBS, weight: W-XBS, size: size, fill: fill)[#body]
]

// 分部分页眉（part-page / toc-page 共用）
#let _kicker-bar(tag, en) = grid(
  columns: (auto, auto), column-gutter: 3.2mm, align: horizon,
  [#box(fill: T.accent, inset: (x: 2.4mm, y: 0.5mm))[#text(font: F-HEI, size: 7.4pt, fill: white, tracking: 0.12em)[#tag]]],
  [#text(font: F-HEI, size: 7.2pt, fill: T.gold, tracking: 0.17em)[#en]],
)

// 分部分标题区：kicker + 大标宋标题 + 楷体导语 + 可选胶囊 + 深墨横线
#let _opener(tag, en, title, sub: none, chips: ()) = block(width: 100%, above: 0pt, below: 1.1em)[
  #_kicker-bar(tag, en)
  #v(0.42em)
  #text(font: F-DBS, weight: W-DBS, size: 22pt, fill: T.ink-strong, tracking: 0.01em)[#title]
  #if sub != none [
    #v(0.42em)
    #block(width: 100%)[
      #set par(leading: 0.68em, spacing: 0.45em, justify: true)
      #text(font: F-KAI, weight: W-KAI, size: 10pt, fill: T.ink-soft)[#sub]
    ]
  ]
  #if chips.len() > 0 [
    #v(0.55em)
    #chips-row(chips)
  ]
  #v(0.7em)
  #line(length: 100%, stroke: 1.5pt + T.ink-strong)
]

// 编号列表（数组渲染，避免手打序号；用于采分点）
#let numbered-list(items, marker-fill: T.gold, size: 9.2pt) = block(width: 100%)[
  #set par(leading: 0.6em, spacing: 0.35em, justify: true)
  #set text(size: size)
  #for (i, it) in items.enumerate() {
    grid(columns: (1.45em, 1fr), column-gutter: 0.1em, align: (left + top, left + top))[
      #text(fill: marker-fill)[#(i + 1).]
    ][#it]
    v(0.16em)
  }
]

// ============================================================
// 六、封面
// ============================================================
#let _seal(body) = rotate(-4deg, block(width: 23mm, height: 23mm, fill: T.accent, inset: 1.4mm)[
  #block(width: 100%, height: 100%, stroke: 0.7pt + T.stamp-text, inset: 0pt)[
    #align(center + horizon)[
      #set par(leading: 0.28em, justify: false)
      #text(font: F-DBS, weight: W-DBS, size: 16pt, fill: T.stamp-text)[#body]
    ]
  ]
])

#let cover(
  course: "课程名称",
  course-full: "课程全称",
  kicker: "2026 · 期末冲刺讲义",
  title: "课程名称",
  title-pre: "2 小时冲刺",
  title-accent: "纸质讲义",
  subtitle: none,
  extras: none,
  seal: [冲刺#linebreak()必过],
  watermark: "冲刺",
  info: (),
  foot-left: "纸质版 · 建议 A4 双面打印",
  foot-right: DOC-DATE,
) = {
  _bm(1, "封面")
  page(
    margin: (top: 14mm, bottom: 19mm, left: 15mm, right: 15mm),
    footer: none, numbering: none, fill: white,
  )[
    #block(width: 100%, height: 259mm, fill: T.paper, stroke: 0.7pt + T.border, inset: 5mm, breakable: false)[
      #block(width: 100%, height: 100%, stroke: 0.5pt + T.accent, inset: (left: 11mm, right: 11mm, top: 10mm, bottom: 6.5mm), breakable: false)[
        // 装饰锚点：水印与印章（与正文流无关）
        #place(bottom + right, dx: -1mm, dy: -34mm)[
          #text(font: F-DBS, weight: W-DBS, size: 84pt, fill: T.accent.transparentize(94%), tracking: 0.1em)[#watermark]
        ]
        #place(top + right, dx: 1mm, dy: 27mm)[#_seal(seal)]
        // 流式排版
        #block(width: 100%, height: 100%)[
          #grid(columns: (1fr, auto), align: (left + bottom, right + bottom))[
            #text(font: F-HEI, size: 7.8pt, fill: T.accent, tracking: 0.16em)[#kicker]
          ][
            #text(font: F-HEI, size: 7.2pt, fill: T.muted-2, tracking: 0.04em)[#course-full]
          ]
          #v(25mm)
          #block(width: 22mm, height: 1.8mm, fill: T.accent, above: 0pt, below: 5mm)
          #text(font: F-DBS, weight: W-DBS, size: 52pt, fill: rgb("#1f1a14"), tracking: 0.03em)[#title]
          #v(1.4mm)
          #text(font: F-XBS, weight: W-XBS, size: 23pt, fill: rgb("#1f1a14"), tracking: 0.04em)[
            #title-pre#h(0.25em)#text(fill: T.accent)[#title-accent]
          ]
          #if subtitle != none [
            #v(5mm)
            #block(width: 100%)[
              #set par(leading: 0.72em, spacing: 0.45em, justify: false)
              #text(font: F-KAI, weight: W-KAI, size: 10.6pt, fill: T.ink-soft)[#subtitle]
            ]
          ]
          #if extras != none [
            #v(0.8em)
            #block(width: 100%)[
              #set par(leading: 0.65em, spacing: 0.4em, justify: false)
              #text(font: F-KAI, weight: W-KAI, size: 8.8pt, fill: T.muted)[#extras]
            ]
          ]
          #v(1fr)
          #if info.len() > 0 [
            #line(length: 100%, stroke: 0.8pt + T.ink-strong)
            #v(0.65em)
            #grid(
              columns: (19mm, 1fr), column-gutter: 2mm, row-gutter: 0.55em, align: left + top,
              ..info.map(pair => (
                text(font: F-HEI, size: 7.4pt, fill: T.accent, tracking: 0.08em)[#pair.at(0)],
                text(size: 9.1pt)[#pair.at(1)],
              )).flatten()
            )
          ]
          #v(0.8em)
          #grid(columns: (1fr, auto), align: (left + bottom, right + bottom))[
            #text(font: F-HEI, size: 7.2pt, fill: T.muted-2, tracking: 0.04em)[#foot-left]
          ][
            #text(font: F-HEI, size: 7.2pt, fill: T.muted-2, tracking: 0.04em)[#foot-right]
          ]
        ]
      ]
    ]
  ]
}

// ============================================================
// 七、目录（自动页码 + 图例）
// ============================================================
#let legend-box(title: [图例与体例], body) = block(
  width: 100%, fill: T.panel, stroke: 0.5pt + T.hairline,
  inset: (left: 3.4mm, right: 3.4mm, top: 2.4mm, bottom: 2.6mm),
  above: 1.1em, below: 0pt, breakable: false,
)[
  #text(font: F-HEI, size: 7.6pt, fill: T.gold-deep, tracking: 0.14em)[#title]
  #v(0.5em)
  #set par(leading: 0.62em, spacing: 0.3em, justify: false)
  #set text(size: 8.6pt, fill: T.ink-soft)
  #body
]

#let toc-page(
  title: "目录",
  kicker-tag: "CONTENTS",
  kicker-en: "目 录",
  hint: none,
  legend: none,
) = {
  pagebreak(weak: true)
  _bm(1, title)
  _opener(kicker-tag, kicker-en, title, sub: hint)
  // 目录条目：由 metadata 登记自动汇总，页码取条目所在页
  context {
    let ms = query(metadata).filter(m => type(m.value) == dictionary and m.value.at("toc-kind", default: none) != none)
    let part-seen = 0
    for m in ms {
      let rec = m.value
      if rec.toc-kind == "part" {
        part-seen += 1
        if part-seen > 1 { v(0.55em) }
        block(width: 100%, above: 0.5em, below: 0.72em, breakable: false)[
          #grid(columns: (auto, 1fr), column-gutter: 2.7mm, align: bottom)[
            #text(font: F-HEI, size: 7.2pt, fill: T.accent, tracking: 0.12em)[#rec.toc-no]
            #text(font: F-XBS, weight: W-XBS, size: 12.2pt, fill: T.ink-strong)[#rec.toc-title]
          ]
          #v(0.32em)
          #line(length: 100%, stroke: 0.8pt + T.ink-strong)
        ]
      } else {
        let pg = counter(page).at(m.location()).first()
        let lv = rec.toc-level
        let has-desc = rec.toc-desc != ""
        let cells = (text(size: if lv == 1 { 9.9pt } else { 9.1pt }, fill: if lv == 1 { T.ink } else { T.ink-soft })[#rec.toc-title],)
        if has-desc {
          cells.push(text(font: F-HEI, size: if lv == 1 { 7.4pt } else { 7.1pt }, fill: T.muted-2)[#rec.toc-desc])
        }
        cells.push(box(width: 100%, repeat(gap: 0.38em, text(fill: T.border)[.])))
        cells.push(text(font: F-NUM, weight: "bold", size: if lv == 1 { 9pt } else { 8.4pt }, fill: T.ink-strong)[#pg])
        let row = block(width: 100%, above: 0.16em, below: 0.16em, breakable: false)[
          #grid(
            columns: if has-desc { (auto, auto, 1fr, auto) } else { (auto, 1fr, auto) },
            column-gutter: 0.55em, align: bottom, ..cells,
          )
        ]
        if lv == 2 { pad(left: 9mm, row) } else { row }
      }
    }
  }
  if legend != none [ #v(0.5em); #legend ]
}

// ============================================================
// 八、分部分 / 章节 / 小标题
// ============================================================
// 只在目录登记一个分组，不占视觉版面（如 PART 02 章节组）
#let toc-group(no, title) = _toc-mark("part", title, no: no)

// 分部分首页：红色小标签 + 金色英文 kicker + 大标宋标题 + 楷体导语；
// group 为目录里的分组标题，title 为本页标题（同时登记为目录条目）
#let part-page(
  tag: "第一部分",
  no: "PART 01",
  en: "PART 01 · OVERVIEW",
  group: "总览与计划",
  title: "写在前面",
  sub: none,
  chips: (),
  toc-desc: "",
) = {
  pagebreak(weak: true)
  _toc-mark("part", group, no: no)
  _bm(1, title)
  _toc-mark("entry", title, desc: toc-desc)
  _opener(tag, en, title, sub: sub, chips: chips)
}

// 章节头：超大朱红章号 + 金色 CHAPTER kicker + 小标宋章题 + 楷体导语 + 元信息胶囊
#let chapter-head(
  no: "01",
  kicker: "CHAPTER 01 · 速记 + 自测",
  title: "",
  lead: none,
  meta: (),
  toc-desc: "",
) = {
  pagebreak(weak: true)
  _bm(1, title)
  _toc-mark("entry", title, desc: toc-desc)
  block(width: 100%, above: 0pt, below: 0.95em)[
    #grid(
      columns: (auto, 1fr), column-gutter: 3.4mm, align: bottom,
      [#text(font: F-DBS, weight: W-DBS, size: 37pt, fill: T.accent, tracking: -0.01em)[#no]],
      [#block(width: 100%)[
        #text(font: F-HEI, size: 7.2pt, fill: T.gold, tracking: 0.17em)[#kicker]
        #v(0.35em)
        #set par(leading: 0.45em, justify: false)
        #text(font: F-XBS, weight: W-XBS, size: 18pt, fill: T.ink-strong, tracking: 0.01em)[#title]
      ]],
    )
    #v(0.55em)
    #line(length: 100%, stroke: 1.5pt + T.ink-strong)
    #if lead != none [
      #v(0.6em)
      #block(width: 100%)[
        #set par(leading: 0.68em, spacing: 0.4em, justify: true)
        #text(font: F-KAI, weight: W-KAI, size: 10pt, fill: T.ink-soft)[#lead]
      ]
    ]
    #if meta.len() > 0 [
      #v(0.55em)
      #chips-row(meta)
    ]
  ]
}

// 红色竖条小标题；toc: true 时登记目录（2 级）并写 PDF 书签
#let subhead(title, note: none, toc: false, toc-desc: "", size: 13pt) = {
  if toc {
    _bm(2, title)
    _toc-mark("entry", title, desc: toc-desc, level: 2)
  }
  block(width: 100%, sticky: true, above: 1.15em, below: 0.55em, stroke: (left: 1.3mm + T.accent, rest: none), inset: (left: 2.5mm, top: 0pt, bottom: 0pt))[
    #set par(leading: 0.45em, justify: false)
    #text(font: F-XBS, weight: W-XBS, size: size, fill: T.ink-strong)[#title]
    #if note != none [
      #h(0.65em)#text(font: F-HEI, size: 7.7pt, fill: T.muted-2)[#note]
    ]
  ]
}

// ============================================================
// 九、速记卡 / 口诀框 / 易错陷阱框
// ============================================================
#let card(title, body, tag: none, above: 0.8em, below: 0.8em, breakable: true) = block(
  width: 100%, breakable: breakable,
  fill: T.card, stroke: 0.5pt + T.line,
  inset: (left: 3.4mm, right: 3.4mm, top: 2.5mm, bottom: 2.7mm),
  above: above, below: below,
)[
  #block(width: 100%, sticky: true, above: 0pt, below: 0.45em)[
    #set par(leading: 0.45em, justify: false)
    #if tag != none [#_small-badge(tag)#h(0.5em)]
    #text(font: F-XBS, weight: W-XBS, size: 11pt, fill: T.ink-strong)[#title]
  ]
  #body
]

// 两栏卡片行：左卡 + 右卡；内容随行高自动拉伸对齐
#let card-pair(left, right, gutter: 3.2mm) = grid(
  columns: (1fr, 1fr), column-gutter: gutter, align: top,
  block(width: 100%, breakable: false)[#left],
  block(width: 100%, breakable: false)[#right],
)

// 口诀框：浅金底 + 左金条 + 楷体编号
#let mnemonic-box(body, title: "口诀速记", note: "出声读两遍，多选清单就靠它") = block(
  width: 100%, breakable: true,
  fill: T.mnemonic-bg,
  stroke: (left: 1.5mm + T.mnemonic-bar, rest: 0.5pt + T.mnemonic-border),
  inset: (left: 3.4mm, right: 3.4mm, top: 2.1mm, bottom: 2.3mm),
  above: 0.85em, below: 0.85em,
)[
  #block(width: 100%, sticky: true, above: 0pt, below: 0.45em)[
    #set par(leading: 0.45em, justify: false)
    #_small-badge(title, kind: "under")#h(0.55em)
    #text(font: F-KAI, weight: W-KAI, size: 10.3pt, fill: T.gold-dark)[#note]
  ]
  #[
    #set text(font: F-KAI, weight: W-KAI, size: 10pt, fill: T.ink)
    #set enum(numbering: n => text(font: F-BODY, fill: T.mnemonic-bar)[#n.], indent: 0em, body-indent: 1.2em, spacing: 0.32em, tight: true)
    #show strong: it => text(font: F-HEI, weight: W-STRONG, fill: T.gold-dark, it.body)
    #body
  ]
]

// 易错陷阱框：浅红底 + 左红条 + ※ 列表
#let trap-box(body, title: "易错陷阱", note: "判断题最爱考的对调") = block(
  width: 100%, breakable: true,
  fill: T.trap-bg,
  stroke: (left: 1.5mm + T.accent, rest: 0.5pt + T.trap-border),
  inset: (left: 3.4mm, right: 3.4mm, top: 2.1mm, bottom: 2.3mm),
  above: 0.85em, below: 0.85em,
)[
  #block(width: 100%, sticky: true, above: 0pt, below: 0.4em)[
    #set par(leading: 0.45em, justify: false)
    #_small-badge(title, kind: "must")#h(0.55em)
    #text(font: F-XBS, weight: W-XBS, size: 10.8pt, fill: T.accent-deep)[#note]
  ]
  #[
    #set list(marker: text(fill: T.accent)[※], indent: 0em, body-indent: 1.25em, spacing: 0.34em, tight: true)
    #set par(leading: 0.68em)
    #body
  ]
]

// ============================================================
// 十、表格（全文档表格统一 9pt，比正文 9.6pt 低一档）
// ============================================================
// 卡片内小表：浅金表头 + 细网格
#let mini-table(columns: auto, header: (), rows: ()) = {
  let ncols = header.len()
  let colspec = if type(columns) == array { columns } else { (1fr,) * ncols }
  let cells = ()
  for h in header {
    cells.push(table.cell(fill: T.mini-head)[#text(font: F-HEI, size: 8.2pt, fill: T.ink)[#h]])
  }
  for row in rows {
    for c in row { cells.push(table.cell[#c]) }
  }
  block(width: 100%, above: 0.55em, below: 0pt)[
    #set text(size: 9pt)
    #set par(leading: 0.52em, spacing: 0.35em, justify: false)
    #table(
      columns: colspec, stroke: 0.5pt + T.table-line,
      inset: (x: 1.5mm, y: 0.8mm), align: left + top,
      table.header(..cells.slice(0, ncols)),
      ..cells.slice(ncols),
    )
  ]
}

// 深色表头大表：斑马纹 + 底部细线，可跨页重复表头
#let data-table(columns: auto, header: (), rows: ()) = {
  let ncols = header.len()
  let colspec = if type(columns) == array { columns } else { (1fr,) * ncols }
  let cells = ()
  for h in header {
    cells.push(table.cell(fill: T.table-head, inset: (x: 1.5mm, y: 1.15mm))[
      #text(font: F-HEI, size: 8.2pt, fill: T.table-head-text, tracking: 0.03em)[#h]
    ])
  }
  for (r, row) in rows.enumerate() {
    let bg = if calc.odd(r) { T.panel } else { white }
    for c in row {
      cells.push(table.cell(fill: bg, inset: (x: 1.5mm, y: 1mm))[#c])
    }
  }
  block(width: 100%, above: 0.45em, below: 0.2em)[
    #set text(size: 9pt)
    #set par(leading: 0.55em, spacing: 0.35em, justify: false)
    #table(
      columns: colspec,
      stroke: (x, y) => (bottom: 0.5pt + T.table-line, rest: none),
      inset: (x: 1.5mm, y: 1mm), align: left + top,
      table.header(..cells.slice(0, ncols)),
      ..cells.slice(ncols),
    )
  ]
}

// 2 小时计划表：时间（等宽）+ 板块（黑体，可带 hot 标签）+ 做什么 + 分钟数
#let plan-table(rows) = {
  let header = ([时间], [板块], [做什么], [分钟])
  let body = ()
  for r in rows {
    let (tm, title, hot, desc, mins) = r
    let tcell = [#text(font: F-MONO, weight: "bold", size: 8.4pt, fill: T.ink-soft)[#tm]]
    let bcell = [#set par(leading: 0.55em); #text(font: F-HEI, size: 8.9pt, fill: T.ink-strong)[#title]#if hot != none [#h(0.4em)#_small-badge(hot, kind: "must")]]
    let mcell = [#align(center)[#text(font: F-HEI, size: 9pt, fill: T.accent-strong)[#mins]]]
    body.push((tcell, bcell, desc, mcell))
  }
  data-table(columns: (19mm, 45mm, 1fr, 11mm), header: header, rows: body)
}

// 主观题速查清单：类型 / 题号 / 题目 / 掌握度（□ 打 √）
#let check-table(rows) = {
  let header = ([类型], [题号], [题目], [掌握度])
  let body = ()
  for r in rows {
    let (typ, no, prompt, mark) = r
    body.push((
      [#text(font: F-HEI, size: 8.8pt, fill: T.ink-strong)[#typ]],
      [#align(center)[#text(font: F-NUM, weight: "bold", size: 9pt, fill: T.accent)[#no]]],
      [#prompt],
      [#align(center)[#text(font: F-BODY, size: 10pt)[#mark]]],
    ))
  }
  data-table(columns: (14mm, 12mm, 1fr, 23mm), header: header, rows: body)
}

// 速记总表块：TABLE 01 kicker + 左红条标题 + 说明 + 表体（自动登记目录）
#let table-block(no: "TABLE 01", title: "", note: none, body, toc-desc: "") = {
  _bm(1, title)
  _toc-mark("entry", title, desc: toc-desc)
  block(width: 100%, above: 1.05em, below: 1.2em)[
    #text(font: F-HEI, size: 7.2pt, fill: T.gold, tracking: 0.16em)[#no]
    #v(0.35em)
    #_bar-title(title, size: 14pt, bar: 1.3mm)
    #if note != none [ #set align(left); #note-line(note, above: 0pt) ]
    #body
  ]
}

// ============================================================
// 十一、章节自测（题目 + 答案与解析印在每题下面）
// ============================================================
#let _opt-box(letter, body) = box[
  #text(font: F-NUM, weight: "bold", size: 9pt, fill: T.gold-dark)[#letter．]#h(0.22em)#body
]
#let _opts-row(opts) = block(width: 100%, above: 0.22em, below: 0pt)[
  #set par(leading: 0.6em, spacing: 0.2em, justify: false)
  #let letters = ("A", "B", "C", "D", "E", "F")
  #for (j, o) in opts.enumerate() {
    _opt-box(letters.at(j), o)
    h(1.15em)
  }
]
#let _q-badge(typ) = {
  let c = if typ == "判断" { T.accent } else if typ == "单选" { T.blue } else { T.gold-deep }
  box(stroke: 0.55pt + c, inset: (x: 1.05mm, y: 0.12mm))[#text(font: F-HEI, size: 7.1pt, fill: c, tracking: 0.05em)[#typ]]
}
#let q-item(no, q) = {
  let typ = q.at("type", default: "判断")
  let stem = q.at("stem")
  let opts = if typ == "判断" { ([正确], [错误]) } else { q.at("options", default: ()) }
  let ans = q.at("answer", default: [])
  let exp = q.at("analysis", default: [])
  block(width: 100%, breakable: false, above: 0.7em, below: 0.1em)[
    #set par(leading: 0.66em, spacing: 0.3em, justify: true)
    #grid(columns: (1.5em, auto, 1fr), column-gutter: 0.25em, align: (left + top, left + top, left + top))[
      #text(font: F-NUM, weight: "bold", size: 9.8pt, fill: T.accent)[#no.]
    ][
      #h(0.15em)#_q-badge(typ)
    ][
      #stem
      #if opts.len() > 0 [ #_opts-row(opts) ]
      #block(width: 100%, above: 0.42em, below: 0pt)[
        #set par(leading: 0.58em, spacing: 0.2em, justify: false)
        #text(font: F-HEI, size: 7.3pt, fill: T.gold-deep, tracking: 0.06em)[答案]
        #h(0.35em)
        #text(font: F-HEI, weight: W-STRONG, size: 8.2pt, fill: T.accent-strong)[#ans]
        #h(0.45em)#text(fill: T.border)[｜]#h(0.45em)
        #text(font: F-HEI, size: 7.3pt, fill: T.gold-deep, tracking: 0.06em)[解析]
        #h(0.3em)
        #text(size: 8.3pt, fill: T.muted)[#exp]
      ]
    ]
  ]
}

#let quiz-section(title: "本节自测", note: none, questions: ()) = {
  let n = questions.len()
  let note = if note == none { [判断 / 单选 / 多选] } else { note }
  block(
    width: 100%, breakable: true, fill: T.quiz-bg,
    stroke: (paint: T.border, thickness: 0.6pt, dash: "dashed"),
    inset: (left: 3.4mm, right: 3.4mm, top: 2.5mm, bottom: 2.7mm),
    above: 1.1em, below: 0.9em,
  )[
    #block(width: 100%, sticky: true, above: 0pt, below: 0.5em)[
      #grid(columns: (1fr, auto), column-gutter: 2mm, align: (left + bottom, right + bottom))[
        #text(font: F-XBS, weight: W-XBS, size: 12pt, fill: T.ink-strong)[#title]
        #h(0.4em)#text(font: F-HEI, size: 7.5pt, fill: T.muted-2)[#n 题 · #note]
      ][
        #text(font: F-HEI, size: 7.3pt, fill: T.muted)[自测记录　答对 #fill-line(width: 2em)/#n 题　错题题号 #fill-line(width: 5.4em)]
      ]
      #v(0.32em)
      #line(length: 100%, stroke: 0.9pt + T.ink-soft)
    ]
    #for (i, q) in questions.enumerate() { q-item(i + 1, q) }
  ]
}

// ============================================================
// 十二、主观题卡（步骤框架 / 采分点 / 参考答案 / 速查清单）
// ============================================================
// 论述三段式框架行（方形步骤号，直角，不用圆）
#let framework-row(no, body, last: false) = block(
  width: 100%, above: 0.5em, below: if last { 0.2em } else { 0.5em },
  stroke: if last { none } else { (bottom: (paint: T.hairline, thickness: 0.5pt, dash: "dashed"), rest: none) },
  inset: (bottom: if last { 0pt } else { 0.55em }),
)[
  #grid(columns: (1.75em, 1fr), column-gutter: 0.55em, align: (left + top, left + top))[
    #box(fill: T.accent, inset: (x: 0.38em, y: 0.32em))[#text(font: F-NUM, weight: "bold", size: 8.4pt, fill: white)[#no]]
  ][
    #set par(leading: 0.64em, spacing: 0.3em, justify: true)
    #body
  ]
]
#let framework(steps: ()) = block(width: 100%)[
  #for (i, step) in steps.enumerate() {
    framework-row(i + 1, step, last: i == steps.len() - 1)
  }
]

// 主观题卡：type = 简答 / 论述；points 为采分点数组；model 为参考答案内容
#let subj-card(
  type: "简答", no: 1, prompt: [], points: (), model: [],
  breakable: false, above: 0.85em, below: 0.85em,
) = {
  let is-essay = type == "论述"
  block(
    width: 100%, breakable: breakable, fill: T.card, stroke: 0.5pt + T.line,
    inset: (left: 3.4mm, right: 3.4mm, top: 2.6mm, bottom: 2.8mm),
    above: above, below: below,
  )[
    #grid(columns: (auto, auto, 1fr), column-gutter: 0.5em, align: (left + top, left + top, left + top))[
      #text(font: F-NUM, weight: "bold", size: 10.2pt, fill: T.accent)[#no]
    ][
      #box(fill: if is-essay { T.accent } else { T.blue }, inset: (x: 1.25mm, y: 0.2mm))[
        #text(font: F-HEI, size: 7.1pt, fill: white, tracking: 0.05em)[#type]
      ]
    ][
      #set par(leading: 0.55em, justify: false)
      #text(font: F-XBS, weight: W-XBS, size: 11pt, fill: T.ink-strong)[#prompt]
    ]
    #block(
      width: 100%, fill: T.points-bg,
      stroke: (paint: T.points-border, thickness: 0.5pt, dash: "dashed"),
      inset: (left: 2.8mm, right: 2.8mm, top: 1.5mm, bottom: 1.7mm),
      above: 0.75em, below: 0pt,
    )[
      #text(font: F-HEI, size: 7.3pt, fill: T.gold-deep, tracking: 0.12em)[采分点 · 写到这些就有分]
      #v(0.35em)
      #numbered-list(points, marker-fill: T.gold, size: 9.1pt)
    ]
    #block(
      width: 100%, fill: T.card, stroke: 0.5pt + T.hairline,
      inset: (left: 2.8mm, right: 2.8mm, top: 1.6mm, bottom: 1.8mm),
      above: 0.7em, below: 0pt,
    )[
      #text(font: F-HEI, size: 7.3pt, fill: T.accent, tracking: 0.12em)[参考答案]
      #v(0.4em)
      #[
        #set par(leading: 0.7em, spacing: 0.5em, justify: true)
        #set text(size: 9.3pt)
        #model
      ]
    ]
  ]
}

// ============================================================
// 十三、全真模拟卷（试题）
// ============================================================
#let exam-note(body) = block(
  width: 100%, fill: T.note-bg, stroke: 0.5pt + T.hairline,
  inset: (left: 3.2mm, right: 3.2mm, top: 2mm, bottom: 2mm),
  above: 0.8em, below: 0.6em, breakable: false,
)[
  #set par(leading: 0.68em, spacing: 0.35em, justify: true)
  #text(size: 9pt)[#body]
]

#let mock-section(title, note: none) = block(
  width: 100%, sticky: true, above: 1.15em, below: 0.4em,
  stroke: (left: 1.3mm + T.accent, rest: none),
  inset: (left: 2.5mm, top: 0pt, bottom: 0pt),
)[
  #set par(leading: 0.45em, justify: false)
  #text(font: F-XBS, weight: W-XBS, size: 12.6pt, fill: T.ink-strong)[#title]
  #if note != none [ #h(0.65em)#text(font: F-HEI, size: 7.5pt, fill: T.muted)[#note] ]
]

#let mock-q(no, stem, tf: false, options: ()) = block(
  width: 100%, breakable: false, above: 0.55em, below: 0.15em,
)[
  #set par(leading: 0.66em, spacing: 0.25em, justify: true)
  #grid(columns: (1.55em, 1fr), column-gutter: 0.15em, align: (left + top, left + top))[
    #text(font: F-NUM, weight: "bold", size: 9.8pt, fill: T.accent)[#no.]
  ][
    #stem#if tf [#h(0.4em)#text(fill: T.muted-2)[（　　）]]
    #if options.len() > 0 [ #_opts-row(options) ]
  ]
]

// 二选一主观题：左右两卡 + 6 条虚线提纲横线
#let choose-cards(cards) = grid(
  columns: (1fr, 1fr), column-gutter: 3.2mm, align: top,
  ..cards.enumerate().map(((i, prompt)) => block(
    width: 100%, breakable: false, fill: T.card, stroke: 0.5pt + T.line,
    inset: (left: 3.2mm, right: 3.2mm, top: 2.4mm, bottom: 2.6mm),
  )[
    #text(font: F-HEI, size: 7.2pt, fill: T.accent, tracking: 0.1em)[第 #(i + 1) 题]
    #v(0.35em)
    #set par(leading: 0.55em, justify: false)
    #text(font: F-XBS, weight: W-XBS, size: 10.4pt, fill: T.ink-strong)[#prompt]
    #v(0.9em)
    #for _ in range(6) {
      line(length: 100%, stroke: (paint: T.write-line, thickness: 0.5pt, dash: "dashed"))
      v(1.25em)
    }
  ]).flatten()
)

// ============================================================
// 十四、参考答案与解析
// ============================================================
// 答案速查网格：10 列，题号灰小字 + 答案红 Georgia
#let key-grid(keys) = {
  let ncols = 10
  let rows = int(calc.ceil(keys.len() / ncols))
  let cells = ()
  for i in range(rows * ncols) {
    if i < keys.len() {
      cells.push(table.cell[
        #text(font: F-NUM, size: 7.4pt, fill: T.muted-2)[#(i + 1)]#h(0.28em)#text(font: F-NUM, weight: "bold", size: 9pt, fill: T.accent-strong)[#keys.at(i)]
      ])
    } else {
      cells.push(table.cell[])
    }
  }
  block(width: 100%, above: 0.2em, below: 0.55em, breakable: false)[
    #table(
      columns: (1fr,) * ncols,
      stroke: 0.5pt + T.keyborder,
      inset: (x: 1.4pt, y: 3.8pt),
      align: center + horizon,
      ..cells,
    )
  ]
}

#let keygrid-label(label, note: none) = block(
  width: 100%, sticky: true, above: 0.55em, below: 0.3em,
)[
  #set par(leading: 0.4em, justify: false)
  #text(font: F-HEI, size: 7.4pt, fill: T.ink-soft, tracking: 0.1em)[#label]
  #if note != none [ #h(0.5em)#text(font: F-HEI, size: 7.2pt, fill: T.muted-2)[#note] ]
]

// 答案区小节标题：左红条 + 可选目录登记（2 级）
#let ans-head(title, note: none, toc: false, toc-title: none, toc-desc: "") = {
  if toc {
    let tt = if toc-title == none { title } else { toc-title }
    _bm(2, tt)
    _toc-mark("entry", tt, desc: toc-desc, level: 2)
  }
  block(width: 100%, sticky: true, above: 1.05em, below: 0.5em, stroke: (left: 1.3mm + T.accent, rest: none), inset: (left: 2.5mm, top: 0pt, bottom: 0pt))[
    #set par(leading: 0.45em, justify: false)
    #text(font: F-XBS, weight: W-XBS, size: 12.4pt, fill: T.ink-strong)[#title]
    #if note != none [ #h(0.65em)#text(font: F-HEI, size: 7.4pt, fill: T.muted-2)[#note] ]
  ]
}

// 答案区三级标题：红色 ◆ + 小标宋
#let ans-h3(title) = block(width: 100%, sticky: true, above: 0.9em, below: 0.35em)[
  #set par(leading: 0.45em, justify: false)
  #text(fill: T.accent, size: 7.4pt)[◆]#h(0.45em)#text(font: F-XBS, weight: W-XBS, size: 10.7pt, fill: T.ink-strong)[#title]
]

// 两栏逐题解析：items 为 (no: 1, ans: "A", exp: [...]) 数组
// 注：Typst 0.15 的 columns 不自动平衡栏高，这里用 1fr 网格把条目均分两栏
#let ans-cols(items) = {
  let mid = calc.ceil(items.len() / 2)
  let render(part) = {
    set par(leading: 0.6em, spacing: 0.35em, justify: true)
    set text(size: 8.5pt)
    for it in part {
      block(width: 100%, breakable: false, above: 0.28em, below: 0.42em)[
        #grid(columns: (5.1em, 1fr), column-gutter: 0.25em, align: (left + top, left + top))[
          #text(font: F-NUM, weight: "bold", size: 8.4pt, fill: T.muted-2)[#it.no.] #text(font: F-NUM, weight: "bold", fill: T.accent-strong)[#it.ans]
        ][#it.exp]
      ]
    }
  }
  grid(
    columns: (1fr, 1fr), column-gutter: 14pt, align: top,
    block(width: 100%)[#render(items.slice(0, mid))],
    block(width: 100%)[#render(items.slice(mid))],
  )
}

// ============================================================
// 十五、示例内容（复制模板后整段替换为你的课程内容）
//   示例学科：管理学原理（虚构课程），仅演示全部组件用法
// ============================================================

// ---------- 封面 ----------
#cover(
  course: "管理学原理",
  course-full: "管理学原理 · 考试范围：第 1–6 章",
  kicker: "2026 秋 · 期末冲刺讲义",
  title: "管理学原理",
  title-pre: "2 小时冲刺",
  title-accent: "速记讲义",
  subtitle: [把六章内容压成「速记卡 + 口诀 + 自测 + 模拟卷」，考前两小时从第一页翻到最后一页：红字是必背关键词，〔补〕是防遗漏的补充点，口诀框管多选，陷阱框管判断。],
  extras: [使用方法：先做目录后总览的计划表 → 按章节翻速记卡与本节自测 → 用主观题卡背采分点 → 速记总表过一遍 → 限时做全真模拟卷 → 对答案只错题回看对应章节。],
  info: (
    ("课程", "管理学原理（专业必修 · 闭卷）"),
    ("题型", "判断 20 分 + 单选 40 分 + 多选 20 分 + 简答 12 分 + 论述 8 分"),
    ("范围", "第 1–6 章：管理概述 / 思想史 / 决策 / 组织 / 领导 / 控制"),
    ("配套", "章节自测 24 题 · 主观题 4 道（简答 3 + 论述 1）· 全真模拟卷 30 题"),
  ),
)

// ---------- 目录（自动页码 + 图例） ----------
#toc-page(
  title: "目录",
  kicker-tag: "CONTENTS",
  kicker-en: "目 录",
  hint: [整份讲义按「总览 → 六章速记 → 主观题 → 总表 → 模拟卷 → 答案」排列，页码由 Typst 自动生成；带「必背」的卡片与口决框是考前最后十分钟只看的部分。],
  legend: legend-box(title: [图例与体例], [
    #set list(marker: text(fill: T.accent)[•], indent: 0em, body-indent: 0.8em, spacing: 0.28em, tight: true)
    - *加粗红字* = 必背关键词，阅卷只看这些词。
    - 〔补〕= 补充点，主教材没写但真题考过。
    - 标题后「必背」红标 = 必须能默写；「理解」浅金标 = 认得即可。
    - 自测题答案与解析直接印在每题下方，做完立刻对答案。
    - 全真模拟卷的答案统一放在最后，先做完再翻。
    - 封底前共 6 个部分：总览计划 / 章节速记 / 主观题 / 速记总表 / 全真模拟 / 答案解析。
  ]),
)

// ---------- 第一部分：总览与计划 ----------
#part-page(
  tag: "第一部分",
  no: "PART 01",
  en: "PART 01 · OVERVIEW",
  group: "总览与计划",
  title: "写在前面：考卷结构与 2 小时计划",
  sub: [先看清楚「考什么、怎么考、两小时怎么花」，再翻后面的速记卡。这一部分只花三分钟，但它决定你后面一百分钟先背哪里、后放哪里。],
)

#subhead("一、考卷结构一眼看懂", note: [分值分布 · 按章拆解], toc: true, toc-desc: [80 分客观 + 20 分主观，六章分值一览])

#card("六章分值与题型分布", tag: "必背")[
  #mini-table(
    columns: (13mm, 1fr, 16mm, 22mm, 18mm),
    header: ([章], [内容], [客观题], [主观题], [重要度]),
    rows: (
      ([第 1 章], [管理与管理学：概念、职能、属性], [8 分], [—], [★★★☆☆]),
      ([第 2 章], [管理思想史：古典 / 行为 / 现代], [12 分], [简答 4 分], [★★★★★]),
      ([第 3 章], [决策与计划：类型、程序、目标], [14 分], [简答 4 分], [★★★★★]),
      ([第 4 章], [组织：结构、部门化、职权], [16 分], [—], [★★★★☆]),
      ([第 5 章], [领导：激励理论、沟通], [18 分], [论述 8 分], [★★★★★]),
      ([第 6 章], [控制：过程、类型、方法], [12 分], [简答 4 分], [★★★★☆]),
    ),
  )
  #note-line[命题规律：*第 2、3、5 章* 合计约 *48 分*，两小时内优先背这三章的速记卡。]
]

#card-pair(
  card("客观题怎么拿分", tag: "必背")[
    - *判断*：只考「定义对调」与「绝对化表述」，如把「科学管理之父」安到法约尔头上——人物对调就是错项。
    - *单选*：人物—理论—代表作三连，每年必考 2–3 题。
    - *多选*：只看条目齐全，少选不得分，口诀框专治这个。
    #note-line[客观题 80 分，目标错不超过 3 题。]
  ],
  card("主观题怎么拿分", tag: "理解")[
    - *简答*：按采分点写，序号化，每点一行，不必展开。
    - *论述*：三段式「是什么 → 为什么 → 怎么做」，结合一个案例。
    - 答题纸写满不超过 8 分钟一题，先写采分点关键词再扩句。
    #note-line[主观题 20 分，每道至少写 3 个采分点。]
  ],
)

#subhead("二、2 小时冲刺计划", note: [可打印勾选 · 每段都有明确产出])

#plan-table((
  ("00:00", [总览与目录], none, [看清分值分布，圈出第 2、3、5 章；在目录上标出今天先背的卡片。], "5"),
  ("00:05", [第 2 章 思想史], [必背], [背 3 张速记卡 + 口诀框，做 4 道自测题并当场对答案。], "20"),
  ("00:25", [第 3 章 决策与计划], [必背], [背决策类型与计划编制流程，重点看「陷阱框」里的对调。], "20"),
  ("00:45", [第 5 章 领导], [必背], [激励理论四张卡对照背；论述题先背三段式框架与采分点。], "25"),
  ("01:10", [第 4、6 章 快速过], none, [只扫「必背」卡与速记总表对应行，自测题只做判断。], "15"),
  ("01:25", [主观题卡], [必背], [简答 3 道按采分点默写关键词，论述 1 道只看框架不动笔。], "15"),
  ("01:40", [全真模拟卷], none, [限时 15 分钟只做判断题 + 单选题，练手感。], "15"),
  ("01:55", [对答案与回看], none, [答案速查表对答案，错题回看对应章节速记卡，收工。], "5"),
))

#subhead("三、考前提醒", note: [三句话])

#trap-box(note: [每年都有人在这三件事上丢分], [
  - 背了「特点」却写成「职能」：*特点*答属性，*职能*答做什么，判断单选都爱对调。
  - 人物张冠李戴：*泰勒*是科学管理之父，*法约尔*是一般管理理论之父，*韦伯*是组织理论之父，三人互换就是错项。
  - 论述题只写观点不写案例：评分标准里「结合案例」占 2 分，没写直接扣。
])

// ---------- 目录分组与第二部分 ----------
#toc-group("PART 02", "章节速记与自测")

// ============================================================
// 第 2 章 示例（完整：速记卡 / 表格卡 / 口诀 / 陷阱 / 自测 / 主观题）
// ============================================================
#chapter-head(
  no: "02",
  kicker: "CHAPTER 02 · 速记 + 自测",
  title: "管理思想史：古典、行为与现代",
  lead: [本章是主观题与客观题的双重富矿：古典三大家、霍桑试验、马斯洛需求层次几乎年年考；记住「人物—理论—关键词」三连，比背整段定义划算得多。],
  meta: ([速记卡 *4* 张], [口诀 *2* 条], [陷阱 *1* 组], [自测 *4* 题], [简答 *1* 道], [分值约 *16* 分]),
  toc-desc: [古典三大家 · 霍桑试验 · 现代学派],
)

#subhead("一、速记卡", note: [先背红字，再读整句])

#card("古典管理理论三大家", tag: "必背")[
  #mini-table(
    columns: (17mm, 30mm, 1fr),
    header: ([人物], [称号 / 理论], [核心关键词]),
    rows: (
      ([泰勒], [科学管理之父], [工作定额、*标准化*、差别计件工资、计划与执行分离]),
      ([法约尔], [一般管理之父], [*五职能*：计划、组织、指挥、协调、控制；*十四项原则*]),
      ([韦伯], [组织理论之父], [*理想行政组织体系*：分工明确、等级链、非人格化]),
    ),
  )
  #note-line[记忆锚点：泰勒管 *工人*，法约尔管 *企业*，韦伯管 *组织*——从下往上记。]
]

#card("霍桑试验与行为科学", tag: "必背")[
  - 负责人：*梅奥*，1924–1932 年在芝加哥 *西方电气公司霍桑工厂* 进行。
  - 结论：工人是 *社会人*，不是经济人；企业中存在着 *非正式组织*；生产效率取决于 *士气* 与人际关系。
  - 意义：标志着管理从「*科学管理*」转向「*行为科学*」。
  #note-line[〔补〕霍桑试验分四阶段：照明 / 福利 / 访谈 / 群体，考单选顺序时按这个写。]
]

#card-pair(
  card("马斯洛需求层次", tag: "必背")[
    - 由低到高：*生理 → 安全 → 社交 → 尊重 → 自我实现*。
    - 已满足的需求 *不再成为激励因素*。
    - 同一时期可能同时存在 *多种需求*，但只有一种占主导。
    #note-line[口诀：「生安社尊自」，五个字背一辈子。]
  ],
  card("现代管理学派", tag: "理解")[
    - *系统理论学派*：组织是由相互依存要素构成的系统。
    - *权变理论学派*：没有一成不变的最佳方法，看环境。
    - *管理过程学派*：把管理视为一组相互关联的职能。
    - *决策理论学派*（西蒙）：管理就是决策。
  ],
)

#mnemonic-box(note: [古典三大家各背一句])[
  + 泰勒：*定标准、算工时、差别计件、计划执行分家*。
  + 法约尔：*五职能、十四原则*，企业里从上往下管。
  + 韦伯：*理想科层*，非人格化、等级链、分工明确。
]

#trap-box(note: [人物—理论对调])[
  - *法约尔* 提出的是 *五职能*，不是 *五原则*；*十四项原则* 才是法约尔的。
  - *韦伯* 的「理想行政组织体系」≠ 理想的、最好的组织，*理想* 是「纯粹类型」的意思。
  - 霍桑试验的结论是 *社会人*，不是 *经济人*；经济人是泰勒的前提假设。
]

#quiz-section(
  title: "本章自测",
  note: [判断 / 单选 / 多选],
  questions: (
    (type: "判断", stem: [霍桑试验的主要结论是工人是「经济人」。], answer: [错误], analysis: [霍桑试验提出工人是「社会人」，经济人是泰勒的前提假设。]),
    (type: "单选", stem: [被称为「组织理论之父」的管理学家是（　　）。], options: ([泰勒], [法约尔], [韦伯], [梅奥]), answer: [C], analysis: [韦伯提出理想行政组织体系，被称为组织理论之父。]),
    (type: "单选", stem: [提出「管理五职能」的管理学家是（　　）。], options: ([泰勒], [法约尔], [韦伯], [马斯洛]), answer: [B], analysis: [法约尔在《工业管理与一般管理》中提出计划、组织、指挥、协调、控制五职能。]),
    (type: "多选", stem: [霍桑试验得出的主要结论包括（　　）。], options: ([工人是社会人], [存在非正式组织], [工资是唯一激励], [士气影响效率]), answer: [ABD], analysis: [C 错：霍桑试验认为金钱不是唯一激励，社会心理因素同样重要。]),
  ),
)

#subhead("二、主观题", note: [简答 · 4 分])

#subj-card(
  type: "简答", no: 1, prompt: [简述霍桑试验的主要结论及其对管理学的意义。],
  points: (
    [点明梅奥主持、1924–1932 年在西方电气公司霍桑工厂进行。],
    [工人是「社会人」，不是单纯的「经济人」。],
    [企业中存在「非正式组织」，影响成员行为。],
    [生产效率取决于「士气」与人际关系，管理者要善于沟通。],
    [意义：标志管理从科学管理转向行为科学。],
  ),
  model: [
    #framework(steps: (
      [*结论一*：工人是「社会人」，除了物质需求还追求社会心理需求。],
      [*结论二*：企业中存在非正式组织，以情感为纽带影响成员。],
      [*结论三*：生产效率主要取决于士气、人际关系和归属感。],
      [*意义*：管理由「见物不见人」的科学管理转向 *行为科学*，开启了人际关系学派。],
    ))
  ],
)

// ============================================================
// 第 3 章 示例（短文：覆盖卡片、口诀、易错、自测多选）
// ============================================================
#chapter-head(
  no: "03",
  kicker: "CHAPTER 03 · 速记 + 自测",
  title: "决策与计划：类型、程序与目标管理",
  lead: [决策是管理的首要职能，计划是决策的落地；本章最爱考决策类型的划分标准和计划编制流程的先后顺序，背口诀比死抠定义快。],
  meta: ([速记卡 *2* 张], [口诀 *1* 条], [自测 *3* 题], [分值约 *18* 分]),
  toc-desc: [决策类型 · 计划流程 · 目标管理],
)

#card("决策类型速记", tag: "必背")[
  #mini-table(
    columns: (26mm, 1fr),
    header: ([划分标准], [类型]),
    rows: (
      ([重要性], [*战略决策* / 战术决策 / 业务决策]),
      ([重复性], [*程序化决策* / 非程序化决策]),
      ([确定性], [*确定型* / 风险型 / 不确定型]),
      ([目标数], [单目标决策 / 多目标决策]),
    ),
  )
]

#card("计划工作的程序", tag: "必背")[
  - 顺序：*估量机会 → 确定目标 → 确定前提 → 拟定方案 → 评价方案 → 选择方案 → 拟订派生计划 → 编制预算*。
  - 估量机会是 *计划工作的起点*；确定目标是 *计划工作的核心*。
  - 派生计划必须服从 *主计划*，预算用数字形式把计划固定下来。
]

#mnemonic-box(note: [计划八步一个都别漏], [
  + *估机定目*：估量机会、确定目标。
  + *定前拟评*：确定前提、拟定方案、评价方案。
  + *选方派预*：选择方案、拟订派生计划、编制预算。
  + 多选常考「*拟定派生计划*」是不是步骤——是，且排在选择方案之后。
])

#quiz-section(
  title: "本章自测",
  questions: (
    (type: "判断", stem: [估量机会是计划工作的起点。], answer: [正确], analysis: [计划工作八步的第一步就是估量机会。]),
    (type: "单选", stem: [按重复性划分，日常采购审批属于（　　）。], options: ([战略决策], [程序化决策], [不确定型决策], [多目标决策]), answer: [B], analysis: [重复出现、有章可循的决策属于程序化决策。]),
    (type: "多选", stem: [关于目标管理（MBO），下列说法正确的有（　　）。], options: ([由彼得·德鲁克提出], [强调自我控制], [目标由上级单方面制定], [重视成果评价]), answer: [ABD], analysis: [C 错：目标管理强调上下级共同制定目标。]),
  ),
)

// ============================================================
// 第 4–6 章占位（复制时替换为真实章节）
// ============================================================
#chapter-head(
  no: "04",
  kicker: "CHAPTER 04 · 速记 + 自测",
  title: "组织：结构与职权配置",
  lead: [这一章考「结构类型对比」与「职权三分类」。六种组织结构各记一句优缺点，直线、职能、事业部三个名字别混。],
  meta: ([速记卡 *2* 张], [分值约 *16* 分]),
)

#card-pair(
  card("组织结构类型", tag: "必背")[
    - *直线制*：命令统一、信息快；只适合小企业。
    - *职能制*：专业化强；多头指挥、容易冲突。
    - *直线职能制*：统一指挥 + 参谋职能，最常用。
    - *事业部制*：分权、按产品/区域独立核算；机构重叠。
    - *矩阵制*：双重领导，项目导向；协调难。
  ],
  card("职权三分类", tag: "必背")[
    - *直线职权*：上下级指挥与被指挥的职权。
    - *参谋职权*：建议、咨询的职权，服务直线。
    - *职能职权*：参谋部门在一定范围内向直线行使的指挥权。
    #note-line[判断陷阱：参谋职权 *不是* 指挥权；职能职权 *才是* 特殊指挥权。]
  ],
)

#quiz-section(
  title: "本章自测",
  questions: (
    (type: "判断", stem: [矩阵制组织结构的特点是双重领导。], answer: [正确], analysis: [矩阵制中员工同时受职能部门和项目负责人领导。]),
    (type: "单选", stem: [参谋部门在特定范围内向直线部门行使的指挥权属于（　　）。], options: ([直线职权], [参谋职权], [职能职权], [非常规职权]), answer: [C], analysis: [职能职权是参谋部门在一定范围内行使的指挥权。]),
  ),
)

// ============================================================
// 第 5 章 示例（含论述题）
// ============================================================
#chapter-head(
  no: "05",
  kicker: "CHAPTER 05 · 速记 + 自测",
  title: "领导与激励：从需求到双因素",
  lead: [激励理论是主观题与客观题的双料重点：马斯洛、赫茨伯格、弗鲁姆、亚当斯四个名字必须和「需求层次」「双因素」「期望」「公平」一一对上，论述题必写「结合案例」。],
  meta: ([速记卡 *1* 张], [自测 *2* 题], [论述 *1* 道], [分值约 *18* 分]),
  toc-desc: [激励理论四大家 · 双因素论述],
)

#card("激励理论四大家", tag: "必背")[
  #mini-table(
    columns: (22mm, 26mm, 1fr),
    header: ([人物], [理论], [一句话]),
    rows: (
      ([马斯洛], [需求层次理论], [生安社尊自，由低到高，满足后不再激励。]),
      ([赫茨伯格], [*双因素理论*], [保健因素 *防止不满*，激励因素 *带来满意*。]),
      ([弗鲁姆], [*期望理论*], [激励力 = *效价 × 期望值*。]),
      ([亚当斯], [*公平理论*], [人们横向比较 *投入产出比*。]),
    ),
  )
]

#card("双因素理论必背", tag: "必背")[
  - *保健因素*：工资、工作条件、公司政策、人际关系——*没有会不满，有了也不满意*。
  - *激励因素*：成就感、认可、工作本身、责任、晋升——*有了才能满意*。
  - 启示：先消除不满（保健），再追求满意（激励）；口诀：*保健防不满，激励才满意*。
]

#quiz-section(
  title: "本章自测",
  questions: (
    (type: "判断", stem: [根据双因素理论，工资属于激励因素。], answer: [错误], analysis: [工资属于保健因素，缺乏会不满，具备不会带来满意。]),
    (type: "单选", stem: [激励力 = 效价 × 期望值，这一公式出自（　　）。], options: ([马斯洛], [赫茨伯格], [弗鲁姆], [亚当斯]), answer: [C], analysis: [弗鲁姆的期望理论认为激励力等于效价与期望值的乘积。]),
  ),
)

#subj-card(
  type: "论述", no: 2, prompt: [结合实际，论述如何运用双因素理论调动员工的工作积极性。],
  points: (
    [答出赫茨伯格及两类因素：保健因素（工资、条件、政策）与激励因素（成就、认可、责任、晋升）。],
    [保健因素只能消除不满，激励因素才能带来满意。],
    [结合实际举例（企业案例或校园组织例子均可）。],
    [结论：先保健后激励，物质与精神并重。],
  ),
  model: [
    #framework(steps: (
      [*是什么*：赫茨伯格把影响工作态度的因素分为 *保健因素* 与 *激励因素* 两类。],
      [*为什么*：保健因素只能 *消除不满*，真正激发积极性的是成就感、认可、责任与晋升等激励因素。],
      [*怎么做*：先改善薪酬与工作条件稳住基本盘，再用 *授权、认可、成长通道* 释放内驱力；如某公司把奖金与项目署名、晋升挂钩，离职率下降。],
      [*结论*：物质激励保底线，精神激励拉上限，二者结合才能持续调动积极性。],
    ))
  ],
)

// ============================================================
// 第 6 章 示例（控制）
// ============================================================
#chapter-head(
  no: "06",
  kicker: "CHAPTER 06 · 速记 + 自测",
  title: "控制：过程、类型与方法",
  lead: [控制不是「事后追责」，而是「事前、事中、事后」三段闭环。判断常把前馈控制说成事后控制，记住三个时间点就能秒杀。],
  meta: ([速记卡 *2* 张], [分值约 *12* 分]),
)

#card("控制的类型与过程", tag: "必背")[
  - 按时间分：*前馈控制*（事前）→ *现场控制*（事中）→ *反馈控制*（事后）。
  - 控制过程三步：*确立标准 → 衡量绩效 → 纠正偏差*。
  - 控制与计划：*计划是控制的前提*，控制是计划实现的保证。
]

#card("常见控制方法", tag: "理解")[
  - *预算控制*：最常用，用数字编制计划。
  - *全面质量管理*：全员、全过程、全面质量管理。
  - *标杆管理*：向行业最佳实践看齐。
  #note-line[〔补〕零基预算 = 一切从零开始编制，不看上年基数的预算方法。]
]

#quiz-section(
  title: "本章自测",
  questions: (
    (type: "判断", stem: [前馈控制发生在活动结束之后。], answer: [错误], analysis: [前馈控制是事前控制，事后控制是反馈控制。]),
    (type: "单选", stem: [控制过程的第一步是（　　）。], options: ([衡量绩效], [确立标准], [纠正偏差], [编制预算]), answer: [B], analysis: [控制过程：确立标准 → 衡量绩效 → 纠正偏差。]),
  ),
)

// ---------- 第三部分：速记总表 ----------
#part-page(
  tag: "第三部分",
  no: "PART 03",
  en: "PART 03 · QUICK TABLES",
  group: "速记总表",
  title: "速记总表：考前十分钟只看这一页",
  sub: [把六章最容易混的条目压成一张表，横着看是各章要点，竖着看是同类对比。考前一天和进考场前各过一遍。],
)

#table-block(
  no: "TABLE 01",
  title: "六章核心一页通",
  note: [加粗红字是必背关键词；遮住右列自测一遍，能说出 70% 再翻下一页。],
  toc-desc: [六章分值 / 题型分布],
)[
  #data-table(
    columns: (17mm, 30mm, 1fr, 1fr),
    header: ([章], [主题], [必背关键词], [最易混]),
    rows: (
      ([第 1 章], [管理概述], [*决策、组织、领导、控制* 四大职能], [管理二重性：自然属性与社会属性]),
      ([第 2 章], [管理思想史], [泰勒 *标准化*、法约尔 *五职能*、韦伯 *科层制*、梅奥 *社会人*], [霍桑试验结论是 *社会人* 还是经济人]),
      ([第 3 章], [决策与计划], [程序化与非程序化、计划八步、*目标管理*], [估量机会是 *起点*，确定目标是 *核心*]),
      ([第 4 章], [组织], [直线 / 职能 / 事业部 / 矩阵；*直线、参谋、职能职权*], [矩阵制 *双重领导*]),
      ([第 5 章], [领导与激励], [双因素：*保健防不满，激励才满意*；期望 = *效价 × 期望值*], [工资是 *保健因素*]),
      ([第 6 章], [控制], [*前馈、现场、反馈*；确立标准 → 衡量绩效 → 纠正偏差], [控制与计划的关系]),
    ),
  )
]

#table-block(
  no: "TABLE 02",
  title: "人物—理论—代表作对照",
  note: [选择题三连，遮住后两列自测。],
  toc-desc: [8 位管理学家三连记忆],
)[
  #data-table(
    columns: (20mm, 38mm, 1fr),
    header: ([人物], [理论 / 称号], [代表作 / 一句话]),
    rows: (
      ([泰勒], [科学管理之父], [《科学管理原理》· 标准化与差别计件工资]),
      ([法约尔], [一般管理之父], [《工业管理与一般管理》· 五职能十四原则]),
      ([韦伯], [组织理论之父], [《社会组织与经济组织理论》· 理想行政组织体系]),
      ([梅奥], [人际关系学说], [霍桑试验 · 社会人]),
      ([马斯洛], [需求层次理论], [《动机与人格》· 生安社尊自]),
      ([赫茨伯格], [双因素理论], [《工作的激励因素》· 保健 vs 激励]),
      ([弗鲁姆], [期望理论], [《工作与激励》· 效价 × 期望值]),
      ([德鲁克], [目标管理], [《管理的实践》· MBO]),
    ),
  )
]

// ---------- 第四部分：全真模拟卷 ----------
#part-page(
  tag: "第四部分",
  no: "PART 04",
  en: "PART 04 · MOCK EXAM",
  group: "全真模拟卷",
  title: "全真模拟卷（限时 30 分钟）",
  sub: [闭卷限时完成：判断 10 题、单选 10 题、多选 5 题、主观题二选一。答案与解析统一放在下一部分，做完再对。],
  chips: ([判断题 *10* 题 · 10 分], [单选题 *10* 题 · 20 分], [多选题 *5* 题 · 10 分], [主观题 *二选一* · 10 分]),
)

#exam-note[
  答题说明：判断题正确的写「√」，错误的写「×」；选择题把答案填在题号后的括号里；主观题在答题纸上按 *采分点* 分条作答，论述题不少于 200 字。
]

#mock-section("一、判断题", note: [10 题 · 每题 1 分])
#mock-q(1, [管理的基本职能包括决策、组织、领导、控制。], tf: true)
#mock-q(2, [泰勒被称为「一般管理之父」。], tf: true)
#mock-q(3, [霍桑试验提出工人是「社会人」。], tf: true)
#mock-q(4, [估量机会是计划工作的核心。], tf: true)
#mock-q(5, [程序化决策适用于重复出现、有章可循的问题。], tf: true)
#mock-q(6, [矩阵制组织结构的最大特点是命令统一。], tf: true)
#mock-q(7, [参谋职权本质上是一种指挥权。], tf: true)
#mock-q(8, [根据双因素理论，工资属于激励因素。], tf: true)
#mock-q(9, [弗鲁姆的期望理论认为激励力等于效价与期望值的乘积。], tf: true)
#mock-q(10, [前馈控制属于事后控制。], tf: true)

#mock-section("二、单项选择题", note: [10 题 · 每题 2 分])
#mock-q(1, [提出「管理五职能」的管理学家是（　　）。], options: ([泰勒], [法约尔], [韦伯], [梅奥]))
#mock-q(2, [霍桑试验的结论表明工人是（　　）。], options: ([经济人], [社会人], [复杂人], [自我实现人]))
#mock-q(3, [按重要性划分，企业产品结构重大调整属于（　　）。], options: ([业务决策], [战略决策], [战术决策], [程序化决策]))
#mock-q(4, [计划工作的第一步是（　　）。], options: ([确定目标], [估量机会], [拟定方案], [编制预算]))
#mock-q(5, [目标管理（MBO）的提出者是（　　）。], options: ([德鲁克], [西蒙], [马斯洛], [赫茨伯格]))
#mock-q(6, [员工同时受职能部门和项目负责人领导，这种结构是（　　）。], options: ([直线制], [职能制], [事业部制], [矩阵制]))
#mock-q(7, [保健因素的缺失会导致（　　）。], options: ([员工满意], [员工不满], [员工激励], [员工晋升]))
#mock-q(8, [「不患寡而患不均」最贴近的激励理论是（　　）。], options: ([期望理论], [公平理论], [双因素理论], [需求层次理论]))
#mock-q(9, [控制过程的第一步是（　　）。], options: ([衡量绩效], [确立标准], [纠正偏差], [编制预算]))
#mock-q(10, [零基预算的含义是（　　）。], options: ([以上年预算为基础调整], [一切从零开始编制预算], [只编制资本支出预算], [按部门人数平均分配]))

#mock-section("三、多项选择题", note: [5 题 · 每题 2 分])
#mock-q(1, [管理的基本职能包括（　　）。], options: ([决策], [组织], [领导], [控制]))
#mock-q(2, [霍桑试验的主要结论包括（　　）。], options: ([工人是社会人], [存在非正式组织], [士气影响效率], [工资是唯一激励]))
#mock-q(3, [关于双因素理论，下列说法正确的有（　　）。], options: ([工资属于保健因素], [保健因素能消除不满], [激励因素能带来满意], [保健因素等同于激励因素]))
#mock-q(4, [控制按时间可分为（　　）。], options: ([前馈控制], [现场控制], [反馈控制], [预算控制]))
#mock-q(5, [目标管理的特点包括（　　）。], options: ([上下级共同制定目标], [强调自我控制], [重视成果评价], [目标由上级单方面下达]))

#mock-section("四、主观题（二选一）", note: [任选一题作答 · 10 分])
#v(0.3em)
#choose-cards((
  [结合案例，论述马斯洛需求层次理论对员工激励的启示。],
  [试述计划与决策的关系，并说明计划工作的基本程序。],
))

// ---------- 第五部分：参考答案与解析 ----------
#part-page(
  tag: "第五部分",
  no: "PART 05",
  en: "PART 05 · ANSWER KEY",
  group: "参考答案与解析",
  title: "答案速查与逐题解析",
  sub: [先用答案速查表对答案标记错题，再看逐题解析找原因，最后回看对应章节的速记卡。错题只回看，不重抄。],
  chips: ([判断题 *10* 题], [单选题 *10* 题], [多选题 *5* 题], [主观题 *采分点 + 参考答案*]),
)

#ans-head("模拟卷答案速查", note: [对答案时只圈错题，不抄答案], toc: true, toc-desc: [判断 / 单选 / 多选 一眼对完])

#keygrid-label("判断题", note: [1–10 题 · √ 对 × 错])
#key-grid(("√", "×", "√", "×", "√", "×", "×", "×", "√", "×"))

#keygrid-label("单项选择题", note: [1–10 题])
#key-grid(("B", "B", "B", "B", "A", "D", "B", "B", "B", "B"))

#keygrid-label("多项选择题", note: [1–5 题 · 漏选不得分])
#key-grid(("ABCD", "ABC", "ABC", "ABC", "ABC"))

#ans-head("逐题解析", note: [错题回到对应章节回看], toc: true, toc-desc: [判断 / 单选 / 多选逐题说明])

#ans-h3("判断题")
#ans-cols((
  (no: 1, ans: "√", exp: [决策、组织、领导、控制是管理的四大基本职能。]),
  (no: 2, ans: "×", exp: [泰勒是「科学管理之父」，「一般管理之父」是法约尔。]),
  (no: 3, ans: "√", exp: [霍桑试验的核心结论就是「社会人」假设。]),
  (no: 4, ans: "×", exp: [估量机会是 *起点*，确定目标才是 *核心*。]),
  (no: 5, ans: "√", exp: [程序化决策针对重复出现、有章可循的问题。]),
  (no: 6, ans: "×", exp: [矩阵制的特点是 *双重领导*，命令统一是直线制的特点。]),
  (no: 7, ans: "×", exp: [参谋职权是建议权，职能职权才是有限范围内的指挥权。]),
  (no: 8, ans: "×", exp: [工资属于 *保健因素*，不是激励因素。]),
  (no: 9, ans: "√", exp: [期望理论公式：激励力 = 效价 × 期望值。]),
  (no: 10, ans: "×", exp: [前馈控制是 *事前* 控制，事后控制是反馈控制。]),
))

#ans-h3("单项选择题")
#ans-cols((
  (no: 1, ans: "B", exp: [法约尔提出计划、组织、指挥、协调、控制五职能。]),
  (no: 2, ans: "B", exp: [霍桑试验提出工人是「社会人」。]),
  (no: 3, ans: "B", exp: [关系到组织全局和长远发展的重大调整属于战略决策。]),
  (no: 4, ans: "B", exp: [计划八步：估量机会 → 确定目标 → …。]),
  (no: 5, ans: "A", exp: [德鲁克在《管理的实践》中提出目标管理。]),
  (no: 6, ans: "D", exp: [矩阵制中员工同时接受职能部门与项目负责人的双重领导。]),
  (no: 7, ans: "B", exp: [保健因素缺乏会引发不满，具备也不会带来满意。]),
  (no: 8, ans: "B", exp: [公平理论关注投入产出比的横向比较。]),
  (no: 9, ans: "B", exp: [控制过程：确立标准 → 衡量绩效 → 纠正偏差。]),
  (no: 10, ans: "B", exp: [零基预算一切从零开始，不以上年预算为基数。]),
))

#ans-h3("多项选择题")
#ans-cols((
  (no: 1, ans: "ABCD", exp: [四大基本职能全选。]),
  (no: 2, ans: "ABC", exp: [D 错：工资不是唯一激励因素。]),
  (no: 3, ans: "ABC", exp: [D 错：保健因素与激励因素作用不同，不能等同。]),
  (no: 4, ans: "ABC", exp: [预算控制属于按方法分类，不按时间。]),
  (no: 5, ans: "ABC", exp: [D 错：目标管理强调上下级共同制定目标。]),
))

#pagebreak(weak: true)
#ans-head("主观题参考答案", note: [二选一 · 写出采分点即可], toc: true, toc-desc: [论述两题采分点与范文框架])

#subj-card(
  type: "论述", no: 1, prompt: [结合案例，论述马斯洛需求层次理论对员工激励的启示。],
  points: (
    [答出五个层次由低到高：生理、安全、社交、尊重、自我实现。],
    [已满足的低层次需求不再成为激励因素。],
    [同一时期存在多种需求，但有一种占主导地位。],
    [结合案例说明针对不同层次设计不同激励方式。],
    [结论：激励要因时因人、动态调整。],
  ),
  model: [
    #framework(steps: (
      [*是什么*：马斯洛把人的需求分为 *生理、安全、社交、尊重、自我实现* 五个层次，由低到高排列。],
      [*为什么*：低层次需求相对满足后，激励作用减弱，高层次需求成为主导；因此「一刀切」的激励必然失效。],
      [*怎么做*：对一线员工先保障薪酬与安全（生理、安全），用团队活动满足社交，用荣誉与晋升满足尊重与自我实现；某制造企业推行「技能等级 + 项目署名」后，员工提案数量翻倍。],
      [*结论*：管理者要判断员工当前的主导需求，*分层激励、动态调整*。],
    ))
  ],
)

#subj-card(
  type: "简答", no: 2, prompt: [试述计划与决策的关系，并说明计划工作的基本程序。],
  points: (
    [决策是计划的前提，计划是决策的延续与落地。],
    [计划八步顺序完整。],
    [估量机会是起点，确定目标是核心。],
  ),
  model: [
    #framework(steps: (
      [*关系*：决策解决「做什么、怎么做」，计划把决策具体化为目标、方案与步骤；*决策是计划的前提*，计划是决策的组织落实。],
      [*程序*：估量机会 → 确定目标 → 确定前提 → 拟定方案 → 评价方案 → 选择方案 → 拟订派生计划 → 编制预算。],
      [*要点*：估量机会是起点，确定目标是核心，派生计划服从主计划，预算用数字固定计划。],
    ))
  ],
)

// ---------- 封底空白页（可选，可删） ----------
#pagebreak(weak: true)
#block(width: 100%, height: 240mm, align(center + horizon)[
  #text(font: F-HEI, size: 8pt, fill: T.muted-2, tracking: 0.2em)[— 讲义结束 · 祝考试顺利 —]
])
