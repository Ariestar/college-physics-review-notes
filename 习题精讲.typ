// ============================================================
//  大学物理 B（下） 习题精讲（闭卷自测答案 + 课件代表例题）
//  编译：typst compile 习题精讲.typ
// ============================================================
#set document(
  title: "大学物理 B（下） 习题精讲",
  author: "wolllf (https://github.com/Ariestar)",
  keywords: ("大学物理B下", "习题精讲", "课件例题", "自测答案", "Typst"),
)
#set page(
  paper: "a4", margin: (x: 1.85cm, y: 2.05cm), numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(columns: (1fr, auto), align: (left, right), [大学物理 B（下） · 习题精讲], [武汉大学 · 2026 秋])
    v(-0.35em)
    line(length: 100%, stroke: 0.4pt + rgb("#C9D3E0"))
  },
  footer: context {
    set text(size: 8.5pt, fill: rgb("#7A8699"))
    align(center)[#counter(page).display()]
  },
)
#set text(font: ("Times New Roman", "SimSun"), size: 10.5pt, lang: "zh", region: "cn")
#set par(justify: true, leading: 0.69em, spacing: 0.87em, first-line-indent: (amount: 2em, all: false))
#set heading(numbering: (..n) => { let p = n.pos(); if p.len() == 1 { none } else { numbering("1.1", ..p) } })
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

#let anskey(k) = text(fill: blue, weight: "bold")[自测 #k]
#let part1(body) = text(size: 12pt, fill: green, weight: "bold", body)
#let part2(body) = text(size: 12pt, fill: purple, weight: "bold", body)

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(2.4cm)
  #align(center)[
    #text(size: 13pt, fill: blue, font: ("Microsoft YaHei", "SimHei"))[武汉大学 · 大学物理 B（下）]
    #v(1.2em)
    #line(length: 70%, stroke: 1.5pt + navy)
    #v(1.1em)
    #text(size: 28pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[习题精讲]
    #v(0.7em)
    #text(size: 14pt, fill: blue)[分章闭卷自测答案 · 课件代表例题全解]
    #v(1.0em)
    #line(length: 70%, stroke: 1.5pt + navy)
  ]
  #v(1.8cm)
  #align(center)[
    #block(width: 85%, fill: rgb("#F3F6FA"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1.15em, radius: 4pt)[
      #set par(first-line-indent: 0em)
      #text(size: 10pt)[
        与主笔记《大学物理 B（下）期末复习笔记》配套。第一部分给出 10 章共 50 道闭卷自测题的全部答案与要点；
        第二部分按章精讲课件代表例题（共 55 题，全部带「题目」与完整「解」）；第三部分给出第 23 章总结的基本要求 → 题型索引。
        无作业文件，全部依据 11 个课件（含 MOOC 讲稿）与第 23 章总结整理。
      ]
    ]
  ]
  #v(3.5cm)
  #align(center)[
    #text(size: 10.5pt, fill: rgb("#7A8699"))[2026 年 12 月]
    #v(0.4em)
    #text(size: 10pt, fill: rgb("#7A8699"))[整理：wolllf  ·  GitHub：#link("https://github.com/Ariestar")[github.com/Ariestar]]
  ]
]

// ---------- 导航 ----------
#pagebreak()
#text(size: 19pt, weight: "bold", fill: navy)[怎么用这本册子]
#set par(first-line-indent: 0pt, justify: false)
#v(4pt)
#sheet([第一步], [读完主笔记一章，合上书做章末「闭卷自测 1–5」；先写公式与思路，再翻到本册第一部分核对。],
[第二步], [对照本册第二部分同章「课件例题」：每题先看题目自己列方程，再看解；课堂上讲过的例题优先。],
[第三步], [把仍做错的题号记在章末「题型索引」旁，半天复习时去《模拟考题与详解》做对应题型。])
#v(4pt)
#text(size: 13pt, fill: navy, weight: "bold")[页码索引　蓝色页码可跳转]
#table(columns: (1.2fr, .8fr, .8fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 4.5pt,
  table.header([章], [自测答案], [例题精讲]),
  [1 真空中的恒定磁场], [#jump("ans1")], [#jump("ex1")],
  [2 磁介质], [#jump("ans2")], [#jump("ex2")],
  [3 电磁感应], [#jump("ans3")], [#jump("ex3")],
  [4 电磁场与电磁波], [#jump("ans4")], [#jump("ex4")],
  [5 光的干涉], [#jump("ans5")], [#jump("ex5")],
  [6 光的衍射], [#jump("ans6")], [#jump("ex6")],
  [7 光的偏振], [#jump("ans7")], [#jump("ex7")],
  [8 狭义相对论], [#jump("ans8")], [#jump("ex8")],
  [9 早期量子论], [#jump("ans9")], [#jump("ex9")],
  [10 量子力学基础], [#jump("ans10")], [#jump("ex10")],
)

#note("使用约定")[计算题默认用 $h c = 1240 "eV" dot "nm"$、$h = 6.63 times 10^(-34) "J" dot "s"$、$planck = 1.055 times 10^(-34) "J" dot "s"$、$mu_0 = 4 pi times 10^(-7) "N/A"^2$、$e = 1.60 times 10^(-19) "C"$、$m_e = 9.11 times 10^(-31) "kg"$、$m_e c^2 = 0.511 "MeV"$、$c = 3.00 times 10^8 "m/s"$。答案中的页码均指主笔记 main.pdf。]

// ============================================================
//  第一部分 自测答案
// ============================================================
= 第一部分　分章闭卷自测答案与要点

#part1[说明]　题号与主笔记各章「一页速记 · 闭卷自测」一一对应。答案先给结论，再给一句依据；第 5 题是换条件题。

== 第 1 章　真空中的恒定磁场　自测 1.1–1.5 <ans1>

#anskey("1.1")　$R = m v/(q B)$ 与速率成正比；$T = (2 pi m)/(q B)$ 与速率和半径无关。
#linebreak()
依据：由 $q v B = m v^2/R$ 得 $R$；周期 $T = (2 pi R)/v = 2 pi m/(q B)$，式中 $v$ 消去。

#anskey("1.2")　无磁单极子，磁感线无始无终恒闭合，故对任意闭合曲面净通量为零：$∯_S bold(B) dot dif bold(S) = 0$（磁场高斯定理）。
#linebreak()
电场对比：电场线起于正电荷、止于负电荷，$∯ bold(E) dot dif bold(S) = q_"内"/epsilon_0 != 0$。

#anskey("1.3")　$B = (mu_0 I r)/(2 pi R^2)$，即 $B prop r$（线性增大，$r < R$）。
#linebreak()
$r >= R$ 时 $B = mu_0 I/(2 pi r)$，与全部电流集中在轴线上的无限长直导线相同；$r = R$ 处两式连续。

#anskey("1.4")　合力 $bold(F) = 0$（闭合线圈在匀强磁场中 $bold(F) = I bold(L)_("起→终") times bold(B)$，起终点重合）；力矩 $bold(M) = bold(m) times bold(B)$，大小 $M = N I S B sin theta$，$theta$ 为法线 $bold(n)$ 与 $bold(B)$ 的夹角。
#linebreak()
$theta = 0$ 稳定平衡（$bold(m) parallel bold(B)$），$theta = pi$ 不稳定平衡，$theta = pi/2$ 时 $M_max = N I S B$。

#anskey("1.5")　$U_H = (I B)/(n q d)$（$d$ 为厚度），$R_H = 1/(n q)$；$R_H > 0$ 为空穴导电（p 型），$R_H < 0$ 为电子导电（n 型）。
#linebreak()
判型：用 $bold(F) = q bold(v) times bold(B)$ 看载流子向哪一侧偏转，再结合电压极性；测 $n$ 用 $n = I B/(q d U_H)$。

== 第 2 章　磁介质　自测 2.1–2.5 <ans2>

#anskey("2.1")　顺磁质：分子固有磁矩 $bold(p)_m != 0$，无外场时取向混乱相互抵消；加外场后 $bold(p)_m$ 趋向 $bold(B)_0$ 方向，$bold(M) parallel bold(B)_0$，$mu_r > 1$。
#linebreak()
抗磁质：分子固有磁矩矢量和为零；外场中产生感应分子电流（类似楞次定律），其磁矩反抗外场，$bold(M)$ 与 $bold(B)_0$ 反向，$mu_r < 1$。抗磁效应在顺磁质中也存在，只是被顺磁取向效应掩盖。

#anskey("2.2")　因为磁化电流对 $bold(H)$ 的环流贡献恰好被 $bold(M)$ 项抵消：由 $integral.cont bold(M) dot dif bold(l) = sum I_s$ 代入 $integral.cont bold(B) dot dif bold(l) = mu_0 sum (I_c + I_s)$，移项定义 $bold(H) = bold(B)/mu_0 - bold(M)$，得 $integral.cont bold(H) dot dif bold(l) = sum I_c$。
#linebreak()
所以求 $H$ 只需知道传导电流；磁化电流的影响已“藏”在介质磁导率 $mu_r$ 中。

#anskey("2.3")　均匀磁化时介质内部各分子电流相互抵消，磁化电流只出现在介质表面，面密度 $j_s = M$（侧面，沿表面与 $bold(M) times bold(n)$ 方向一致）。
#linebreak()
非均匀磁化时内部和表面都有磁化电流。

#anskey("2.4")　$B_s$：回线右上端（磁化饱和）对应的磁感应强度；$B_r$：$H = 0$ 时回线与纵轴交点（剩磁）；$H_c$：$B = 0$ 时回线与横轴交点（矫顽力）。
#linebreak()
软磁：$H_c$ 小、回线窄、易充退磁（硅钢、坡莫合金做变压器铁芯）；硬磁：$H_c$ 大、剩磁大（碳钢、钕铁硼做永磁体）；矩磁：回线近矩形，两剩磁态可控翻转（存储元件）。

#anskey("2.5")　铁磁性消失，变成顺磁质；$mu_r$ 降为接近 1 的常数，磁滞回线消失。居里点 $T_C$：铁约 $1043 "K"$，钴约 $1394 "K"$，镍约 $631 "K"$。
#linebreak()
原因：温度升高使热运动破坏磁畴内电子自旋的有序排列，自发磁化消失。

== 第 3 章　电磁感应　自测 3.1–3.5 <ans3>

#anskey("3.1")　负号表示感应电动势的方向（相对所设回路正绕向）总是#strong[反抗磁通量的变化]；这正是楞次定律的数学表达，本质是能量守恒。
#linebreak()
求方向：先定回路绕向与法线 $bold(n)$（右手螺旋），算出 $dif Phi/dif t$ 的正负，再得 $cal(E)_i$ 正负；实际电流方向由 $I_i = cal(E)_i/R$ 定。

#anskey("3.2")　感应电量 $q_i = integral I_i dif t = -(Psi_2 - Psi_1)/R = (Psi_1 - Psi_2)/R$。
#linebreak()
只与回路总电阻 $R$ 和始末磁链 $Psi_1, Psi_2$（即始末磁通与匝数）有关；与磁通变化的快慢（电动势大小）、变化过程的具体路径无关。

#anskey("3.3")　虚构扇形回路 $O b O'$：$dif t$ 内棒扫过面积 $dif S = 1/2 L^2 dif theta$，磁通变化 $dif Phi = B dif S$，回路总电动势 $cal(E) = |dif Phi/dif t| = 1/2 B omega L^2$；回路中只有转棒切割磁感线（$O$ 到棒的无贡献），故 $O b$ 上电动势即 $1/2 B omega L^2$。
#linebreak()
方向：棒内正电荷受 $bold(v) times bold(B)$ 方向，由 $O$ 指向 $b$ 时 $b$ 端电势高。

#anskey("3.4")　因为感生电场 $bold(E)_B$ 的场线是以轴为心的同心圆，处处沿切向；半径方向与 $bold(E)_B$ 处处垂直，$bold(E)_B dot dif bold(l) = 0$，故 $cal(E) = integral bold(E)_B dot dif bold(l) = 0$。
#linebreak()
注意：棒上各点 $E_B != 0$，只是它们与棒垂直；换成不沿半径的弦（距圆心 $h$）电动势为 $1/2 l h dif B/dif t$。

#anskey("3.5")　$L = mu n^2 V = mu N^2 S/l = mu_0 mu_r n^2 S l$；磁能密度 $w_m = B^2/(2 mu) = 1/2 mu H^2 = 1/2 B H$（线性各向同性介质）。
#linebreak()
总磁能 $W_m = 1/2 L I^2 = integral_V w_m dif V$；$w_m$ 中 $B$ 是该点总磁感应强度。

== 第 4 章　电磁场与电磁波　自测 4.1–4.5 <ans4>

#anskey("4.1")　相同：都以相同规律激发磁场（全电流安培环路定理中地位相同）；都能量纲上是电流。
#linebreak()
不同：① 来源：传导电流是电荷定向移动，位移电流是电场（电位移）随时间变化；② 存在空间：传导电流只能在导体中，位移电流可在导体、绝缘体、真空中；③ 热效应：传导电流产生焦耳热，位移电流不产生；④ 位移电流本质是变化的电场，不是电荷运动。

#anskey("4.2")　$r > R$ 时环路包围的位移电流总量为 $I_D = j_D pi R^2$（与 $r$ 无关，因电场只存在于极板间 $r < R$）；由 $H dot 2 pi r = j_D pi R^2$ 得 $H = (j_D R^2)/(2 r) prop 1/r$，$B = mu_0 H$ 同样按 $1/r$ 衰减。
#linebreak()
$r < R$ 时 $H = j_D r/2 prop r$；$r = R$ 连续。

#anskey("4.3")　电场环路定理 $rot bold(E) = -(partial bold(B))/(partial t)$（变化的磁场激发涡旋电场）与全电流环路定理 $rot bold(H) = bold(j)_c + (partial bold(D))/(partial t)$（变化的电场 / 位移电流激发磁场）。
#linebreak()
另外两个高斯定理说明电荷是电场的源、磁场无源；四个方程合起来说明电场与磁场相互激发形成电磁波。

#anskey("4.4")　$bold(E) perp bold(u)$，$bold(H) perp bold(u)$，$bold(E) perp bold(H)$；$bold(E) times bold(H)$ 沿传播方向 $bold(u)$；三者成右手直角坐标；$bold(E)$ 与 $bold(H)$ 同频率、同相位；振幅比 $E_0/H_0 = sqrt(mu/epsilon)$（真空 $E_0 = c B_0$）。
#linebreak()
波速 $u = 1/sqrt(epsilon mu)$，真空 $c = 1/sqrt(epsilon_0 mu_0)$。

#anskey("4.5")　$I = overline(S) = 1/2 E_0 H_0 = 1/2 sqrt(epsilon_0/mu_0) E_0^2 = 1/2 epsilon_0 c E_0^2$；完全吸收表面辐射压 $p = I/c$（完全反射 $2I/c$）。
#linebreak()
数量级校核：$I = 1/2 times 8.85 times 10^(-12) times 3.00 times 10^8 E_0^2 = 1.33 times 10^(-3) E_0^2$（$E_0$ 单位 V/m，$I$ 单位 W/m²）。

== 第 5 章　光的干涉　自测 5.1–5.5 <ans5>

#anskey("5.1")　相干条件：频率相同、振动方向相同（有平行分量）、相位差恒定。
#linebreak()
两个独立灯泡：不同原子自发辐射的波列初相位随机、间断（约 $10^(-8) "s"$），两束光的相位差瞬息万变，不满足相位差恒定条件，故看不到稳定干涉条纹。

#anskey("5.2")　$Delta x = D lambda/d = (1.0 times 600 times 10^(-9)))/(0.2 times 10^(-3))) = 3.0 times 10^(-3) "m" = 3.0 "mm"$。
#linebreak()
第 $k$ 级明纹 $x_k = k Delta x$；浸入介质 $lambda' = lambda/n$，间距变为 $Delta x/n$。

#anskey("5.3")　暗纹。空气劈尖：上界面玻璃→空气（光密到光疏）反射无半波损失，下界面空气→玻璃（光疏到光密）反射有半波损失，恰一次，故 $delta' = lambda/2$；棱边 $e = 0$ 处 $delta = lambda/2$，满足暗纹条件 $k = 0$ 的暗纹。
#linebreak()
所以劈尖条纹从棱边暗纹 $k = 0$ 开始数；相邻暗纹厚度差 $lambda/(2 n_2)$。

#anskey("5.4")　$r_"暗" = sqrt(k R lambda)$，故 $r_4/r_1 = sqrt(4/1) = 2$；明环 $r_"明" = sqrt((2k-1)R lambda/2)$，第 $k$ 级明环半径与 $sqrt(2k-1)$ 成正比。
#linebreak()
用 $r_(k+m)^2 - r_k^2 = m R lambda$ 可消去中心接触误差测 $R$。

#anskey("5.5")　$2 Delta d = N lambda$，动镜移动 $lambda/2$ 视场移过 1 条条纹；插入厚 $h$、折射率 $n$ 的薄片，光在臂中往返两次穿过，光程差变化 $2(n - 1) h = N lambda$。
#linebreak()
若动镜移动 $Delta d$，条纹移过 $N = 2 Delta d/lambda$ 条（与 $Delta d$ 成正比）。

== 第 6 章　光的衍射　自测 6.1–6.5 <ans6>

#anskey("6.1")　$k$ 表示单缝处波阵面按半波长分成的#strong[半波带数的一半]：$a sin theta = k lambda$ 时，单缝恰分成 $2k$ 个半波带，相邻半波带对应点子波光程差 $lambda/2$ 两两相消，故该方向为暗纹（$k = 1,2,dots$）。$k$ 即暗纹级数。
#linebreak()
明纹近似条件 $a sin theta = (2k+1)lambda/2$ 对应 $2k+1$ 个半波带（剩一个未抵消）。

#anskey("6.2")　中央明纹宽度 $d = 2 f lambda/a$（两侧第一暗纹间距），角宽度 $2 lambda/a$。$a$ 越小、$lambda$ 越长，中央明纹越宽；其他明纹宽 $f lambda/a$，是中央明纹的一半。
#linebreak()
缝宽减少一半 → 中央明纹宽一倍；波长增大 → 各级衍射角变大。

#anskey("6.3")　$D$ 增大 → $theta_1 = 1.22 lambda/D$ 减小，爱里斑变小（直径 $2.44 f lambda/D$）；最小分辨角 $theta_0 = 1.22 lambda/D$ 减小，分辨本领 $R = 1/theta_0 = D/(1.22 lambda)$ 提高。
#linebreak()
提高分辨途径：增大孔径 $D$、减小波长 $lambda$。

#anskey("6.4")　$d = 2.0 mu "m"$，$a = 0.5 mu "m"$ → $d/a = 4$。缺级条件 $d sin theta = k lambda$ 与 $a sin theta = k' lambda$ 同方向，得 $k = (d/a) k' = 4 k'$，即 $k = +-4, +-8, dots$ 缺级（$k' = +-1, +-2, dots$）。
#linebreak()
$k_max < d/lambda = 2.0/0.5 = 4$，故 $k_max = 3$（$k = +-4$ 本已达 $sin theta > 1$ 或恰缺级）；实际可见 $k = 0, +-1, +-2, +-3$ 共 7 条。

#anskey("6.5")　由 $d sin theta = k lambda$，$sin theta <= 1$ 得 $k <= d/lambda$；取满足 $k < d/lambda$ 的最大整数 $k_max$（严格 $sin theta < 1$；若恰等号要具体判断）。可见谱线总数 = 正负级 $2 k_max + 1$ 减去缺级（$k = (d/a) k'$ 中落在 $1~k_max$ 内的个数乘 2）。
#linebreak()
若含中央 $k = 0$ 不漏；双波长重合 / 缺级要单独扣。

== 第 7 章　光的偏振　自测 7.1–7.5 <ans7>

#anskey("7.1")　自然光：横截面内各方向振动概率均等、时间平均强度相等、各方向无固定相位关系（可分解为两束强度各半、振动垂直、互不相干的线偏振光）；线偏振光：光矢量只沿一个确定方向振动；部分偏振光：某方向振动占优势，各方向无固定相位关系；圆偏振光：光矢量端点在横截面画圆（两束振幅相等、相位差 $pi/2$ 的垂直线偏振光合成），强度恒定。
#linebreak()
部分偏振光用偏振度 $P = (I_max - I_min)/(I_max + I_min)$ 描述；自然光 $P = 0$，线偏振光 $P = 1$。

#anskey("7.2")　自然光过第一偏振片后强度 $I_1 = I_0/2$，为线偏振光；过第二偏振片（夹角 $30 degree$）由马吕斯定律：
$ I = I_1 cos^2 30 degree = (I_0)/2 times 3/4 = 3/8 I_0. $

#anskey("7.3")　布儒斯特角入射：反射光为#strong[完全线偏振光]，光振动#strong[垂直于入射面]；折射光为#strong[部分偏振光]，平行入射面振动占优势；反射光与折射光传播方向互相垂直（$i_b + r = 90 degree$）。$tan i_b = n_2/n_1$。

#anskey("7.4")　方解石 $n_o = 1.658 > n_e = 1.486$，故 $v_e = c/n_e > v_o = c/n_o$，#strong[e 光速度大]；$n_e < n_o$ 的晶体称#strong[负晶体]（方解石）；石英 $n_e > n_o$ 为正晶体。
#linebreak()
振动方向：o 光垂直于主平面，e 光平行于主平面（主截面内入射时 o 垂直主截面、e 在主截面内）。

#anskey("7.5")　入射光振动方向与波片光轴夹角为 $alpha$。$lambda/2$ 波片使 o、e 光相位差为 $pi$ 的奇数倍，出射仍为线偏振光，振动方向绕光轴转过 $2 alpha$（向光轴另一侧镜像）；$lambda/4$ 波片（$alpha = 45 degree$）则出射圆偏振光。
#linebreak()
$alpha = 0$ 或 $90 degree$ 时线偏振方向不变。

== 第 8 章　狭义相对论　自测 8.1–8.5 <ans8>

#anskey("8.1")　两条基本原理：① 相对性原理：物理定律在所有惯性系中形式相同，所有惯性系等价；② 光速不变原理：真空中光速 $c$ 与光源、观察者运动无关。
#linebreak()
矛盾：伽利略速度变换给 $u' = c +- v$，不同惯性系中光速不同；光速不变要求放弃绝对时空观与伽利略变换，改用洛伦兹变换。

#anskey("8.2")　$gamma = 1/sqrt(1 - 0.6^2) = 1.25$。
$ Delta t' = gamma(Delta t - (v Delta x)/c^2) = 1.25 times (0 - (0.6c times 1000)/c^2) = -1.25 times (600)/(3.0 times 10^8) = -2.5 times 10^(-6) "s" $。
大小 $2.5 mu "s"$，负号表示在 $S'$ 中事件 2（$+x$ 处）反而先发生——$S$ 中异地同时的两事件在 $S'$ 中不同时。

#anskey("8.3")　$gamma = 1/sqrt(1 - 0.6^2) = 1.25$；$L = L_0/gamma = 10/1.25 = 8.0 "m"$（沿运动方向收缩）；垂直运动方向尺寸不变。
#linebreak()
火箭上的观察者测得地面标志物（相对火箭运动）同样收缩，双方对称。

#anskey("8.4")　$gamma = 1/sqrt(1 - 0.99^2) = 7.09$；$tau = gamma tau_0 approx 7.09 times 2.2 mu "s" = 15.6 mu "s"$；距离 $d = v tau approx 0.99 times 3.0 times 10^8 times 15.6 times 10^(-6) approx 4.6 times 10^3 "m" = 4.6 "km"$。
#linebreak()
μ 子系中：大气层厚度收缩为 $h_0/gamma$，而 μ 子固有寿命内可飞 $v tau_0 approx 0.65 "km" > h_0/7.09$。

#anskey("8.5")　动能等于静能：$E_k = (gamma - 1) m_0 c^2 = m_0 c^2$ → $gamma = 2$ → $1 - v^2/c^2 = 1/4$ → $v = (sqrt(3))/2 c approx 0.866 c$。
#linebreak()
总能量 $E = gamma m_0 c^2 = 2 times 0.511 = 1.022 "MeV"$；由 $E^2 = p^2 c^2 + m_0^2 c^4$ 得 $p = sqrt(3) m_0 c = sqrt(3) times 0.511 "MeV"/c approx 0.885 "MeV"/c = 4.72 times 10^(-22) "kg" dot "m/s"$。

== 第 9 章　早期量子论　自测 9.1–9.5 <ans9>

#anskey("9.1")　① 斯特藩–玻尔兹曼定律：$E_B(T) = sigma T^4$，$sigma = 5.67 times 10^(-8) "W" dot "m"^(-2) dot "K"^(-4)$，总辐出度随 $T^4$ 急剧增大；② 维恩位移定律：$lambda_m T = b$，$b = 2.898 times 10^(-3) "m" dot "K"$，温度升高峰值波长向短波移动。
#linebreak()
经典困难：维恩公式只符合短波、瑞利–金斯公式只符合长波且在 $lambda -> 0$ 时 $e -> oo$（紫外灾难），需普朗克能量子假设 $epsilon = h nu$。

#anskey("9.2")　$T = b/lambda_m = (2.898 times 10^(-3)))/(500 times 10^(-9))) approx 5.80 times 10^3 "K"$；$E_B = sigma T^4 approx 5.67 times 10^(-8) times (5.80 times 10^3)^4 approx 6.4 times 10^7 "W/m"^2$。

#anskey("9.3")　$h nu = h c/lambda = 1240/300 "eV" = 4.13 "eV"$；$E_k = h nu - A = 4.13 - 2.0 = 2.13 "eV"$；$U_a = E_k/e = 2.13 "V"$（$E_k = 3.41 times 10^(-19) "J"$）。
#linebreak()
检查红限：$lambda_0 = h c/A = 1240/2.0 = 620 "nm"$，$lambda = 300 "nm" < 620 "nm"$，能发生光电效应。

#anskey("9.4")　$phi = 90 degree$：$Delta lambda = lambda_c(1 - cos 90 degree) = lambda_c = 0.00243 "nm"$；$lambda' = lambda_0 + Delta lambda = 0.01243 "nm"$。
#linebreak()
反冲电子动能 $E_k = h c/lambda_0 - h c/lambda' = 1240/0.01 - 1240/0.01243 = 124000 - 99759 = 24241 "eV" approx 24.2 "keV"$（入射光子能量 $124 "keV"$，电子带走约 $19.5%$）。

#anskey("9.5")　$n = 4$ 向低能级跃迁：$4 -> 3, 4 -> 2, 4 -> 1, 3 -> 2, 3 -> 1, 2 -> 1$，共 6 条谱线。
#linebreak()
波长最短对应能级差最大：$4 -> 1$，$1/lambda = R_H(1 - 1/16) = (15/16) R_H$ → $lambda = 16/(15 R_H) = 97.2 "nm"$，属莱曼系（紫外）。

== 第 10 章　量子力学基础　自测 10.1–10.5 <ans10>

#anskey("10.1")　$E = h nu$，$p = h/lambda$（$E, p$ 为相对论总能量与动量）。电子经 $U = 100 "V"$：非相对论 $lambda = 1.226/sqrt(100) "nm" = 0.123 "nm"$。
#linebreak()
$E_k = 100 "eV" << m_e c^2 = 511 "keV"$，非相对论成立；$lambda$ 与原子间距 $~0.1 "nm"$ 同量级，可被晶体衍射。

#anskey("10.2")　$Delta x Delta p_x >= planck/2$：位置与动量不能同时具有确定值；$Delta x$ 越小 $Delta p_x$ 越大。本质是波粒二象性，不是仪器误差。
#linebreak()
原子中电子 $Delta x ~ 10^(-10) "m"$ → $Delta v_x >= planck/(2 m_e Delta x) ~ 5.8 times 10^5 "m/s"$，与原子的电子速率 $~2 times 10^6 "m/s"$ 同量级，故“确定轨道”无意义。

#anskey("10.3")　标准条件：连续、单值、有限（平方可积）；归一化条件：$integral.vol |Psi|^2 dif V = 1$（全空间发现粒子概率为 100%）。
#linebreak()
归一化后整体相位因子不影响概率；$C Psi$ 与 $Psi$（归一化前）描述同一概率分布。

#anskey("10.4")　$E_n = n^2 h^2/(8 m a^2) prop n^2/a^2$。
#linebreak()
$n = 1$：$|psi_1|^2 = (2/a) sin^2(pi x/a)$ 最大在 $x = a/2$；$n = 2$：最大在 $x = a/4$ 与 $3a/4$，在 $x = a/2$ 处为零（节点）。$n$ 大时概率分布趋于均匀。

#anskey("10.5")　$E_n = (n + 1/2) h nu$，$n = 0,1,2,dots$；能级等间距 $Delta E = h nu$；基态零点能 $E_0 = 1/2 h nu$（$= 1/2 planck omega$）。
#linebreak()
与普朗克能量子假设 $epsilon = h nu$ 一致；零点能是波动性 / 不确定关系的体现，不能为零。

// ============================================================
//  第二部分 课件代表例题精讲
// ============================================================
= 第二部分　课件代表例题精讲

#part2[说明]　按章精选课件例题（含课件推导 / 应用例）共 55 题，全部带「题目」与完整「解」。课上讲过的题优先，标「课件例」的对应课件编号。

== 第 1 章　真空中的恒定磁场　例 1.1–1.6 <ex1>

#example("例 1.1　有限长 / 无限长直导线的磁场（课件应用例）")[
  #strong[题目]：一长为 $L$ 的直导线通电流 $I$，场点 $P$ 到导线所在直线的垂直距离为 $a$，$P$ 与导线两端连线与导线电流方向的夹角分别为 $theta_1$（起始端）与 $theta_2$（终止端）。求 $P$ 点磁感应强度；并写出无限长与半无限长的结果。

  #strong[解]：取电流元 $I dif x$，由毕奥–萨伐尔定律 $dif B = (mu_0 I)/(4 pi) dot (dif x sin theta)/r^2$。以 $P$ 到直线的垂足为原点，令 $x = a cot theta$，$r = a 1/sin theta$，$dif x = -a 1/sin^2 theta dif theta$（$theta$ 由起始端到终止端变化），代入得
  $ B = (mu_0 I)/(4 pi a) integral_(theta_1)^(theta_2) sin theta dif theta = (mu_0 I)/(4 pi a)(cos theta_1 - cos theta_2). $
  方向由 $dif bold(l) times hat(bold(r))$ 右手螺旋（对图中电流沿 $+x$、$P$ 在导线上方，垂直纸面向外）。
  当 $L -> oo$（$theta_1 -> pi$，$theta_2 -> 0$）：$B = mu_0 I/(2 pi a)$；半无限长（$theta_1 = pi/2$ 或 $theta_2 = pi/2$）：$B = mu_0 I/(4 pi a)$；$P$ 在延长线上 $theta_1 = theta_2$ → $B = 0$。
]

#example("例 1.2　旋转带电圆盘盘心磁场（课件例）")[
  #strong[题目]：半径 $R$ 的均匀带电薄圆盘，面电荷密度 $sigma > 0$，绕垂直盘面过盘心的轴以角速度 $omega$ 转动。求盘心磁感应强度。

  #strong[解]：取半径 $r$、宽 $dif r$ 的圆环，电荷 $dif q = sigma 2 pi r dif r$，转动周期 $T = 2 pi/omega$，等效圆电流
  $ dif I = (dif q)/T = sigma omega r dif r, quad dif B = (mu_0 dif I)/(2 r) = 1/2 mu_0 sigma omega dif r. $
  各圆环在盘心磁场方向相同（沿转轴，由 $omega$ 右手螺旋定），积分
  $ B = integral_0^R 1/2 mu_0 sigma omega dif r = 1/2 mu_0 sigma omega R. $
  另法：取面元 $dif S = r dif r dif theta$ 得同样的 $dif I$，对 $theta$ 积分 $2 pi$，结果一致。
]

#example("例 1.3　组合载流导线的叠加（课件例）")[
  #strong[题目]：导线由直导线 $a b$、圆心角 $120 degree$ 的圆弧 $b c$（半径 $R$）和直导线 $c d$ 串联，电流 $I$。$a b$、$c d$ 所在直线均过圆心 $O$。求 $O$ 处 $B$。

  #strong[解]：$a b$、$c d$ 两段：$O$ 在其延长线上，$dif bold(l) times hat(bold(r)) = 0$，贡献 0。
  圆弧 $b c$：$phi = 2 pi/3$，在圆心 $B_(b c) = (mu_0 I phi)/(4 pi R) = (mu_0 I)/(6 R)$，方向由圆弧电流绕向用右手螺旋判断（垂直纸面）。
  总 $B_O = mu_0 I/(6 R)$，垂直纸面，方向同圆弧电流。
]

#example("例 1.4　无限长均匀载流圆柱体的磁场（课件例）")[
  #strong[题目]：半径 $R$ 的无限长圆柱导体，电流 $I$ 均匀分布。求导体内外 $B(r)$。

  #strong[解]：取同心圆为安培环路，绕向与电流成右手螺旋。
  $r < R$：$I_"内" = I r^2/R^2$ → $B dot 2 pi r = mu_0 I r^2/R^2$ → $B = (mu_0 I r)/(2 pi R^2)$；
  $r >= R$：$I_"内" = I$ → $B = (mu_0 I)/(2 pi r)$。
  内部 $B prop r$（$r = R$ 达最大 $mu_0 I/(2 pi R)$），外部按 $1/r$ 衰减；方向切向，右手螺旋。
]

#example("例 1.5　半圆形导线在均匀磁场中的安培力（课件例）")[
  #strong[题目]：半径 $R$、电流 $I$ 的半圆形刚性导线 $M N$ 置于与其平面垂直的匀强磁场 $B$ 中（指向纸内），求磁力。

  #strong[解]：等效直导线：从 $M$ 到 $N$ 的矢量长 $2 R$，$F = I (2 R) B = 2 I R B$，方向由 $I bold(L)_("M→N") times bold(B)$ 定（垂直于直径 $M N$，沿纸面横向）。
  积分验证：取 $dif bold(l) = R dif alpha$，$dif F = I B R dif alpha$；沿直径分量 $dif F cos alpha$ 对称抵消，垂直分量 $dif F sin alpha$ 积分为 $I B R integral_0^pi sin alpha dif alpha = 2 I R B$。
]

#example("例 1.6　霍尔效应测载流子浓度与判别类型（课件例）")[
  #strong[题目]：一厚度 $d = 0.10 "mm"$ 的半导体薄片沿 $+x$ 方向（向右）通有电流 $I = 10 "mA"$，置于垂直纸面向里、大小 $B = 0.30 "T"$ 的均匀磁场中。测得薄片上下两侧的横向霍尔电压大小 $U_H = 6.0 "mV"$，且上表面电势高于下表面。求载流子数密度 $n$，并判断该半导体是 n 型还是 p 型。

  #strong[解]：$U_H = (I B)/(n q d)$ → $n = (I B)/(e d U_H) = (10 times 10^(-3) times 0.30)/(1.6 times 10^(-19) times 1.0 times 10^(-4) times 6.0 times 10^(-3)) = 3.1 times 10^22 "m"^(-3)$。
  判型：磁场向里。若载流子为正，$bold(v)$ 向右，$bold(v) times bold(B)$ 向上 → 正电荷偏上，上表面带正电，与实测一致 → $R_H = 1/(n q) > 0$ → #strong[p 型（空穴导电）]。若为电子，电子受洛伦兹力向上偏转并在上表面积累负电荷，上表面应带负电，与实测矛盾。
]

== 第 2 章　磁介质　例 2.1–2.4 <ex2>

#example("例 2.1　两层磁介质同轴圆筒（课件例题）")[
  #strong[题目]：同轴薄导体圆筒半径 $R_1$、$R_2$，通等值反向电流 $I$。筒间 $R_1 < r < R$ 填介质 1（$mu_(r 1)$），$R < r < R_2$ 填介质 2（$mu_(r 2)$）。求两层介质中的 $B, M$ 与介质 1 内表面磁化电流。

  #strong[解]：取半径 $r$ 同心圆（$R_1 < r < R_2$），只数内筒传导电流 $I$：
  $ H = I/(2 pi r) $（两介质相同）。
  介质 1：$B_1 = mu_0 mu_(r 1) H = (mu_0 mu_(r 1) I)/(2 pi r)$，$M_1 = (mu_(r 1) - 1) H = ((mu_(r 1) - 1) I)/(2 pi r)$；
  介质 2：$B_2 = (mu_0 mu_(r 2) I)/(2 pi r)$，$M_2 = ((mu_(r 2) - 1) I)/(2 pi r)$。
  介质 1 内表面：$bold(n) = -bold(e)_r$，$bold(j)_s = bold(M)_1 times bold(n) = M_1 bold(e)_z$，$j_s(R_1) = ((mu_(r 1) - 1) I)/(2 pi R_1)$，方向#strong[与芯线电流同向]（顺磁质）。
]

#example("例 2.2　填满介质的螺绕环")[
  #strong[题目]：总匝数 $N$、平均半径 $R$ 的细螺绕环内充满相对磁导率 $mu_r$ 的介质，电流 $I$。求 $H, B, M$ 与表面磁化电流。

  #strong[解]：取环内同心圆，只数传导电流 $N I$：
  $ H dot 2 pi R = N I arrow.r H = (N I)/(2 pi R) = n I, quad B = mu_0 mu_r n I, quad M = (mu_r - 1) n I. $
  均匀磁化，磁化电流只在表面：$j_s = M = (mu_r - 1) n I$，总磁化电流 $I_s = j_s dot 2 pi R = (mu_r - 1) N I$。
  验证：$B = mu_0 n (I + I_s/(2 pi R)) = mu_0 n(I + (mu_r - 1)I) = mu_0 mu_r n I$。
]

#example("例 2.3　均匀磁化圆柱的磁化电流与附加磁场（课件 §8–9）")[
  #strong[题目]：长圆柱形磁介质沿轴向均匀磁化，磁化强度 $M$（轴向）。求表面磁化电流面密度、总磁化电流，并求附加磁场 $B'$。

  #strong[解]：侧面 $bold(n)$ 沿径向，$bold(j)_s = bold(M) times bold(n)$ 沿圆周，$j_s = M$；总磁化电流 $I_s = j_s dot 2 pi R = 2 pi R M$，构成单位长度安匝数 $j_s$ 的螺线管。
  附加磁场 $B' = mu_0 j_s = mu_0 M$（轴向），故介质内 $B = B_0 + mu_0 M$，正是 $bold(B) = mu_0(bold(H) + bold(M))$ 的由来。
]

#example("例 2.4　磁滞回线读数与材料选择（课件 §21–22）")[
  #strong[题目]：某铁磁质磁滞回线测得饱和磁感应强度 $B_s = 1.6 "T"$（对应 $H_s = 4 times 10^5 "A/m"$），$H = 0$ 时 $B = 1.1 "T"$，$B = 0$ 时 $H = -1.2 times 10^3 "A/m"$。指出 $B_s, B_r, H_c$，并判断适合做变压器铁芯还是永磁体。

  #strong[解]：$B_s = 1.6 "T"$（饱和），$B_r = 1.1 "T"$（剩磁），$H_c = 1.2 times 10^3 "A/m"$（矫顽力，取绝对值）。
  判断：$H_c$ 较小、回线窄、易充退磁 → 属#strong[软磁材料]，适合变压器 / 电机铁芯（要求反复磁化损耗小）；永磁体需 $H_c$ 大、剩磁大（硬磁）。若回线接近矩形且 $B_r approx B_s$，则为矩磁材料（存储元件）。
]

== 第 3 章　电磁感应　例 3.1–3.6 <ex3>

#example("例 3.1　旋转正方形线圈的感应电动势、电流与电量（课件例 12）")[
  #strong[题目]：匝数 $N$、边长 $a$、总电阻 $R$ 的正方形线圈在均匀磁场 $B$ 中绕垂直于 $B$ 的中心轴以 $omega$ 转动；$t = 0$ 时法线 $bold(n)$ 与 $bold(B)$ 反向。求 $cal(E)_i(t)$、$I_i(t)$ 及 $t_1 -> t_2$ 的感应电量 $q_i$。

  #strong[解]：磁链 $Psi = N B a^2 cos(omega t + pi) = -N B a^2 cos omega t$；
  $ cal(E)_i = -(dif Psi)/(dif t) = -N B a^2 omega sin omega t, quad I_i = (cal(E)_i)/R = -(N B a^2 omega sin omega t)/R; $
  $ q_i = integral_(t_1)^(t_2) I_i dif t = (Psi_1 - Psi_2)/R = (N B a^2)/R (cos omega t_1 - cos omega t_2). $
  $cal(E)_i$ 最大 $N B a^2 omega$（线圈平面平行 $B$ 时），$q_i$ 只取决于始末磁链。
]

#example("例 3.2　旋转导体棒的动生电动势（课件例 5）")[
  #strong[题目]：长 $L$ 导体棒 $O b$ 在匀强磁场 $B$ 中绕 $O$ 以 $omega$ 在垂直 $B$ 的平面内转动。求 $O b$ 上动生电动势。

  #strong[解]：积分法：距 $O$ 为 $x$ 处 $dif x$，$v = omega x$，$bold(v) times bold(B)$ 沿棒，$dif cal(E) = B omega x dif x$：
  $ cal(E) = integral_0^L B omega x dif x = 1/2 B omega L^2. $
  方向：由 $bold(v) times bold(B)$ 沿棒由 $O$ 到 $b$ 时 $b$ 端电势高。
  回路法：扇形面积 $dif S = 1/2 L^2 omega dif t$，$cal(E) = B dif S/dif t = 1/2 B omega L^2$。
]

#example("例 3.3　导轨上导体棒滑动（课件例 2 的导轨模型）")[
  #strong[题目]：两平行光滑金属导轨相距 $l$，置于垂直导轨平面的匀强磁场 $B$ 中，左端接电阻 $R$（导轨与金属棒电阻不计，回路总电阻为 $R$）。一根金属棒垂直导轨放置并以恒定速度 $v$ 向右滑动。求：(1) 感应电动势 $cal(E)$ 与电流 $I$；(2) 棒所受安培力 $F_A$ 与维持匀速所需外力的功率；(3) 电阻消耗的电功率。

  #strong[解]：$cal(E) = B l v$，$I = (B l v)/R$，方向使感应电流磁场反抗磁通增加；安培力 $F_A = I l B = (B^2 l^2 v)/R$，与 $v$ 反向；外力 $F = F_A$，功率
  $ P_"外" = F v = (B^2 l^2 v^2)/R = (cal(E)^2)/R = P_"电" $。能量守恒验证通过。
]

#example("例 3.4　圆柱匀磁场中弦上直棒的感生电动势（课件例 8 应用）")[
  #strong[题目]：半径 $R$ 的圆柱空间内均匀磁场 $bold(B)$ 向里，$dif B/dif t > 0$ 为常量。长 $l$ 的导体棒 $a b$ 沿弦放置，距圆心 $h$。求 $cal(E)_(a b)$ 大小与方向。

  #strong[解]：连 $O a, O b$ 成三角形，面积 $S = 1/2 l h$；$O a, O b$ 沿半径，$cal(E)_(O a) = cal(E)_(O b) = 0$。
  $ |cal(E)_(a b)| = (dif)/(dif t)(1/2 l h B) = 1/2 l h (dif B)/(dif t). $
  方向：$B$ 向里增大 → 感应电场逆时针；在棒的右侧位置，逆时针沿棒向上（$a -> b$），$b$ 端电势高。
  若 $h = 0$（棒沿半径）→ $cal(E) = 0$。
]

#example("例 3.5　螺线管与螺绕环的自感（课件例 12–13）")[
  #strong[题目]：(1) 长 $l$、截面积 $S$、总匝数 $N$ 的密绕螺线管（介质 $mu$），求 $L$；(2) 总匝数 $N$、截面积 $S$、平均半径 $R$ 的细螺绕环（介质 $mu$），求 $L$。

  #strong[解]：(1) $n = N/l$，$B = mu n I = mu (N I)/l$，$Phi = B S$，$Psi = N Phi = (mu N^2 S)/l I$，
  $ L = Psi/I = (mu N^2 S)/l = mu n^2 S l = mu n^2 V. $
  (2) 环内 $B = (mu N I)/(2 pi R)$，$Psi = N B S = (mu N^2 S)/(2 pi R) I$，
  $ L = (mu N^2 S)/(2 pi R) = (mu N^2 S)/l quad (l = 2 pi R). $
]

#example("例 3.6　同轴电缆单位长度磁能与自感（课件例 17）")[
  #strong[题目]：同轴电缆内筒半径 $R_1$、外筒半径 $R_2$，通等值反向电流 $I$，筒间真空。求单位长度磁能与单位长度自感。

  #strong[解]：$R_1 < r < R_2$：$B = mu_0 I/(2 pi r)$；$w_m = B^2/(2 mu_0) = (mu_0 I^2)/(8 pi^2 r^2)$。
  取长 1、厚 $dif r$ 圆筒体积 $2 pi r dif r$：
  $ W_m' = integral_(R_1)^(R_2) (mu_0 I^2)/(8 pi^2 r^2) 2 pi r dif r = (mu_0 I^2)/(4 pi) ln(R_2/R_1). $
  由 $W_m' = 1/2 L' I^2$ 得 $L' = (mu_0)/(2 pi) ln(R_2/R_1)$。
]

== 第 4 章　电磁场与电磁波　例 4.1–4.4 <ex4>

#example("例 4.1　圆形平行板电容器极板间磁场（课件例）")[
  #strong[题目]：圆形极板电容器半径 $R$，极板间空气、电场均匀且 $dif E/dif t$ 为常量。求极板间 $r < R$ 与 $r > R$ 的 $B(r)$。

  #strong[解]：极板间只有位移电流 $j_D = epsilon_0 dif E/dif t$。取与极板同轴半径 $r$ 的圆，绕向与 $D$ 成右手螺旋：
  $ r < R: quad B dot 2 pi r = mu_0 epsilon_0 (dif E)/(dif t) pi r^2 arrow.r B = (mu_0 epsilon_0 r)/2 (dif E)/(dif t) = (r)/(2 c^2) (dif E)/(dif t); $
  $ r > R: quad B dot 2 pi r = mu_0 epsilon_0 (dif E)/(dif t) pi R^2 arrow.r B = (mu_0 epsilon_0 R^2)/(2 r) (dif E)/(dif t). $
  方向：充电时 $dif bold(E)/dif t$ 与 $bold(E)$ 同向，由全电流右手螺旋定；放电时反向。$r = R$ 连续。
]

#example("例 4.2　麦克斯韦方程组与真空波动方程（课件 §17–21）")[
  #strong[题目]：写出麦克斯韦方程组的积分形式与微分形式；由此导出真空中无源空间的波动方程并求波速。

  #strong[解]：积分形式：
  $ ∯ bold(D) dot dif bold(S) = integral rho dif V; quad integral.cont bold(E) dot dif bold(l) = -integral (partial bold(B))/(partial t) dot dif bold(S); quad ∯ bold(B) dot dif bold(S) = 0; quad integral.cont bold(H) dot dif bold(l) = integral (bold(j)_c + (partial bold(D))/(partial t)) dot dif bold(S). $
  用高斯公式、斯托克斯公式得微分形式：
  $ dv bold(D) = rho, quad rot bold(E) = -(partial bold(B))/(partial t), quad dv bold(B) = 0, quad rot bold(H) = bold(j)_c + (partial bold(D))/(partial t). $
  真空无源（$rho = 0, bold(j)_c = 0$，$bold(D) = epsilon_0 bold(E)$，$bold(B) = mu_0 bold(H)$）：
  $ rot bold(E) = -(partial bold(B))/(partial t), quad rot bold(B) = mu_0 epsilon_0 (partial bold(E))/(partial t). $
  对第一式取旋度并利用 $rot(rot bold(A)) = grad(dv bold(A)) - nabla^2 bold(A)$ 与 $dv bold(E) = 0$：
  $ nabla^2 bold(E) = epsilon_0 mu_0 (partial^2 bold(E))/(partial t^2) arrow.r u = 1/sqrt(epsilon_0 mu_0) = 3.00 times 10^8 "m/s". $
  $bold(B)$ 满足同型方程。
]

#example("例 4.3　平面电磁波的场量与波强（课件 §34–37 计算）")[
  #strong[题目]：真空中沿 $+x$ 传播的平面波，$bold(E)$ 沿 $y$ 轴，振幅 $E_0 = 100 "V/m"$，频率 $nu = 100 "MHz"$。求：(1) $bold(H)$ 方向与 $H_0$；(2) 波长与周期；(3) 平均能流密度 $I$ 与辐射压（全吸收）。

  #strong[解]：(1) $bold(E) times bold(H) parallel bold(e)_x$，$bold(e)_y times bold(e)_z = bold(e)_x$ → $bold(H)$ 沿 $+z$。
  $ H_0 = E_0 sqrt(epsilon_0/mu_0) = 100/377 = 0.265 "A/m" $。
  (2) $lambda = c/nu = (3.00 times 10^8)/(1.00 times 10^8) = 3.0 "m"$，$T = 1/nu = 1.0 times 10^(-8) "s"$。
  (3) $I = 1/2 E_0 H_0 = 1/2 times 100 times 0.265 = 13.3 "W/m"^2$；$p = I/c = 13.3/(3.00 times 10^8) = 4.4 times 10^(-8) "Pa"$。
  检查：$E_0/H_0 approx 377 Omega$（真空波阻抗）。
]

#example("例 4.4　LC 电磁振荡与能量转换（课件 §24）")[
  #strong[题目]：$L = 1.0 "mH"$、$C = 100 "pF"$ 的理想 LC 回路，初始电容电压 $U_0 = 10 "V"$、电流为零。求：(1) 振荡角频率与周期；(2) 最大电流；(3) 电容电压 $U(t)$ 与电流 $i(t)$。

  #strong[解]：(1) $omega_0 = 1/sqrt(L C) = 1/sqrt(1.0 times 10^(-3) times 100 times 10^(-12))) = 1/sqrt(10^(-13))) = 3.16 times 10^6 "rad/s"$；$T = 2 pi/omega_0 = 1.99 times 10^(-6) "s" approx 2.0 mu "s"$。
  (2) 能量守恒：$1/2 C U_0^2 = 1/2 L I_max^2$ → $I_max = U_0 sqrt(C/L) = 10 sqrt(10^(-10)/10^(-3))) = 10 sqrt(10^(-7))) = 3.16 times 10^(-3) "A"$。
  (3) $U(t) = U_0 cos omega_0 t = 10 cos(3.16 times 10^6 t) "V"$，$i(t) = -I_max sin omega_0 t = -3.16 sin(3.16 times 10^6 t) "mA"$（$i = -C dif U/dif t$）。
  电场能量与磁场能量以 $2 omega_0$ 频率相互转换，总能量守恒（理想无辐射）。
]

== 第 5 章　光的干涉　例 5.1–5.6 <ex5>

#example("例 5.1　杨氏双缝一缝盖薄膜（课件例 1）")[
  #strong[题目]：杨氏双缝实验中，缝光源 $S_0$ 位于双缝 $S_1$、$S_2$ 的中垂线上。在 $S_1$ 后覆盖一块折射率 $n = 1.58$、厚度 $h = 6.64 times 10^(-4) "cm"$ 的透明薄膜后，屏上原中央明纹处变为第 7 级明纹中心。求：(1) 入射光波长 $lambda$；(2) 条纹间距是否变化？(3) 新中央明纹在何处？

  #strong[解]：原中央明纹处 $delta = r_2 - r_1 = 0$；盖膜后 $delta = r_2 - [r_1 + (n - 1)h] = -(n - 1)h$。该处为第 7 级明纹：$delta = -7 lambda$（符号随盖缝而定），
  $ lambda = ((n - 1)h)/7 = ((0.58)(6.64 times 10^(-6))))/7 = 5.50 times 10^(-7) "m" = 550 "nm". $
  条纹间距 $Delta x = D lambda/d$ 不变；新中央明纹（$delta = 0$）向 $S_1$ 一侧移动 $7 Delta x$（该缝光程增大）。
]

#example("例 5.2　杨氏双缝的条纹间距（课件例的标准型）")[
  #strong[题目]：$lambda = 589 "nm"$，$d = 0.50 "mm"$，$D = 1.0 "m"$。求条纹间距、第 3 级明纹位置、第 2 级暗纹位置；浸入水（$n = 1.33$）后间距。

  #strong[解]：$Delta x = D lambda/d = (1.0 times 589 times 10^(-9)))/(0.50 times 10^(-3))) = 1.18 times 10^(-3) "m" = 1.18 "mm"$。
  $x_3 = 3 Delta x = 3.53 "mm"$；第 2 级暗纹 $k = 1$：$x = (2k+1)Delta x/2 = 1.5 Delta x = 1.76 "mm"$；
  水中 $Delta x' = Delta x/n = 0.884 "mm"$。
]

#example("例 5.3　空气–油膜–玻璃的反射与透射（课件例）")[
  #strong[题目]：$n_1 = 1.0$ 空气 / $n_2 = 1.4$ 油膜（$e = 250 "nm"$）/ $n_3 = 1.5$ 玻璃，白光垂直照射。求反射相长的可见波长、透射相长的可见波长；使反射 $550 "nm"$ 相消的最小油膜厚度。

  #strong[解]：上、下界面反射都有半波损失，$delta' = 0$，$delta = 2 n_2 e = 700 "nm"$。
  反射相长 $2 n_2 e = k lambda$ → $lambda = 700/k "nm"$：$k = 1$ 得 $700 "nm"$（可见），$k >= 2$ 为紫外。
  透射相长即反射相消：$2 n_2 e = (k + 1/2) lambda$ → $lambda = 700/(k + 1/2)$：$k = 0$ 为 $1400 "nm"$（红外），$k = 1$ 为 $467 "nm"$（可见蓝光），$k = 2$ 为 $280 "nm"$（紫外）。
  反射 $550 "nm"$ 相消：$2 n_2 e = (k + 1/2) lambda$，最小 $k = 0$：$e_"min" = 550/(4 times 1.4) = 98.2 "nm"$。
]

#example("例 5.4　劈尖测角与充油折射率（课件例）")[
  #strong[题目]：空气劈尖（$n_2 = 1$），$lambda = 633 "nm"$，相邻暗纹间距 $Delta l = 3.0 "mm"$。求劈尖角 $theta$；充油后 $Delta l' = 2.1 "mm"$，求油 $n_2'$；若板长 $L = 5.0 "cm"$，求细丝直径。

  #strong[解]：$Delta l sin theta = lambda/(2 n_2)$，$theta$ 很小：
  $ theta approx (lambda)/(2 n_2 Delta l) = (633 times 10^(-9)))/(2 times 3.0 times 10^(-3))) = 1.055 times 10^(-4) "rad". $
  充油前后 $theta, lambda$ 不变：$n_2' = n_2 Delta l/Delta l' = 3.0/2.1 = 1.43$。
  细丝直径 $D = L sin theta approx L theta = 5.0 times 10^(-2) times 1.055 times 10^(-4)) = 5.3 times 10^(-6) "m" = 5.3 mu "m"$。
]

#example("例 5.5　牛顿环测透镜曲率半径（课件例）")[
  #strong[题目]：$lambda = 589 "nm"$，测得第 $k$ 级暗环半径 $r_k = 4.00 "mm"$，第 $k+5$ 级暗环半径 $r_(k+5) = 6.00 "mm"$。求 $k$ 与 $R$。

  #strong[解]：暗环 $r_k^2 = k R lambda$，两式相减：
  $ R = (r_(k+5)^2 - r_k^2)/(5 lambda) = ((36.0 - 16.0) times 10^(-6)))/(5 times 589 times 10^(-9))) = (20.0 times 10^(-6)))/(2.945 times 10^(-6))) = 6.79 "m". $
  $k = r_k^2/(R lambda) = (16.0 times 10^(-6)))/(6.79 times 589 times 10^(-9))) approx 4.0 arrow.r k = 4$。
]

#example("例 5.6　迈克耳孙干涉仪的动镜与插片（课件例）")[
  #strong[题目]：He–Ne 激光 $lambda = 632.8 "nm"$。求：(1) 动镜移 $Delta d = 0.100 "mm"$ 移过条纹数；(2) 移过 100 条时 $Delta d$；(3) 一臂插入 $n = 1.50$、$h = 10.0 mu "m"$ 玻璃片移过条纹数。

  #strong[解]：(1) $N = 2 Delta d/lambda = (2 times 0.100 times 10^(-3)))/(632.8 times 10^(-9))) approx 316$ 条。
  (2) $Delta d = N lambda/2 = 100 times 632.8 times 10^(-9)/2 = 3.16 times 10^(-5) "m" = 31.6 mu "m"$。
  (3) 往返两次穿过：$Delta delta = 2(n - 1)h$，$N = 2(n - 1)h/lambda = (2 times 0.50 times 10.0 times 10^(-6)))/(632.8 times 10^(-9))) approx 15.8$ 条（约 16 条，取决于移向）。
]

== 第 6 章　光的衍射　例 6.1–6.6 <ex6>

#example("例 6.1　单缝中央明纹宽度与暗纹间距（课件例 1）")[
  #strong[题目]：$lambda = 546 "nm"$，$a = 0.437 "mm"$，$f = 40 "cm"$。求中央明纹宽 $d$ 与第 2、3 级暗纹间距 $Delta x$。

  #strong[解]：$d = 2 f lambda/a = (2 times 0.40 times 546 times 10^(-9)))/(0.437 times 10^(-3))) = 1.00 times 10^(-3) "m" = 1.0 "mm"$；
  $Delta x = f lambda/a = d/2 = 0.50 "mm"$。
]

#example("例 6.2　单缝白光：明纹与另一波长暗纹重合（课件例 2）")[
  #strong[题目]：白光中 $lambda' = 650 "nm"$ 的第一级暗纹恰与未知光 $lambda$ 的第一级明纹重合。求 $lambda$。

  #strong[解]：同一 $theta$：$a sin theta = lambda' = (2 times 1 + 1)lambda/2 = 3 lambda/2$ → $lambda = 2 lambda'/3 = 433 "nm"$。
]

#example("例 6.3　照相机与人眼的分辨极限（课件例）")[
  #strong[题目]：(1) 照相机 $D = 4.0 "cm"$，$f = 7.5 "cm"$，$lambda = 550 "nm"$，求 $theta_0$、焦面最小分辨距离 $delta y$、每毫米线数；(2) 人眼 $D = 3.0 "mm"$，求 $theta_0$（角分）、明视距离 $25 "cm"$ 与 $9 "m"$ 处最小分辨距离。

  #strong[解]：(1) $theta_0 = 1.22 lambda/D = 1.68 times 10^(-5) "rad"$；$delta y = f theta_0 = 1.26 times 10^(-6) "m" = 1.26 mu "m"$；$n = 1/delta y approx 794 "mm"^(-1)$。
  (2) $theta_0 = 1.22 times 550 times 10^(-9)/(3.0 times 10^(-3))) = 2.24 times 10^(-4) "rad" approx 0.77' approx 0.8'$；
  $250 "mm" times 2.24 times 10^(-4) = 0.056 "mm"$；$9000 "mm" times 2.24 times 10^(-4) = 2.0 "mm"$。
]

#example("例 6.4　光栅缺级与最多可见谱线数（课件例 2）")[
  #strong[题目]：$lambda = 600 "nm"$ 垂直入射，第二级谱线 $theta_2 = 28 degree$，第三级缺级。求 $d$、$a$ 的最小可能宽度、最多可见谱线数。

  #strong[解]：$d = 2 lambda/sin 28 degree = 2 times 600 "nm"/0.469 = 2.56 times 10^(-3) "mm" = 2.56 mu "m"$。
  缺级 $k = (d/a) k'$；$k = 3$ 缺级，$k' = 1$ 时 $d/a = 3$ → $a = 0.853 mu "m"$（$k' = 2$ 时 $d/a = 1.5$，$a = 1.71 mu "m"$ 更大），故 $a_"min" = 0.853 mu "m"$。
  $k_max < d/lambda = 2.56/0.600 = 4.27$ → $k_max = 4$；可见 $k = 0, +-1, +-2, +-3, +-4$，扣除 $+-3$ 缺级，共 7 条。
]

#example("例 6.5　双波长谱线首次重合（课件例 4）")[
  #strong[题目]：$lambda_1 = 410 "nm"$ 与 $lambda_2 = 656 "nm"$ 的某级谱线在 $theta = 30 degree$ 首次重合。求 $d$ 与两级次。

  #strong[解]：$k_1 lambda_1 = k_2 lambda_2$ → $k_1/k_2 = 656/410 = 8/5$，首次重合 $k_1 = 8$，$k_2 = 5$。
  $d sin 30 degree = 8 times 410 "nm" = 3280 "nm"$ → $d = 6560 "nm" = 6.56 mu "m"$。
]

#example("例 6.6　斜入射光栅的最高级次（课件例 3 类型）")[
  #strong[题目]：光栅 5000 线 / cm，$lambda = 700 "nm"$，以 $i = 30 degree$ 斜入射。求异侧衍射最多能观察到第几级。

  #strong[解]：$d = 10 "mm"/5000 = 2.0 mu "m"$；异侧 $d(sin theta + sin i) = k lambda$，最大 $theta = 90 degree$：
  $ k_max <= d(1 + sin 30 degree)/lambda = 2.0 times 1.5/0.700 = 4.29 arrow.r k_max = 4. $
  （同侧 $d(sin theta - sin i) = k lambda$ 仅 $k_max = 1$；按题意取异侧。）
]

== 第 7 章　光的偏振　例 7.1–7.5 <ex7>

#example("例 7.1　混合光的偏振度（课件例 1）")[
  #strong[题目]：部分偏振光过偏振片，转偏振片测得 $I_max = 0.70 "W/m"^2$，$I_min = 0.10 "W/m"^2$。求偏振度及自然光与线偏振光成分。

  #strong[解]：$P = (I_max - I_min)/(I_max + I_min) = 0.60/0.80 = 0.75$。
  设自然光 $I_n$、线偏振 $I_p$：$I_n/2 = I_min = 0.10$ → $I_n = 0.20 "W/m"^2$；$I_p = I_max - I_min = 0.60 "W/m"^2$。
]

#example("例 7.2　三偏振片正交系统（课件例 3）")[
  #strong[题目]：自然光 $I_s$ 过 $P_1$，$P_3 perp P_1$；中间插入 $P_2$ 与 $P_1$ 成 $alpha$。求 $P_3$ 出射光强 $I$ 及 $I_max$。

  #strong[解]：$I_1 = I_s/2$；$I_2 = I_1 cos^2 alpha$；$P_3$ 与 $P_2$ 夹角 $90 degree - alpha$：
  $ I = I_2 cos^2(90 degree - alpha) = (I_s)/2 cos^2 alpha sin^2 alpha = 1/8 I_s sin^2 2 alpha. $
  $alpha = 45 degree$ 时 $I_max = I_s/8$。
]

#example("例 7.3　线偏振光转过 90 度（课件例 4）")[
  #strong[题目]：要使一束振动方向确定的线偏振光通过若干理想偏振片（不计吸收）后，振动方向转过 $90 degree$。至少需要几块偏振片？此时最大透射光强是入射光强的多少倍？

  #strong[解]：至少 2 块：$P_1$ 与原振动成 $alpha$，$P_2$ 与 $P_1$ 成 $beta$，$alpha + beta = 90 degree$。
  $ I = I_0 cos^2 alpha cos^2 beta = I_0 cos^2 alpha sin^2 alpha = 1/4 I_0 sin^2 2 alpha $；
  $alpha = 45 degree$ 时 $I_max = I_0/4$。
]

#example("例 7.4　布儒斯特角与反射折射偏振态（课件例）")[
  #strong[题目]：(1) 光从空气（$n_1 = 1.00$）到玻璃（$n_2 = 1.50$）和水的布儒斯特角；(2) 以布儒斯特角入射时反射光、折射光偏振态与夹角；(3) 折射光射到玻璃–空气下表面，什么条件下下表面反射光也完全偏振？

  #strong[解]：(1) $i_b = arctan(n_2/n_1)$：空气–玻璃 $56.3 degree$；空气–水 $53.1 degree$。
  (2) 反射光为完全线偏振光，振动垂直入射面；折射光为部分偏振光，平行入射面振动占优；$i_b + r = 90 degree$。
  (3) 下表面入射角（玻璃内）取 $r = 90 degree - i_b = 33.7 degree$，恰满足 $tan r = n_1/n_2$（玻璃→空气的布儒斯特角），故下表面反射光也完全偏振（垂直入射面）。
]

#example("例 7.5　双折射与尼科耳棱镜（课件例）")[
  #strong[题目]：方解石 $n_o = 1.66$、$n_e = 1.49$，加拿大树胶 $n = 1.55$。说明尼科耳棱镜如何获得线偏振光；光垂直晶体表面、光轴平行表面入射时 o、e 光如何传播？

  #strong[解]：(1) 尼科耳：o 光从方解石 $n_o = 1.66$ 射向胶 $n = 1.55$（光密到光疏），入射角大于临界角 → 全反射被侧面吸收；e 光从 $n_e = 1.49$ 射向胶 $1.55$（光疏到光密）不全反射 → 透射。输出为 e 光（振动在主截面内）的线偏振光。
  (2) 光轴平行表面且垂直入射：o 光波面球、e 光椭球在光轴方向相切，两束均沿法线传播（不分开，因光轴垂直入射方向时 e 光沿法线？实际方解石光轴平行表面、光垂直表面入射：o、e 同向传播但速度不同 $v_e > v_o$），振动互相垂直：o 光垂直主截面（纸面外），e 光在主截面内（水平）。
]

== 第 8 章　狭义相对论　例 8.1–8.6 <ex8>

#example("例 8.1　反向飞船的相对速度与飞船–彗星问题（课件例）")[
  #strong[题目]：(1) 在地面参照系中，飞船 $A$、$B$ 分别以 $0.9c$ 和 $0.9c$ 沿相反方向飞行，求 $B$ 相对 $A$ 的速度大小；(2) 地球观察者发现一艘以 $0.6c$ 向东航行的飞船将在 $5 "s"$ 后与一以 $0.8c$ 向西飞行的彗星相撞，求飞船中的人看到彗星以多大速率接近，以及按飞船上时钟还有多少时间可脱离航线。

  #strong[解]：(1) 取地面 $S$，飞船 $A$ 为 $S'$（$v = 0.9c$），另飞船 $u_x = -0.9c$：
  $ u'_x = (-0.9c - 0.9c)/(1 - (0.9)(-0.9)) = -1.8c/1.81 = -0.994c$（大小 $0.994c$）。
  (2) $v = 0.6c$，$u_x = -0.8c$：$u'_x = (-0.8c - 0.6c)/(1 + 0.48) = -1.4c/1.48 = -0.946c approx -0.95c$。
  飞船上两事件（飞船经过某地、相撞）同地，为固有时：$tau_0 = tau sqrt(1 - 0.6^2) = 5 times 0.8 = 4.0 "s"$。
]

#example("例 8.2　同时性判断：雷击列车（课件例）")[
  #strong[题目]：列车固有长度 $L_0$，相对地面 $S$ 系以速度 $v$ 沿 $+x$ 方向匀速行驶（车头在前）。地面系 $S$ 的观察者测得雷电同时击中列车车头与车尾。求列车系 $S'$ 中雷电击中车头与车尾的先后顺序，并说明理由。

  #strong[解]：取地面系 $S$：击中车尾为事件 1（$x_1 = 0$），击中车头为事件 2（$x_2 = L = L_0/gamma$），$Delta t = 0$（地面测得同时）。列车系 $S'$ 相对 $S$ 以 $v$ 沿 $+x$ 运动，由洛伦兹变换：
  $ Delta t' = gamma(Delta t - (v Delta x)/c^2) = gamma(0 - (v L_0)/(gamma c^2)) = -(v L_0)/c^2 < 0. $
  $S'$ 中 $Delta t' < 0$，事件 2 先发生 → #strong[先击中车头、后击中车尾]。
  物理解释：在列车系中，车头迎着雷电信号方向运动，故先接收到来自车头方向的雷击信号；注意地面系测得列车长度 $L = L_0/gamma$。
]

#example("例 8.3　运动斜杆长度与姿态（课件例）")[
  #strong[题目]：飞船中杆固有长度 $L_0$，与飞船前进方向成 $30 degree$；飞船以 $0.8c$ 相对地面飞行。求地面测得杆长与夹角。

  #strong[解]：$L'_x = L_0 cos 30 degree = 0.866 L_0$，$L'_y = 0.500 L_0$；$gamma = 5/3$，$L_x = L'_x/gamma = 0.520 L_0$，$L_y = 0.500 L_0$。
  $ L = L_0 sqrt(0.520^2 + 0.500^2) = 0.721 L_0$；$tan theta = 0.500/0.520 = 0.962$ → $theta = 43.9 degree$。
]

#example("例 8.4　μ 子穿越大气层（课件例）")[
  #strong[题目]：μ 子固有寿命 $tau_0 = 2.2 mu "s"$，$v = 0.995c$，地面系测得大气层高 $2000 "m"$。求地面系 μ 子寿命与飞行距离；μ 子系中大气层厚度并判断能否到达地面。

  #strong[解]：$gamma = 1/sqrt(1 - 0.995^2) = 10.0$；地面系 $tau = gamma tau_0 = 22 mu "s"$，$d = v tau = 0.995 times 3.0 times 10^8 times 22 times 10^(-6) = 6.6 times 10^3 "m"$（$6.6 "km" > 2000 "m"$，能到达）。经典 $v tau_0 = 657 "m" < 2000 "m"$ 到不了。
  μ 子系：$h = h_0/gamma = 200 "m"$，在 $tau_0$ 内可飞 $v tau_0 = 657 "m" > 200 "m"$，同样能到达。
]

#example("例 8.5　电子的相对论动量、动能与加速功（课件例 16）")[
  #strong[题目]：电子 $m_0 c^2 = 0.511 "MeV"$。(1) $v = 0.80c$ 的动量与动能（与经典比较）；(2) 从 $0.80c$ 加速到 $0.99c$ 所需功。

  #strong[解]：(1) $gamma = 5/3$：$p = gamma m_0 v = 1.667 times 9.11 times 10^(-31) times 2.4 times 10^8 = 3.64 times 10^(-22) "kg" dot "m/s"$；
  $E_k = (gamma - 1)m_0 c^2 = (2/3)(0.511 "MeV") = 0.341 "MeV" = 5.46 times 10^(-14) "J"$；经典 $1/2 m v^2 = 0.164 "MeV"$（不足一半）。
  (2) $gamma_2 = 7.089$：$W = Delta E_k = (7.089 - 1.667) times 0.511 = 2.77 "MeV" = 4.44 times 10^(-13) "J"$。
]

#example("例 8.6　完全非弹性碰撞与聚变质量亏损（课件例 17–19）")[
  #strong[题目]：(1) 两个静质量 $m_0$ 的粒子以速率 $v$ 相向碰撞结合，求复合粒子静质量；(2) 氘氚聚变 $"D" + "T" -> ""^4 "He" + "n"$，$m_D = 3.3437$、$m_T = 5.0049$、$m_"He" = 6.6425$、$m_n = 1.6750$（均 $"10"^(-27) "kg"$），求质量亏损与释放能量。

  #strong[解]：(1) 动量守恒 → 复合粒子静止；能量守恒：$2 gamma m_0 c^2 = M_0 c^2$ → $M_0 = 2 gamma m_0 = 2 m_0/sqrt(1 - v^2/c^2)$（动能转为静能，$M_0 > 2 m_0$）。
  (2) $Delta m = (3.3437 + 5.0049 - 6.6425 - 1.6750) times 10^(-27) = 0.0311 times 10^(-27) "kg" = 3.11 times 10^(-29) "kg"$；
  $Delta E = Delta m c^2 = 3.11 times 10^(-29) times 9.0 times 10^(16)) = 2.80 times 10^(-12) "J" = 17.5 "MeV"$。
]

== 第 9 章　早期量子论　例 9.1–9.6 <ex9>

#example("例 9.1　太阳表面温度与辐出度（课件黑体例一）")[
  #strong[题目]：太阳单色辐出度峰值波长 $lambda_m = 502 "nm"$，视太阳为黑体。求表面温度与辐出度。

  #strong[解]：$T = b/lambda_m = 2.898 times 10^(-3)/502 times 10^(-9)) = 5.77 times 10^3 "K"$；
  $E_B = sigma T^4 = 5.67 times 10^(-8) times (5.77 times 10^3)^4 = 6.28 times 10^7 "W/m"^2$。
]

#example("例 9.2　铝的光电效应（课件例）")[
  #strong[题目]：铝逸出功 $A = 4.2 "eV"$，$lambda = 200 "nm"$ 照射。求最大动能、遏止电压、红限波长。

  #strong[解]：$h nu = 1240/200 = 6.2 "eV"$（精确 $6.22 "eV"$）。
  $E_k = h nu - A = 2.02 "eV" = 3.23 times 10^(-19) "J"$；$U_a = E_k/e = 2.02 "V"$；
  $lambda_0 = h c/A = 1240/4.2 = 295 "nm" approx 296 "nm"$（精确 $2.96 times 10^(-7) "m"$）。
]

#example("例 9.3　由光电子动能求红限（课件例）")[
  #strong[题目]：$lambda = 410 "nm"$ 光照射金属，光电子最大动能 $1.0 "eV"$。求红限波长 $lambda_0$。

  #strong[解]：$h nu = 1240/410 = 3.02 "eV"$；$A = 3.02 - 1.0 = 2.02 "eV" = 3.25 times 10^(-19) "J"$；
  $lambda_0 = h c/A = 1240/2.02 = 612 "nm"$（$6.12 times 10^(-7) "m"$）。
]

#example("例 9.4　康普顿偏移与反冲电子动能（课件例三类型）")[
  #strong[题目]：$lambda_0 = 0.100 "nm"$ 的 X 射线与自由电子康普顿散射，$phi = 60 degree$。求散射波长与反冲电子动能。

  #strong[解]：$Delta lambda = lambda_c(1 - cos 60 degree) = 0.00243 times 0.5 = 0.001215 "nm"$；$lambda = 0.1012 "nm"$。
  $E_k = h c/lambda_0 - h c/lambda = 12400 - 12253 = 147 "eV"$（用 $h c = 1240 "eV" dot "nm"$）。
]

#example("例 9.5　康普顿反冲电子动量与光子静能波长（课件例一 / 例四类型）")[
  #strong[题目]：(1) 光子能量等于电子静能 $m_0 c^2$，求其波长；(2) $lambda_0 = 0.01713 "nm"$ 的 X 射线被静止电子散射到 $phi = 90 degree$，求散射波长与反冲电子动量方向。

  #strong[解]：(1) $h nu = m_0 c^2$ → $h c/lambda = m_0 c^2$ → $lambda = h/(m_0 c) = lambda_c = 0.00243 "nm"$。
  (2) $Delta lambda = lambda_c = 0.00243 "nm"$，$lambda' = 0.01713 + 0.00243 = 0.01956 "nm"$。
  入射光子沿 $+x$：$p_0 = h/lambda_0$；散射光子沿 $+y$：$p' = h/lambda'$；电子 $bold(p)_e = p_0 bold(e)_x - p' bold(e)_y$。
  $p_e = h sqrt(1/lambda_0^2 + 1/(lambda')^2) = 6.63 times 10^(-34)/10^(-12) times sqrt(1/0.01713^2 + 1/0.01956^2) = 5.08 times 10^(-23) "kg" dot "m/s"$；
  方向与 $+x$ 成 $theta$：$tan theta = p'/p_0 = lambda_0/lambda' = 0.876$ → $theta = 41 degree$（偏向 $+y$ 的反方向，电子反冲角约 $180 degree - 41 degree = 139 degree$）。
]

#example("例 9.6　氢原子激发与辐射谱线（课件例）")[
  #strong[题目]：氢原子受 $12.2 "eV"$ 电子轰击，从基态激发。求激发到哪一能级、可能辐射的谱线波长。

  #strong[解]：$E_n = E_1 + E = -13.6 + 12.2 = -1.4 "eV"$；$n = sqrt(13.6/1.4) = 3.12$ → 取 $n = 3$（$E_3 = -1.51 "eV"$）。
  跃迁：$3 -> 2$：$1/lambda = R_H(1/4 - 1/9)$ → $lambda = 656.3 "nm"$；$2 -> 1$：$121.5 "nm"$；$3 -> 1$：$102.6 "nm"$。
]

== 第 10 章　量子力学基础　例 10.1–10.6 <ex10>

#example("例 10.1　加速电子的德布罗意波长（课件例）")[
  #strong[题目]：电子经 $U = 54 "V"$ 加速（非相对论），求德布罗意波长；若 $U = 100 "V"$ 呢？

  #strong[解]：$lambda = h/sqrt(2 m_e e U) = 1.226/sqrt(U/"V") "nm"$。
  $U = 54 "V"$：$lambda = 1.226/sqrt(54) = 0.167 "nm"$；
  $U = 100 "V"$：$lambda = 0.123 "nm"$。与晶体原子间距 $~0.1 "nm"$ 同量级，可观察到电子衍射。
]

#example("例 10.2　不确定关系估算电子速度与原子尺度（课件例）")[
  #strong[题目]：(1) 原子中电子 $Delta x = 1.0 times 10^(-10) "m"$，求 $Delta v_x$ 最小值；(2) 子弹 $m = 10 "g"$，$Delta x = 1.0 mu "m"$，求 $Delta v_x$ 最小值。

  #strong[解]：(1) $Delta v_x >= planck/(2 m_e Delta x) = 1.055 times 10^(-34)/(2 times 9.11 times 10^(-31) times 1.0 times 10^(-10))) = 5.8 times 10^5 "m/s"$，与原子中电子速率可比 → 轨道概念失效。
  (2) $Delta v_x >= planck/(2 m Delta x) = 1.055 times 10^(-34)/(2 times 0.010 times 1.0 times 10^(-6))) = 5.3 times 10^(-27) "m/s"$，完全可忽略。
]

#example("例 10.3　无限深势阱波函数归一化与最大概率位置（课件例）")[
  #strong[题目]：$Psi(x, t) = A e^(-i E t/planck) sin((pi x)/a)$（$0 < x < a$），阱外为 0。求归一化常数、概率密度、概率最大位置、$0 < x < a/4$ 的概率。

  #strong[解]：$integral_0^a |A|^2 sin^2((pi x)/a) dif x = |A|^2 a/2 = 1$ → $A = sqrt(2/a)$。
  $|Psi|^2 = (2/a) sin^2((pi x)/a)$，最大在 $x = a/2$。
  $P = integral_0^(a/4) (2/a) sin^2((pi x)/a) dif x = 1/4 - 1/(2 pi) = 0.091$（$9.1%$）。
]

#example("例 10.4　势阱能级与宏观极限（课件例）")[
  #strong[题目]：电子在宽 $a = 0.10 "nm"$ 的一维无限深势阱中。求 $E_1$、$E_2$ 与 $Delta E = E_2 - E_1$；若 $a = 1.0 "cm"$，$E_1$ 为多少 eV？

  #strong[解]：$E_1 = h^2/(8 m_e a^2) = (6.63 times 10^(-34))^2/(8 times 9.11 times 10^(-31) times 10^(-20))) = 6.03 times 10^(-18) "J" = 37.7 "eV"$。
  $E_2 = 4 E_1 = 150.7 "eV"$，$Delta E = 3 E_1 = 113 "eV"$。
  $a = 10^(-2) "m"$：$E_1' = 37.7 times (10^(-10)/10^(-2))^2 = 3.77 times 10^(-15) "eV"$，量子化完全不可见，回归经典。
]

#example("例 10.5　势阱中某区间的概率（课件例续）")[
  #strong[题目]：粒子处于宽 $a$ 势阱的 $n = 2$ 定态。求 $a/4 < x < 3a/4$ 内出现概率；$n = 2$ 概率密度零点与峰值在哪？

  #strong[解]：$|psi_2|^2 = (2/a) sin^2((2 pi x)/a)$，在 $x = a/2$ 为零（一个节点）；峰值在 $x = a/4$ 与 $3a/4$（$sin^2 = 1$）。
  $ P = integral_(a/4)^(3a/4) (2/a) sin^2((2 pi x)/a) dif x = 1/2 $（两半区各一个峰，中间节点对称，区间恰含两个半峰以外的对称分布使积分等于 $1/2$）。
]

#example("例 10.6　能级宽度、谱线宽度与隧道 / 谐振子（B 不考）")[
  #strong[题目]：(1) 氢原子 $n = 2$ 寿命 $tau = 1.0 times 10^(-8) "s"$，$2 -> 1$ 谱线 $lambda = 121.5 "nm"$，估算 $Delta E$ 与 $Delta lambda$；(2) 谐振子能级与零点能；(3) 势垒透射系数对 $a, m$ 的敏感性。

  #strong[解]：(1) $Delta E ~ planck/(2 tau) = 1.055 times 10^(-34)/(2 times 1.0 times 10^(-8))) = 5.3 times 10^(-27) "J" = 3.3 times 10^(-8) "eV"$；$Delta nu = Delta E/h = 8.0 times 10^6 "Hz"$；
  $Delta lambda = lambda^2 Delta nu/c = 3.9 times 10^(-16) "m" = 3.9 times 10^(-7) "nm"$。
  (2) $E_n = (n + 1/2) h nu$，$n = 0,1,2,dots$；$Delta E = h nu$；零点能 $E_0 = h nu/2$。
  (3) $T approx 16 (E/U_0)(1 - E/U_0) e^(-2 kappa a)$，$kappa = sqrt(2 m(U_0 - E))/planck$；$a$ 或 $m$ 稍大则 $T$ 指数减小（电子 $1 "eV"$、势垒 $2 "eV"$：$a = 2 times 10^(-10) "m"$ 时 $T = 0.51$，$a = 5 times 10^(-10) "m"$ 时 $0.024$；质子同条件 $T ~ 10^(-38)$）。
]

// ============================================================
//  第三部分 第 23 章基本要求 → 必做题型
// ============================================================
= 第三部分　第 23 章基本要求 → 必做题号索引

#table(columns: (0.55fr, 2.3fr, 1.7fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 4.5pt,
  table.header([章], [老师基本要求（要点）], [本册对应题号]),
  [12], [电流密度 / 欧姆定律微分式 / 电动势；B 定义；毕氏定律；磁通量 / 高斯定理；安培环路；安培力 / 洛伦兹力 / 磁矩 / 霍尔], [例 1.1–1.6；自测 1.1–1.5],
  [13], [分类与微观机制；磁化电流与磁化强度；H 与介质环路定理；铁磁质], [例 2.1–2.4；自测 2.1–2.5],
  [14], [法拉第与楞次；动生 / 感生电动势；自感互感；磁场能量], [例 3.1–3.6；自测 3.1–3.5],
  [15], [位移电流；全电流环路；麦克斯韦方程组；LC 振荡；电磁波性质与能量], [例 4.1–4.4；自测 4.1–4.5],
  [17], [相干性与光程；杨氏双缝；薄膜与半波损失；劈尖与牛顿环；迈克耳孙], [例 5.1–5.6；自测 5.1–5.5],
  [18], [惠更斯–菲涅耳；单缝；圆孔与分辨；光栅方程 / 缺级 / 光谱], [例 6.1–6.6；自测 6.1–6.5],
  [19], [自然光与偏振光；马吕斯；布儒斯特；双折射 o/e 光与光轴], [例 7.1–7.5；自测 7.1–7.5],
  [20], [两条假设；洛伦兹变换；长度收缩 / 时间膨胀 / 同时相对性；质速 / 质能 / 能量–动量], [例 8.1–8.6；自测 8.1–8.5],
  [21], [黑体两定律；光电方程；康普顿偏移；里德伯公式与玻尔理论], [例 9.1–9.6；自测 9.1–9.5],
  [22], [德布罗意波；不确定关系；波函数统计解释与归一化；薛定谔方程；无限深势阱], [例 10.1–10.6；自测 10.1–10.5],
)

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.5pt)[错题回收：每道做错的题在题号旁标「×」，半天复习时按主笔记速记「题型索引」回到对应章节，再做《模拟考题与详解》同类型题；考前只看打「×」的题与主笔记附录 C 易错清单。
]
]
