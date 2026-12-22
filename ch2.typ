#import "template.typ": *

= 第二章 磁介质（课件第 13 章） <begin2>
#import "review.typ": start, recap
#start("2", [放入磁介质后磁场怎样改变？怎样绕开未知的磁化电流求磁场？],
  [磁化 $bold(B) = bold(B)_0 + bold(B)'$ → 相对磁导率 $mu_r$ → 磁化强度 $bold(M)$ 与磁化电流 $I_s$ → 引入 $bold(H) = bold(B)/mu_0 - bold(M)$ → 介质中的安培环路定理 $integral.cont bold(H) dot dif bold(l) = sum I_c$ → 铁磁质的 $bold(B)$–$bold(H)$ 回线],
  [第一章磁场与安培环路定理、电介质极化（电极化强度 $bold(P)$、$bold(D)=epsilon_0 bold(E)+bold(P)$）],
  [先找 $bold(H)$（只看传导电流），再用 $bold(B) = mu bold(H)$ 求 $bold(B)$，由 $bold(M) = chi_m bold(H)$ 求磁化强度],
  [$bold(H)$ 的定义与介质安培环路定理；$bold(B) = mu_0 mu_r bold(H)$；$mu_r = 1 + chi_m$；$bold(j)_s = bold(M) times bold(n)$],
  [同轴圆筒双层介质求 $B, M, I_s$；螺绕环 / 螺线管填满介质],
  [由 $integral.cont bold(B) dot dif bold(l) = mu_0 sum (I_c + I_s)$ 推出 $integral.cont bold(H) dot dif bold(l) = sum I_c$；$integral.cont bold(M) dot dif bold(l) = sum I_s$],
  [抗磁质 $bold(M)$ 与 $bold(B)_0$ 反向；铁磁质磁滞回线三个特征量；磁畴解释])

#exam("本章重点分级（对应第 23 章基本要求 1–4 条）")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [相对磁导率与三类磁介质], [★★★], [选择：$mu_r > 1$、$mu_r < 1$、$mu_r >> 1$ 举例#linebreak() 顺磁 / 抗磁微观机制判断],
    [磁化强度与磁化电流], [★★★], [$bold(M) = sum bold(p)_m / Delta V$；$bold(j)_s = bold(M) times bold(n)$#linebreak() 均匀磁化时磁化电流只在表面],
    [$bold(H)$ 与介质安培环路定理], [★★★], [先求 $H = I_c / (2 pi r)$ 再乘 $mu$#linebreak() 同轴双层介质、填介质螺绕环],
    [介质中高斯定理], [★★], [$∯ bold(B) dot dif bold(S) = 0$ 仍成立],
    [铁磁质], [★★★], [$mu_r$ 很大且非常数、磁滞、居里点#linebreak() 磁滞回线：$B_s, B_r, H_c$#linebreak() 软磁 / 硬磁 / 矩磁分类],
    [磁畴与微观机制], [★★], [磁畴壁移动、磁畴转向、饱和#linebreak() 磁滞来源：不可逆磁畴过程],
  )
]

#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　本章与上学期「电介质」一一对应：$bold(E) -> bold(B)$，$bold(P) -> bold(M)$，$bold(D) -> bold(H)$。考题几乎都是「先 $H$ 后 $B$」两步走，不要拿真空公式直接算介质中的 $B$。]

== 磁介质的磁化、磁导率与微观机制

#defn("磁介质与相对磁导率")[
  磁场中的一切物质都称为磁介质。真空中某点磁场为 $bold(B)_0$，放入介质后被磁化产生附加磁场 $bold(B)'$，介质内合磁场
  $ bold(B) = bold(B)_0 + bold(B)', quad mu_r = B/B_0 quad ("相对磁导率，无量纲"). $
  这里 $B, B_0$ 指同一场点的大小。$mu_r$ 反映介质对磁场的响应强弱：顺磁质 $mu_r > 1$（约 $1 + 10^(-5)~10^(-4)$），抗磁质 $mu_r < 1$（约 $1 - 10^(-5)~10^(-4)$），铁磁质 $mu_r >> 1$（$10^2~10^5$，且非常数）。
]

#table(columns: (0.95fr, 0.75fr, 1.55fr, 1.5fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([类型], [$mu_r$], [微观机制], [典型物质 / 方向]),
  [顺磁质], [$1 + 10^(-5)~10^(-4)$], [分子固有磁矩 $bold(p)_m != 0$；无外场时热运动使取向混乱抵消；外场使 $bold(p)_m$ 转向 $bold(B)_0$], [铝、铂、氧、稀土盐#linebreak() $bold(M) parallel bold(B)_0$，$bold(B)' parallel bold(B)_0$],
  [抗磁质], [$1 - 10^(-5)~10^(-4)$], [分子固有磁矩矢量和为 0；外场引起感应分子电流（类似楞次定律），感应磁矩反抗外场变化], [铜、水银、铋、氢气#linebreak() $bold(M) arrow.l.r bold(B)_0$，$bold(B)' arrow.l.r bold(B)_0$],
  [铁磁质], [$10^2~10^5$，非常数], [存在自发磁化的小区域——磁畴（电子自旋磁矩有序排列）；外场下磁畴壁移动、磁畴转向], [铁、钴、镍及其合金#linebreak() $mu_r$ 极大且有磁滞],
)

#warn("抗磁效应与顺磁效应同时存在")[
  任何物质在外场中都会产生抗磁性的感应分子电流，只是顺磁质中固有磁矩的取向效应占优势，总效果表现为顺磁；抗磁质中无固有磁矩，才显出抗磁。另外注意：$bold(B) = bold(B)_0 + bold(B)'$ 是#strong[矢量和]，$mu_r = B/B_0$ 是大小之比，不能把 $mu_r$ 当矢量。
]

#defn("磁化强度与磁化电流")[
  #strong[磁化强度]：单位体积内分子磁矩的矢量和
  $ bold(M) = (sum_i bold(p)_(m i))/(Delta V) quad ("单位：A/m"). $
  它描述介质被磁化的程度。顺磁质 $bold(M)$ 与 $bold(B)$ 同向，抗磁质 $bold(M)$ 与 $bold(B)$ 反向。
  #strong[磁化电流（束缚电流）]：磁化后介质内部和表面出现的宏观等效电流。均匀磁化时，介质内部各分子电流相互抵消，#hl[磁化电流只出现在介质表面]；非均匀磁化时内部与表面均有。
  #strong[磁化电流密度] $j_s = I_s / l$（沿轴向单位长度上的磁化电流，A/m）。均匀磁化时
  $ M = j_s quad ("大小关系，均匀磁化"), quad bold(j)_s = bold(M) times bold(n) quad ("一般关系，大小 " j_s = M sin theta), $
  $n$ 为介质表面外法向；$bold(j)_s$ 方向沿表面流动方向（与 $bold(M)$ 成右手关系）。
  普适关系（磁化强度沿任意闭合回路的环流）：
  $ integral.cont_L bold(M) dot dif bold(l) = sum I_s quad ("其中 " sum I_s " 为穿过以 L 为边界的曲面的磁化电流代数和"). $
]

#example("均匀磁化介质圆柱表面的磁化电流（课件 §8–9）")[
  #strong[题目]：长 $l$、半径 $R$ 的圆柱形磁介质沿轴向均匀磁化，磁化强度 $M$ 沿轴向。求：(1) 表面磁化电流面密度 $j_s$；(2) 表面总磁化电流 $I_s$；(3) 用它验证介质内 $B = B_0 + B'$ 的叠加。

  #strong[解]：(1) 侧面上外法向 $bold(n)$ 沿径向，$bold(M) times bold(n)$ 沿圆周切向，大小 $j_s = M$。
  (2) 侧面总磁化电流 $I_s = j_s dot 2 pi R = 2 pi R M$（绕侧面环流，相当于一个螺线管表面电流）。
  (3) 表面磁化电流构成单位长度安匝数 $n I = j_s = M$ 的螺线管，其内部附加磁场
  $ B' = mu_0 j_s = mu_0 M, quad B = B_0 + B' = B_0 + mu_0 M. $
  这正是下面 $bold(B) = mu_0(bold(H) + bold(M))$ 的来源。
]

== 磁介质中的安培环路定理与高斯定理

#thm("介质中的安培环路定理与磁场强度")[
  真空中安培环路定理对介质中的总场仍成立，但被围电流应包含传导电流 $I_c$ 与磁化电流 $I_s$：
  $ integral.cont_L bold(B) dot dif bold(l) = mu_0(sum I_c + sum I_s). $
  代入 $sum I_s = integral.cont_L bold(M) dot dif bold(l)$ 并移项：
  $ integral.cont_L (bold(B)/mu_0 - bold(M)) dot dif bold(l) = sum I_c. $
  定义#strong[磁场强度] $bold(H) = bold(B)/mu_0 - bold(M)$（单位 A/m，辅助矢量），得
  $ integral.cont_L bold(H) dot dif bold(l) = sum I_c quad ("介质中的安培环路定理"). $
  #hl[$bold(H)$ 的环流只由传导电流决定]，与磁化电流无关，因此求 $bold(H)$ 时只需知道自由电流分布——这就是引入 $bold(H)$ 的全部目的。
]

#thm("介质性质方程（各向同性线性磁介质）")[
  $ bold(B) = mu_0(bold(H) + bold(M)), quad bold(M) = chi_m bold(H), quad mu_r = 1 + chi_m, quad bold(B) = mu_0 mu_r bold(H) = mu bold(H). $
  $chi_m$ 为磁化率（无量纲），$mu = mu_0 mu_r = mu_0(1 + chi_m)$ 为绝对磁导率（单位与 $mu_0$ 同，H/m 或 N/A²）。真空中 $chi_m = 0, mu_r = 1$。
  抗磁质 $chi_m < 0$（绝对值 $10^(-5)$ 量级）；顺磁质 $chi_m > 0$（$10^(-5)$ 量级）；铁磁质 $chi_m >> 0$ 且非线性、有磁滞，不能写 $B = mu H$ 的单一常数。
]

#thm("介质中的磁场高斯定理")[
  $ ∯_S bold(B) dot dif bold(S) = 0 $
  对介质中任意闭合曲面仍成立：磁化电流（分子电流）本身也是闭合的，不提供净磁荷，$bold(B)$ 仍是无源场。
  #note("与电介质公式对照")[
    #table(columns: (1.1fr, 1.5fr, 1.5fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
      table.header([量], [电介质], [磁介质]),
      [极化 / 磁化强度], [$bold(P)$（C/m²）, $bold(D) = epsilon_0 bold(E) + bold(P)$], [$bold(M)$（A/m）, $bold(H) = bold(B)/mu_0 - bold(M)$],
      [辅助场], [$bold(D) = epsilon_0 epsilon_r bold(E)$], [$bold(H) = bold(B)/(mu_0 mu_r)$],
      [环路 / 高斯], [$∯ bold(D) dot dif bold(S) = sum q_0$], [$integral.cont bold(H) dot dif bold(l) = sum I_c$],
      [无源无旋], [$integral.cont bold(E) dot dif bold(l) = 0$, $bold(D)$ 线由自由电荷发出], [$∯ bold(B) dot dif bold(S) = 0$, $bold(H)$ 线绕传导电流闭合],
    )
  ]
]

#method("介质中磁场计算：识别信号 → 步骤 → 检查")[
  #strong[识别信号]：题目出现「介质中」「相对磁导率 $mu_r$」「两层介质」「同轴电缆填介质」「螺绕环内充满介质」。
  #linebreak()
  #strong[步骤]：① 忽略磁化电流，只对#hl[传导电流]用安培环路定理求 $H$（对称时 $H=H(r)$ 切向）；② 分段乘 $mu = mu_0 mu_r$ 得 $B$；③ 由 $M = chi_m H = (mu_r - 1)H$ 求 $M$；④ 需要磁化电流用 $j_s = M times n$ 或 $integral.cont bold(M) dot dif bold(l) = sum I_s$。
  #linebreak()
  #strong[检查]：$H$ 应与介质无关（两层介质中同一 $r$ 处 $H$ 相同）；$B$ 在不同介质交界面可由 $mu_r$ 突变；$mu_r = 1$ 时退化为真空结果。
]

#example("两层磁介质同轴圆筒（课件例题）")[
  #strong[题目]：两长直载流同轴薄导体圆筒，内筒半径 $R_1$、外筒半径 $R_2$，通有大小 $I$、方向相反的电流。筒间填满两层磁介质：$R_1 < r < R$ 为介质 1（$mu_(r 1)$），$R < r < R_2$ 为介质 2（$mu_(r 2)$）。求介质内的 $B$、$M$ 及介质 1 内表面的磁化电流。

  #strong[解]：由轴对称性，取半径 $r$ 的同心圆为环路（$R_1 < r < R_2$），绕向与内筒电流成右手螺旋，内部只包围传导电流 $I$：
  $ integral.cont bold(H) dot dif bold(l) = H dot 2 pi r = I arrow.r H = I/(2 pi r) quad ("两介质中相同"). $
  介质 1 内（$R_1 < r < R$）：
  $ B_1 = mu_0 mu_(r 1) H = (mu_0 mu_(r 1) I)/(2 pi r), quad M_1 = chi_(m 1) H = ((mu_(r 1) - 1) I)/(2 pi r). $
  介质 2 内（$R < r < R_2$）：
  $ B_2 = (mu_0 mu_(r 2) I)/(2 pi r), quad M_2 = ((mu_(r 2) - 1) I)/(2 pi r). $
  介质 1 内表面（$r = R_1$）处外法向指向导体（$-bold(e)_r$），顺磁质 $M_1$ 沿切向 $bold(e)_phi$，故
  $ bold(j)_s = bold(M)_1 times bold(n) = M_1 (bold(e)_phi times (-bold(e)_r)) = M_1 bold(e)_z, quad j_s(R_1) = ((mu_(r 1) - 1) I)/(2 pi R_1). $
  方向#hl[与芯线上的电流方向相同]。内表面单位长度总磁化电流 $I_s' = j_s dot 2 pi R_1 = (mu_(r 1) - 1) I$（与 $I$ 同向）。
  #strong[讨论]：每一介质层的内、外表面各出现磁化电流，方向相反；$H$ 连续（同一 $r$ 相同），$B$、$M$ 在 $r=R$ 处因 $mu_r$ 不同而跃变。
]

#example("填满介质的螺绕环与螺线管")[
  #strong[题目]：平均半径 $R$、总匝数 $N$ 的细螺绕环（电流 $I$）内充满相对磁导率 $mu_r$ 的均匀介质。求：(1) 环内 $H, B, M$；(2) 介质表面磁化电流 $I_s$。

  #strong[解]：(1) 取环内同心圆为环路，只包围传导电流 $N I$：
  $ integral.cont bold(H) dot dif bold(l) = H dot 2 pi R = N I arrow.r H = (N I)/(2 pi R) = n I, quad n = N/(2 pi R). $
  $ B = mu_0 mu_r H = mu_0 mu_r n I, quad M = (mu_r - 1) H = (mu_r - 1) n I. $
  (2) 均匀磁化，磁化电流只在表面：沿环截面表面流动，单位长度磁化电流 $j_s = M = (mu_r - 1) n I$；侧面总磁化电流 $I_s = j_s dot l = (mu_r - 1) N I$（$l = 2 pi R$）。于是 $B = mu_0 n (I + I_s/l) = mu_0 n (I + (mu_r-1)I) = mu_0 mu_r n I$，自洽。
]

== 铁磁质

#thm("铁磁质的三个主要特点")[
  + #strong[相对磁导率很大且非常数]：$mu_r$ 可达 $10^2~10^5$，与 $B$（或 $H$）及磁化历史有关，$B$–$H$ 不成线性关系；
  + #strong[磁滞现象]：$B$ 的变化落后于 $H$ 的变化，$H$ 回到零时 $B$ 不为零（剩磁）；
  + #strong[居里温度]：温度超过居里点 $T_C$ 时铁磁性消失，变成顺磁质。$T_C$：铁约 $1043 "K"$（$770 degree "C"$），钴约 $1394 "K"$，镍约 $631 "K"$，钆约 $293 "K"$。
]

#defn("初始磁化曲线与磁滞回线")[
  从未磁化状态（$H=0, B=0$）开始增大 $H$ 得到的曲线称#strong[初始磁化曲线]；强磁场下曲线趋于平缓，对应#strong[饱和磁感应强度] $B_s$。将 $H$ 周期性正反变化，得到闭合的#strong[磁滞回线]，图上三个必读特征量：
  + $B_s$：饱和磁感应强度（回线右上端）；
  + $B_r$：#strong[剩磁]（$H=0$ 时的 $B$，回线与纵轴交点）；
  + $H_c$：#strong[矫顽力]（使 $B=0$ 所需的反向 $H$，回线与横轴交点）。
  回线所围面积一个周期内单位体积的磁滞损耗（转化为热）。磁滞回线关于原点不对称的历史依赖是铁磁质不可逆磁化的表现。
]

#table(columns: (0.9fr, 1.25fr, 1.3fr, 1.45fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([铁磁材料], [回线特征], [典型材料], [应用]),
  [软磁材料], [矫顽力小、易充退磁、回线窄、损耗小], [纯铁、硅钢、坡莫合金、铁氧体], [变压器、电机、继电器铁芯；高频用镍锌 / 锰锌铁氧体],
  [硬磁材料], [矫顽力大、剩磁大、回线宽], [碳钢、钨钢、钡铁氧体、钕铁硼], [永久磁铁、电磁仪表、扬声器],
  [矩磁材料], [回线接近矩形，$B_r approx B_s$，两剩磁态可控制翻转], [锰镁铁氧体等], [计算机存储元件、磁芯],
)

#insight("磁畴理论：为什么有磁滞、居里点与饱和")[
  铁磁质内部存在许多自发磁化的小区域——#strong[磁畴]（由电子自旋磁矩有序排列造成，尺度 $10^(-4)~10^(-2) "cm"$ 量级）。无外场时各磁畴取向杂乱，整体不显磁性。
  + #strong[弱场阶段]：自发磁化方向与外场接近的磁畴体积增大、相反的缩小——#hl[畴壁移动]（可逆，$mu_r$ 很大）；
  + #strong[中场阶段]：#hl[磁畴转向]，磁化方向整体转向外场；
  + #strong[强场阶段]：全部磁畴转向外场方向 → #hl[磁化饱和]。
  磁化时磁畴之间相互“摩擦”，畴壁移动在强场下不可逆，因此撤去外场后 $B$ 不能沿原路回到零 → 剩磁与#hl[磁滞]；回线面积即磁滞损耗。升温使热运动破坏磁畴内自旋的有序排列 → 超过居里点变为顺磁质。
]

#warn("本章易错三连")[
  ① 求介质中 $B$ 不能直接用真空公式 $B = mu_0 I/(2 pi r)$，那只是 $mu_0 H$；② $bold(H)$ 的环流只算#strong[传导电流] $I_c$，不是全电流；③ 铁磁质没有固定 $mu_r$，不能用 $B = mu_0 mu_r H$ 算一般磁化过程（除非题给某一工作点的 $mu_r$）。另外，$bold(B) = mu_0(bold(H)+bold(M))$ 是定义式，对任意介质成立；$bold(B)=mu bold(H)$ 只对各向同性线性介质成立。
]

#recap("2", [磁介质], [自测 2.1–2.5；例 2.1–2.4], [先找 $H$（只数传导电流），再 $B = mu H$、$M = chi_m H$，最后需要磁化电流用 $M times n$],
[介质安培环路：$H = I_c/(2 pi r)$；双层介质 $B_1, B_2; M_1, M_2$；螺绕环 $H = n I$、$B = mu_0 mu_r n I$；$j_s = M$；$mu_r = 1 + chi_m$],
[$H$ 与 $mu_r$ 无关；介质交界面 $H$ 切向连续；$mu_r = 1$ 退回真空公式],
[$integral.cont bold(H) dot dif bold(l) = sum I_c$ 的推导（把 $sum I_s$ 用 $integral.cont bold(M) dot dif bold(l)$ 换掉）；$bold(B) = mu_0(bold(H) + bold(M))$ 由均匀磁化圆柱叠加得出],
[① $H$ 不是磁场本身而是辅助量；② 抗磁质 $chi_m < 0$、$mu_r < 1$；③ 磁化电流只在均匀磁化时只出现于表面；④ 铁磁质 $mu_r$ 非常数，磁滞回线中 $B_r$ 对应 $H=0$、$H_c$ 对应 $B=0$],
([顺磁质与抗磁质磁化的微观机制有何不同？], [介质中安培环路定理为什么只含传导电流？], [均匀磁化的介质中磁化电流分布在哪里？], [铁磁质的 $B_s, B_r, H_c$ 各在回线何处？], [把铁磁质加热到居里点以上会怎样？]),
[① 顺磁：固有磁矩转向外场；抗磁：感应分子电流产生反向磁矩。#linebreak()
② 磁化电流已被 $bold(M)$ 项吸收进 $bold(H)$ 的定义。#linebreak()
③ 均匀磁化时只在表面，$j_s = M$。#linebreak()
④ $B_s$ 为饱和值；$B_r$ 为 $H=0$ 时的纵轴截距；$H_c$ 为 $B=0$ 时的横轴截距。#linebreak()
⑤ 失去铁磁性，变为顺磁质。]
) <end2>
