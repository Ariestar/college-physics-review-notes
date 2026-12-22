// ============================================================
//  大学物理 B（下） 期末复习笔记
//  编译：typst compile main.typ
// ============================================================

#set document(
  title: "大学物理 B（下） 期末复习笔记",
  author: "wolllf (https://github.com/Ariestar)",
  keywords: ("大学物理B下", "电磁学", "光学", "狭义相对论", "量子物理", "复习笔记", "Typst"),
)
#set page(
  paper: "a4",
  margin: (x: 1.85cm, y: 2.05cm),
  numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(
      columns: (1fr, auto),
      align: (left, right),
      [大学物理 B（下） · 期末复习笔记],
      [武汉大学 · 2026 秋],
    )
    v(-0.35em)
    line(length: 100%, stroke: 0.4pt + rgb("#C9D3E0"))
  },
  footer: context {
    set text(size: 8.5pt, fill: rgb("#7A8699"))
    align(center)[#counter(page).display()]
  },
)
#set text(font: ("Times New Roman", "SimSun"), size: 10.5pt, lang: "zh", region: "cn")
#set par(
  justify: true,
  leading: 0.69em,
  spacing: 0.87em,
  first-line-indent: (amount: 2em, all: false),
)
#set heading(numbering: (..n) => {
  let p = n.pos()
  if p.len() == 1 { none } else { numbering("1.1", ..p) }
})
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  block(above: 1.6em, below: 0.9em)[
    #line(length: 100%, stroke: 1.2pt + rgb("#1F3864"))
    #v(0.35em)
    #text(size: 19pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))[#it.body]
  ]
}
#show heading.where(level: 2): set text(size: 13pt, weight: "bold", fill: rgb("#1F3864"), font: ("Microsoft YaHei", "SimHei"))
#show heading.where(level: 3): set text(size: 11pt, weight: "bold", fill: rgb("#2E5C8A"), font: ("Microsoft YaHei", "SimHei"))
#show outline.entry.where(level: 1): set text(weight: "bold", fill: rgb("#1F3864"))

#import "template.typ": *
#import "review.typ": jump, sheet
#set table(inset: (x: 5pt, y: 3.4pt))

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(1.8cm)
  #align(center)[
    #text(size: 13pt, fill: blue, font: ("Microsoft YaHei", "SimHei"))[武汉大学 · 大学物理 B（下）]
    #v(1.2em)
    #line(length: 70%, stroke: 1.5pt + navy)
    #v(1.1em)
    #text(size: 28pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[期末复习笔记]
    #v(0.7em)
    #text(size: 14pt, fill: blue)[真空磁场 · 磁介质 · 电磁感应 · 电磁波与电磁场]
    #v(0.35em)
    #text(size: 14pt, fill: blue)[光的干涉 · 光的衍射 · 光的偏振]
    #v(0.35em)
    #text(size: 14pt, fill: blue)[狭义相对论 · 早期量子论 · 量子力学基础]
    #v(1.1em)
    #line(length: 70%, stroke: 1.5pt + navy)
  ]
  #v(1.6cm)
  #align(center)[
    #block(
      width: 86%, fill: rgb("#F3F6FA"), stroke: 0.5pt + rgb("#C9D3E0"),
      inset: 1.15em, radius: 4pt,
    )[
      #set par(first-line-indent: 0em)
      #text(size: 10pt)[
        按 2026 秋季学期「大学物理 B（下）」第 12–15、17–22 章课件（含 MOOC 讲稿）与第 23 章
        期末总结整理。覆盖全部定义、定理、公式、推导主线、物理图像、单位与方向约定、
        课件例题与练习题；第 23 章总结单独提炼为「考前总复习与重点映射」，见总览与附录。
        章节按知识逻辑重排为三编十章，与课件章号对照见每章标题与下表。
      ]
    ]
  ]
  #v(3.6cm)
  #align(center)[
    #text(size: 10.5pt, fill: rgb("#7A8699"))[2026 年 12 月]
    #v(0.4em)
    #text(size: 10pt, fill: rgb("#7A8699"))[整理：wolllf  ·  GitHub：#link("https://github.com/Ariestar")[github.com/Ariestar]]
  ]
]

// ---------- 目录 ----------
#pagebreak()
#[
  #set par(leading: 0.54em, spacing: 0.58em)
  #set text(size: 10pt)
  #outline(title: [目 录], depth: 2, indent: auto)
]

// ---------- 如何使用本笔记 ----------
#pagebreak(weak: true)
#text(size: 19pt, weight: "bold", fill: navy)[如何使用本笔记]
#set par(first-line-indent: 0pt, justify: false)
#v(4pt)
#text(size: 13pt, fill: navy, weight: "bold")[三册分工]
#table(columns: (1.15fr, 1.55fr, 2.6fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 5pt,
  table.header([册子], [解决什么], [怎么用]),
  [*本册 main.pdf*], [知识主线：结论 → 物理意义 → 条件 → 例题 → 易错], [先读章首「核心问题」与速记，再按需读正文；考前用附录速查],
  [*《习题精讲》*], [分章闭卷自测答案 + 课件代表例题全解], [读完一章立刻闭卷做 5 道自测，再对照例题补步骤],
  [*《模拟考题与详解》*], [题型决策表 + 随堂练 + A/B 两卷 + 评分点], [半天路线限时做一卷，按评分点自批],
)

#v(4pt)
#text(size: 13pt, fill: navy, weight: "bold")[四条时间路线]
#sheet([15 分钟], [3 分钟扫第 4 页重点映射表，8 分钟逐章口答「第一反应」，4 分钟查易错清单 #jump("errors")],
[2 小时], [电磁学 45 分钟（第 1–4 章各 10 分钟 + 5 分钟订正），光学 40 分钟（第 5–7 章），近代物理 35 分钟（第 8–10 章）。每章先做自测再回看正文。],
[半天 · 4 小时], [120 分钟限时做《模拟考题》A 卷并按评分点自批，60 分钟回看错题所在章节，60 分钟重做《习题精讲》对应例题与 B 卷选择题。],
[考前 30 分钟], [10 分钟看速记卡 #jump("cards")，10 分钟默写公式速查 #jump("formula")，10 分钟只查成立条件、方向与符号约定 #jump("errors")。])

#v(4pt)
#text(size: 13pt, fill: navy, weight: "bold")[第 23 章 · 考前总复习与重点映射（老师总结原表）]
#text(size: 9.5pt)[第 23 章课件给出各章「基本要求」与一张常用公式表（表 12.2），并明确 B 类考纲范围。下面只列考纲边界与题型；逐条要求、公式表与易错点见附录 #jump("summary")。]
#table(columns: (1.05fr, 2.1fr, 2.0fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 5pt,
  table.header([课件章], [B（下）考纲 / 老师原话要点], [本笔记对应 + 常见题型]),
  [第 12 章 真空磁场], [全部。电流密度与欧姆定律微分式、电动势；B 定义；毕奥–萨伐尔定律与叠加；磁通量与高斯定理；安培环路定理；安培力、洛伦兹力、磁矩与磁力矩、霍尔效应], [第 1 章 · 选择 + 计算],
  [第 13 章 磁介质], [全部。分类与微观机制、磁化强度与磁化电流、H 与介质环路定理、铁磁质], [第 2 章 · 选择为主],
  [第 14 章 电磁感应], [全部。法拉第定律与楞次定律；动生 / 感生电动势；自感、互感；磁场能量], [第 3 章 · 计算必考],
  [第 15 章 电磁场与电磁波], [全部。位移电流、全电流环路定理、麦克斯韦方程组、LC 振荡、电磁波性质与能量], [第 4 章 · 选择 + 小计算],
  [第 17 章 光的干涉], [A 全部；*B：光的时、空相干性不考*。相干条件、光程与光程差、杨氏双缝、薄膜干涉、劈尖、牛顿环、迈克耳孙], [第 5 章 · 计算必考],
  [第 18 章 光的衍射], [A 全部；*B：X 射线的衍射不考*。惠更斯–菲涅耳、单缝半波带法、圆孔与分辨本领、光栅方程 / 缺级 / 光谱], [第 6 章 · 计算必考],
  [第 19 章 光的偏振], [A 全部；*B：波片、偏振光干涉不考*。自然光 / 偏振光、马吕斯定律、布儒斯特定律、双折射、o 光 e 光], [第 7 章 · 选择 + 计算],
  [第 20 章 狭义相对论], [全部。两条假设、洛伦兹变换与速度变换、同时相对性 / 长度收缩 / 时间延缓、质速 / 质能 / 能量–动量关系], [第 8 章 · 计算必考],
  [第 21 章 早期量子论], [全部。黑体辐射两条定律、普朗克能量子；光电效应方程；康普顿偏移公式；里德伯公式与玻尔理论], [第 9 章 · 计算 + 选择],
  [第 22 章 量子力学基础], [A 全部；*B 只考到一维无限深势阱为止*（势垒 / 隧道效应、谐振子不考）。物质波、不确定关系、波函数与统计解释、薛定谔方程、势阱], [第 10 章 · 计算 + 选择],
  [第 23 章 原子固体], [A 全部；*B 不考*], [未展开，仅本页映射],
)

#v(2pt)
#table(columns: (1fr, 1fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 5pt,
  table.header([课件所附考试形式（2025 年通知，供题型参考）], [给分比例（通知原文）]),
  [闭卷笔试，120 分钟。一、选择题 15 道，共 45 分（每题 3 分）；二、计算题 4 道，共 55 分。],
  [期末 60%（含期中 15%）+ 考勤 10% + 作业 15% + 期中 15%；以任课老师本学期通知为准。],
)

#v(4pt)
#text(size: 13pt, fill: navy, weight: "bold")[页码索引　蓝色页码可跳转]
#table(columns: (1.35fr, .62fr, .62fr, 2.75fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 4.5pt,
  table.header([章], [章首], [速记], [《习题精讲》/《模拟卷》]),
  [1 真空中的恒定磁场（第 12 章）], [#jump("begin1")], [#jump("end1")], [自测 1.1–1.5；例 1.1–1.6；模拟 A 一(1–2)、二(1)],
  [2 磁介质（第 13 章）], [#jump("begin2")], [#jump("end2")], [自测 2.1–2.5；例 2.1–2.4；模拟 B 一(3)],
  [3 电磁感应（第 14 章）], [#jump("begin3")], [#jump("end3")], [自测 3.1–3.5；例 3.1–3.6；模拟 A 二(2)],
  [4 电磁场与电磁波（第 15 章）], [#jump("begin4")], [#jump("end4")], [自测 4.1–4.5；例 4.1–4.4；模拟 B 二(1)],
  [5 光的干涉（第 17 章）], [#jump("begin5")], [#jump("end5")], [自测 5.1–5.5；例 5.1–5.6；模拟 A 二(3)],
  [6 光的衍射（第 18 章）], [#jump("begin6")], [#jump("end6")], [自测 6.1–6.5；例 6.1–6.6；模拟 B 二(2)],
  [7 光的偏振（第 19 章）], [#jump("begin7")], [#jump("end7")], [自测 7.1–7.5；例 7.1–7.5；模拟 A 一(8–9)],
  [8 狭义相对论（第 20 章）], [#jump("begin8")], [#jump("end8")], [自测 8.1–8.5；例 8.1–8.6；模拟 A 二(4)],
  [9 早期量子论（第 21 章）], [#jump("begin9")], [#jump("end9")], [自测 9.1–9.5；例 9.1–9.6；模拟 B 二(3)],
  [10 量子力学基础（第 22 章）], [#jump("begin10")], [#jump("end10")], [自测 10.1–10.5；例 10.1–10.6；模拟 B 二(4)],
  [附录 A 考前总复习与重点映射], [#jump("summary")], [-], [第 23 章基本要求逐条、公式表 12.2、易错点],
  [附录 B 公式速查], [#jump("formula")], [-], [按章默写清单],
  [附录 C 易错清单], [#jump("errors")], [-], [30 条高频错误与纠错动作],
  [附录 D 考前速记卡 / 复习路线], [#jump("cards")], [-], [考前 30 分钟只看这里],
)

#note("约定")[矢量用粗体（$bold(B), bold(E), bold(H)$），大小写与斜体严格区分；$mu_0 = 4 pi times 10^(-7) space "H/m" = 4 pi times 10^(-7) space "N/A"^2$；$h = 6.63 times 10^(-34) space "J" dot "s"$，$planck = h/(2 pi)$。公式后括号内标「条件 / 方向 / 参考系」；标有 #tag("B 不考") 的小节仍写出完整结论供 A 类与理解使用。]

#set par(first-line-indent: (amount: 2em, all: false), justify: true)
#include "ch1.typ"
#include "ch2.typ"
#include "ch3.typ"
#include "ch4.typ"
#include "ch5.typ"
#include "ch6.typ"
#include "ch7.typ"
#include "ch8.typ"
#include "ch9.typ"
#include "ch10.typ"
#include "appendix.typ"
