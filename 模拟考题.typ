// ============================================================
//  大学物理 B（下） 模拟考题与详解
//  编译：typst compile 模拟考题.typ 模拟考题与详解.pdf
// ============================================================
#set document(
  title: "大学物理 B（下） 模拟考题与详解",
  author: "wolllf (https://github.com/Ariestar)",
  keywords: ("大学物理B下", "模拟卷", "题型套路", "评分点", "Typst"),
)
#set page(
  paper: "a4", margin: (x: 1.85cm, y: 2.05cm), numbering: "1",
  header: context {
    set text(size: 8pt, fill: rgb("#7A8699"))
    grid(columns: (1fr, auto), align: (left, right), [大学物理 B（下） · 模拟考题与详解], [武汉大学 · 2026 秋])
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

#let qhead(t) = block(width: 100%, fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: (x: 0.8em, y: 0.55em), radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(fill: navy, weight: "bold")[#t]
]
#let scorebox(body) = block(width: 100%, fill: rgb("#FBF6EC"), stroke: (left: 3pt + amber), inset: (x: 0.85em, y: 0.5em), radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #set text(size: 9.5pt)
  #text(fill: amber, weight: "bold")[评分点]　#body
]

// ---------- 封面 ----------
#page(header: none, footer: none)[
  #v(2.2cm)
  #align(center)[
    #text(size: 13pt, fill: blue, font: ("Microsoft YaHei", "SimHei"))[武汉大学 · 大学物理 B（下）]
    #v(1.2em)
    #line(length: 70%, stroke: 1.5pt + navy)
    #v(1.1em)
    #text(size: 27pt, weight: "bold", fill: navy, font: ("Microsoft YaHei", "SimHei"))[模拟考题与详解]
    #v(0.7em)
    #text(size: 14pt, fill: blue)[题型套路决策表 · 随堂练 · A / B 两套模拟卷 · 评分点]
    #v(1.0em)
    #line(length: 70%, stroke: 1.5pt + navy)
  ]
  #v(1.7cm)
  #align(center)[
    #block(width: 86%, fill: rgb("#F3F6FA"), stroke: 0.5pt + rgb("#C9D3E0"), inset: 1.15em, radius: 4pt)[
      #set par(first-line-indent: 0em)
      #text(size: 10pt)[
        按第 23 章总结所附考试形式（闭卷 120 分钟；选择题 15 道 45 分 + 计算题 4 道 55 分）编制 A、B 两套模拟卷。
        第一部分为 10 类题型的「识别信号 → 步骤 → 检查」决策表与 10 道随堂练；第二部分为 A、B 两卷；
        第三部分为逐题详解与评分点，可自批打分。A 卷侧重第 1、3、5、8 章计算，B 卷侧重第 4、6、9、10 章计算。
      ]
    ]
  ]
  #v(3.4cm)
  #align(center)[
    #text(size: 10.5pt, fill: rgb("#7A8699"))[2026 年 12 月]
    #v(0.4em)
    #text(size: 10pt, fill: rgb("#7A8699"))[整理：wolllf  ·  GitHub：#link("https://github.com/Ariestar")[github.com/Ariestar]]
  ]
]

// ---------- 导航 ----------
#pagebreak()
#text(size: 19pt, weight: "bold", fill: navy)[使用说明与导航]
#set par(first-line-indent: 0pt, justify: false)
#v(4pt)
#sheet([做题顺序], [先看第一部分决策表与随堂练（约 20 分钟）；再限时 120 分钟做 A 卷或 B 卷（选择题 ≤ 15 分钟，计算题每题 20–25 分钟）；最后对照第三部分详解与评分点自批，把失分点写进主笔记附录 C。],
[自批规则], [选择题每题 3 分，只计对错；计算题按评分点逐条给分：公式 / 方向 / 代入 / 单位 / 结果各占分。公式对但方向错扣该步一半；只写结果无过程扣大部分。],
[难度定位], [A 卷：基础—中等，对应主笔记例 1、3、5、8；B 卷：中等—稍难，对应例 2、4、6、9、10。若 A 卷低于 70 分先回主笔记，若 A 卷 ≥ 80 分再做 B 卷。])
#v(4pt)
#text(size: 13pt, fill: navy, weight: "bold")[页码索引　蓝色页码可跳转]
#table(columns: (1.3fr, .8fr, .8fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 4.5pt,
  table.header([部分], [开始], [答案 / 详解]),
  [一 题型套路决策表 + 随堂练], [#jump("strategy")], [#jump("drill")],
  [二 A 卷（100 分）], [#jump("paper-a")], [#jump("sol-a")],
  [二 B 卷（100 分）], [#jump("paper-b")], [#jump("sol-b")],
)

// ============================================================
//  第一部分 题型套路与随堂练
// ============================================================
= 第一部分　题型套路决策表与随堂练

== 10 类题型：识别信号 → 步骤 → 检查 <strategy>

#table(columns: (1.05fr, 1.25fr, 1.9fr, 1.1fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题型], [识别信号], [步骤], [检查]),
  [1 求磁场分布], [无限长直导线 / 圆环 / 圆弧 / 螺线管 / 圆柱 / 螺绕环；「组合导线」], [对称或有圆弧：毕氏定律叠加（直导线 $cos theta_1 - cos theta_2$、圆弧 $phi/(2 pi)$、圆电流轴）；对称：安培环路 $H$ 或 $B$；运动电荷 $q bold(v) times hat(bold(r))$], [右手螺旋定方向；弧度制；$a$ 为垂直距离；延长线为 0],
  [2 磁场力与磁力矩], [「受力」「平衡」「力矩」「磁矩」「霍尔」], [安培力 $I bold(L)_("起→终") times bold(B)$（匀强）；非匀强积分 $ln$；洛伦兹力 $q bold(v) times bold(B)$；$M = m B sin theta$；霍尔 $U_H = I B/(n q d)$], [方向叉积；$theta$ 是 $n$ 与 $B$ 夹角；做功 / 不做功],
  [3 磁介质], [「介质中」「$mu_r$」「两层介质」], [$H$ 只数传导电流；$B = mu_0 mu_r H$；$M = (mu_r - 1)H$；$j_s = M$], [$H$ 与介质无关、连续；$mu_r = 1$ 退真空],
  [4 电磁感应], [「线圈转动」「运动棒 / 线框」「磁场随时间变」「自感 / 互感」「磁场能量」], [写 $Psi(t)$ 求导（法定负号）；动生 $integral (bold(v) times bold(B)) dot dif bold(l)$；感生先 $E_B$（内 $r/2 dot(B)$、外 $R^2/(2r) dot(B)$）再积分或辅助三角形 $Phi$；自感 $L = mu n^2 V$；$W_m = 1/2 L I^2$], [$Psi$ 乘 $N$；$q = Delta Psi/R$；转棒 $1/2 B omega l^2$；能量乘 2 的检查],
  [5 电磁场与电磁波], [「位移电流」「电容器极板间」「麦克斯韦方程组」「平面波」「坡印廷矢量」], [$j_D = partial bold(D)/partial t$，全电流环路；$rot bold(E) = -partial bold(B)/partial t$；$u = 1/sqrt(epsilon mu)$；$bold(S) = bold(E) times bold(H)$；$I = 1/2 E_0 H_0$], [$H$ 环流是全电流；$E, H$ 同相；波强 $1/2$],
  [6 光的干涉], [「双缝」「薄膜 / 油膜」「劈尖」「牛顿环」「迈克耳孙」「条纹移动」], [写 $delta$（含 $n_2$、$cos r$）；判半波损失（反射、光疏到光密、恰一次）；明 $k lambda$、暗 $(2k+1)lambda/2$；双缝 $d x/D$；劈尖 $l = lambda/(2 n_2 theta)$；牛顿环 $r_"暗"^2 = k R lambda$；迈克耳孙 $2 Delta d = N lambda$], [空气劈尖棱边暗；牛顿环中心暗；明环 $(2k-1)$；动镜往返 2],
  [7 光的衍射], [「单缝」「圆孔」「光栅」「缺级」「分辨本领」], [单缝暗 $a sin theta = k lambda$、中央宽 $2 f lambda/a$；圆孔 $theta = 1.22 lambda/D$；光栅 $d sin theta = k lambda$、缺级 $k = (d/a)k'$、$k_max < d/lambda$], [单缝明纹是近似；$d = a + b$；扣缺级要列所有 $k'$],
  [8 光的偏振], [「自然光」「偏振片」「马吕斯」「布儒斯特」「双折射」「偏振度」], [自然光过片减半；$I = I_0 cos^2 alpha$；$tan i_b = n_2/n_1$；$P = (I_max - I_min)/(I_max + I_min)$；o 光 ⊥ 主平面、e 光 ∥ 主平面], [反射光垂直入射面；方解石 $n_o > n_e$；两片正交加第三片有光 $1/8$],
  [9 狭义相对论], [「相对速度」「同时」「尺缩 / 钟慢」「动能 / 质能」「μ 子 / 飞船」], [$gamma$、洛伦兹变换（$v$ 方向！）、速度变换、$L = L_0/gamma$、$tau = gamma tau_0$、$m = gamma m_0$、$E_k = (gamma - 1)m_0 c^2$、$E^2 = p^2 c^2 + m_0^2 c^4$], [固有最长 / 最短；$gamma > 1$；动能是增量；同时性代 $Delta x$],
  [10 早期量子论与量子力学], [「黑体」「光电」「康普顿」「氢原子 / 玻尔」「德布罗意」「不确定关系」「波函数」「势阱」], [黑体 $sigma T^4$、$lambda_m T = b$；$h nu = A + e U_a$；$Delta lambda = lambda_c(1 - cos phi)$；$1/lambda = R_H(1/m^2 - 1/n^2)$、$E_n = -13.6/n^2$；$lambda = h/p$；$Delta x Delta p_x >= planck/2$；归一化；$E_n = n^2 h^2/(8 m a^2)$], [$h c = 1240 "eV" dot "nm"$；康普顿 $90 degree$ 为 $lambda_c$；玻尔 $n$ 取整；势阱 $n >= 1$],
)

== 随堂练（10 题，先做再对答案） <drill>

#table(columns: (0.4fr, 3.0fr, 1.9fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  table.header([序号], [随堂练题目], [答案与提示]),
  [1], [两根无限长平行直导线相距 $2a$，通有同向等值电流 $I$。求两线连线中点处的 $B$。], [$0$。两导线在中点磁场等大反向。],
  [2], [长直螺线管单位长度 $n$ 匝，电流 $I$，管内充满 $mu_r$ 介质。求管内 $H, B$。], [$H = n I$，$B = mu_0 mu_r n I$。],
  [3], [半圆形导线半径 $R$、电流 $I$ 垂直置于匀强磁场 $B$ 中，求安培力大小。], [$2 I R B$，等效直导线（直径）。],
  [4], [正方形线圈边长 $a$、匝数 $N$，绕中心轴在匀强磁场 $B$ 中以 $omega$ 匀速转动，求 $cal(E)_i$ 最大值。], [$N B a^2 omega$。磁链 $N B a^2 cos omega t$ 求导。],
  [5], [圆形极板电容器半径 $R$，充电时板间 $dif E/dif t = k$（常量）。求极板间 $r > R$ 的 $B$。], [$(mu_0 epsilon_0 R^2 k)/(2 r)$。全电流环路 $B dot 2 pi r = mu_0 epsilon_0 k pi R^2$。],
  [6], [空气劈尖 $lambda = 500 "nm"$，相邻暗纹间距 $2.0 "mm"$，求劈尖角。], [$theta approx lambda/(2 Delta l) = 1.25 times 10^(-4) "rad"$。],
  [7], [光栅 $d = 2.0 mu "m"$，$a = 0.50 mu "m"$，$lambda = 600 "nm"$ 垂直入射。最多可见几条谱线？], [$k_max < 3.33$ → $k = 0,+-1,+-2,+-3$；缺级 $k = 4k'$ 不在范围内 → 7 条。],
  [8], [自然光强度 $I_0$ 通过透振方向成 $45 degree$ 的两偏振片，出射光强？], [$(I_0)/2 cos^2 45 degree = I_0/4$。],
  [9], [飞船以 $0.6c$ 飞过地球，飞船上的钟过 $1 "s"$，地球系测得多少？], [$gamma = 1.25$，$tau = gamma tau_0 = 1.25 "s"$（固有时在飞船上为 $1 "s"$）。],
  [10], [氢原子基态能量 $-13.6 "eV"$，求 $n = 2$ 能量及 $2 -> 1$ 跃迁光子波长。], [$E_2 = -3.4 "eV"$；$Delta E = 10.2 "eV"$，$lambda = 1240/10.2 = 121.6 "nm"$（精确 $121.5 "nm"$）。],
)

#note("随堂练用法")[每题限时 1–2 分钟，口述「识别信号 → 用哪个公式 → 检查什么」；若能秒答，说明该类题型已经过关；卡住的题回到主笔记对应章速记卡与《习题精讲》对应例题。]

// ============================================================
//  第二部分 A / B 两套模拟卷
// ============================================================
= 第二部分　模拟考卷 A / B

== 模拟考卷 A（满分 100 分，120 分钟） <paper-a>

#qhead("一、选择题（15 小题，每小题 3 分，共 45 分。每题只有一个正确答案）")

+ 两根无限长平行直导线相距 $2a$，通有同向等值电流 $I$。两导线连线中点处的磁感应强度大小为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $0$], [B. $(mu_0 I)/(2 pi a)$],
    [C. $(mu_0 I)/(pi a)$], [D. $(2 mu_0 I)/(pi a)$],
  )

+ 质子与 $alpha$ 粒子（电荷 $2e$，质量 $4 m_p$）以相同速率垂直射入同一匀强磁场，其圆周轨道半径之比 $R_alpha : R_p$ 为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $1 : 1$], [B. $1 : 2$],
    [C. $2 : 1$], [D. $4 : 1$],
  )

+ 关于磁介质中的安培环路定理 $integral.cont_L bold(H) dot dif bold(l) = sum I_c$，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 环流只由穿过回路的传导电流决定，与磁化电流无关], [B. 环流由传导电流与磁化电流共同决定],
    [C. $bold(H)$ 就是磁场，与 $bold(B)$ 只差常数 $mu_0$], [D. 该定理只适用于真空中的磁场],
  )

+ 关于位移电流，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 位移电流由电荷定向移动产生], [B. 位移电流只能在导体中存在],
    [C. 位移电流会产生焦耳热], [D. 位移电流的本质是变化的电场，能在真空中存在],
  )

+ 空气劈尖干涉中，棱边（$e = 0$）处出现暗纹，其原因是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 上、下两界面反射都有半波损失，光程差为 0], [B. 上界面反射无半波损失，下界面有，光程差为 $lambda/2$],
    [C. 上界面反射有半波损失，下界面无，光程差为 $lambda/2$], [D. 空气膜太薄，光不能反射],
  )

+ 在杨氏双缝干涉实验中，若把整个装置浸入折射率 $n = 1.5$ 的透明液体中，则条纹间距 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 变为原来的 $1.5$ 倍], [B. 变为原来的 $2/3$],
    [C. 不变], [D. 变为原来的 $1/3$],
  )

+ 波长 $lambda$ 的单色平行光垂直照射单缝，若将缝宽 $a$ 减小为 $a/2$，其他不变，则中央明纹宽度 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 不变], [B. 变为原来的 $1/2$],
    [C. 变为原来的 $2$ 倍], [D. 变为原来的 $4$ 倍],
  )

+ 强度为 $I_0$ 的自然光通过两块透振方向成 $60 degree$ 的偏振片，透射光强为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $I_0$], [B. $I_0/2$],
    [C. $I_0/8$], [D. $I_0/4$],
  )

+ 自然光以布儒斯特角 $i_b$ 从空气入射到玻璃表面，则 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 反射光为部分偏振光，折射光为线偏振光], [B. 反射光为完全偏振光，振动垂直于入射面],
    [C. 反射光为完全偏振光，振动平行于入射面], [D. 反射光与折射光传播方向相同],
  )

+ 关于狭义相对论的时间延缓，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 固有时最短，运动时钟变慢], [B. 固有时最长，运动时钟变快],
    [C. 时间延缓只发生在垂直于运动方向上], [D. 双方都认为自己的钟慢],
  )

+ 电子的静能为 $0.511 "MeV"$，当它的动能等于静能时，其速率为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $0.50 c$], [B. $0.707 c$],
    [C. $0.866 c$], [D. $0.99 c$],
  )

+ 光电效应实验中，保持入射光频率不变而增大光强，则 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 遏止电压增大，饱和电流增大], [B. 遏止电压增大，饱和电流不变],
    [C. 遏止电压不变，饱和电流增大], [D. 遏止电压不变，饱和电流不变],
  )

+ 波长 $lambda_0 = 0.0100 "nm"$ 的 X 射线被静止自由电子散射，散射角 $phi = 90 degree$，则散射光波长偏移量 $Delta lambda$ 为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $0$], [B. $0.00122 "nm"$],
    [C. $0.00243 "nm"$], [D. $0.00486 "nm"$],
  )

+ 关于位置与动量的不确定关系 $Delta x Delta p_x >= planck/2$，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 它只适用于宏观物体], [B. 它是测量仪器不精确造成的误差],
    [C. 它表明微观粒子位置与动量不能同时具有确定值], [D. 它表明粒子的动量可以精确测定而与位置无关],
  )

+ 粒子在一维无限深势阱（宽 $a$）中处于 $n = 2$ 的定态，则其概率密度 $|psi_2|^2$ 在 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $x = a/2$ 处最大], [B. $x = a/2$ 处为零，$x = a/4$ 与 $3a/4$ 处最大],
    [C. 各处相等], [D. $x = a/4$ 处为零],
  )

#qhead("二、计算题（4 小题，共 55 分。必须写出公式、代入与结果）")

#text(fill: navy, weight: "bold")[A 二（1）（15 分）]　无限长直导线通有电流 $I_1 = 20 "A"$。求：
(1) 距导线 $a = 5.0 "cm"$ 处 $P$ 点的磁感应强度大小与方向；
(2) 一电子以速率 $v = 2.0 times 10^6 "m/s"$ 在 $P$ 点沿垂直于 $bold(B)$ 的方向运动，求其圆周运动半径与周期（$m_e = 9.11 times 10^(-31) "kg"$，$e = 1.60 times 10^(-19) "C"$）；
(3) 另有一根长 $l = 0.20 "m"$ 的直导线平行于 $I_1$ 放在距它 $b = 10 "cm"$ 处，通同向电流 $I_2 = 5.0 "A"$，求该导线所受磁力。

#text(fill: navy, weight: "bold")[A 二（2）（15 分）]　长 $L = 0.50 "m"$ 的金属棒 $O A$ 在均匀磁场 $B = 0.50 "T"$（垂直纸面向里）中绕 $O$ 点以角速度 $omega = 100 "rad/s"$ 在纸面内匀速转动。
(1) 求棒上动生电动势大小，并指出哪端电势高；
(2) 若用滑环和电刷把 $O$、$A$ 接到电阻 $R = 5.0 Omega$ 上构成回路，求感应电流与电阻消耗功率；
(3) 维持棒匀速转动需要的外力矩多大？（不计摩擦与自感）

#text(fill: navy, weight: "bold")[A 二（3）（12 分）]　牛顿环实验中，平凸透镜曲率半径 $R = 2.0 "m"$，平玻璃板上方为空气，用波长 $lambda = 600 "nm"$ 的单色光垂直照射。
(1) 求第 $k = 5$ 级暗环半径 $r_5$；
(2) 求第 $k = 5$ 级明环半径 $r'_5$；
(3) 若在透镜与玻璃板间充满水（$n = 1.33$），第 5 级暗环半径变为多少？
(4) 若只测得第 $k$ 级暗环半径 $r_k$ 与第 $k + 5$ 级暗环半径 $r_(k+5)$，写出求 $R$ 的公式（不代入数）。

#text(fill: navy, weight: "bold")[A 二（4）（13 分）]　一艘飞船以 $v = 0.80c$ 相对地球匀速飞往距地球 $L_0 = 4.0$ 光年的某恒星（距离由地球系测得）。
(1) 地球系测得飞船飞行时间是多少年？
(2) 飞船上测得的固有时是多少年？
(3) 飞船系中测得地球到该恒星的距离是多少光年？
(4) 若飞船静质量 $m_0 = 1.0 times 10^4 "kg"$，地球系测得飞船的动能是多少焦耳？（$1$ 光年 = 光在真空中传播 1 年的距离，用年作时间单位即可）

#pagebreak()

== 模拟考卷 B（满分 100 分，120 分钟） <paper-b>

#qhead("一、选择题（15 小题，每小题 3 分，共 45 分。每题只有一个正确答案）")

+ 带电粒子以速度 $bold(v)$ 与匀强磁场 $bold(B)$ 成 $theta$（$0 < theta < 90 degree$）角射入，其运动轨迹为螺旋线，螺距 $h$ 为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $(2 pi m v)/(q B)$], [B. $(2 pi m v sin theta)/(q B)$],
    [C. $(2 pi m v cos theta)/(q B)$], [D. $(2 pi m v)/(q B sin theta)$],
  )

+ 无限长密绕螺线管单位长度 $n$ 匝、电流 $I$，管外磁场为零，管内磁感应强度为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $mu_0 n I$], [B. $(1/2) mu_0 n I$],
    [C. $mu_0 N I$], [D. $(mu_0 I)/(2 pi r)$],
  )

+ 关于抗磁质，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $mu_r > 1$，$chi_m > 0$], [B. $mu_r < 1$，$chi_m < 0$，$bold(M)$ 与 $bold(B)_0$ 反向],
    [C. $mu_r >> 1$ 且随 $H$ 变化], [D. 分子具有固有磁矩且取向与外场一致],
  )

+ 关于楞次定律，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 感应电流的磁场总与原磁场反向], [B. 感应电流的磁场总是反抗原磁通量的变化],
    [C. 感应电动势的大小与磁通量成正比], [D. 感应电流的方向由线圈电阻决定],
  )

+ 真空中沿 $x$ 轴正向传播的平面电磁波，其电场沿 $y$ 轴，则磁场方向沿 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $+x$ 轴], [B. $-y$ 轴],
    [C. $+z$ 轴], [D. $-z$ 轴],
  )

+ 光从空气射向玻璃表面，下列情况中有半波损失的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 反射光], [B. 折射光],
    [C. 反射光和折射光都有], [D. 都没有],
  )

+ 圆孔衍射中，若增大圆孔直径 $D$（波长不变），则爱里斑半径与最小分辨角 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 都增大], [B. 都减小],
    [C. 爱里斑减小，最小分辨角增大], [D. 爱里斑增大，最小分辨角减小],
  )

+ 单轴晶体中，关于 o 光与 e 光的振动方向，正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. o 光振动平行于其主平面，e 光垂直于其主平面], [B. o 光振动垂直于其主平面，e 光平行于其主平面],
    [C. 两者都垂直于光轴], [D. 两者振动方向相同],
  )

+ 在惯性系 $S$ 中同时且相距 $Delta x$ 发生的两个事件，在相对 $S$ 沿 $x$ 轴运动的 $S'$ 系中 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 一定同时], [B. 一定不同时],
    [C. 若 $Delta x != 0$ 则不同时], [D. 无法判断],
  )

+ 某粒子的总能量是其静止能量的 2 倍，则其速率为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $0.50 c$], [B. $0.707 c$],
    [C. $0.866 c$], [D. $0.94 c$],
  )

+ 黑体温度升高时，其单色辐出度峰值波长 $lambda_m$ 与总辐出度 $E_B$ 分别 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 向长波移动，增大], [B. 向短波移动，增大],
    [C. 向短波移动，减小], [D. 不变，增大],
  )

+ 关于康普顿效应，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 波长偏移量随散射角增大而增大，与散射物质无关], [B. 波长偏移量随入射波长增大而增大],
    [C. 波长变长的成分来自光子与原子实的碰撞], [D. 可用经典波动理论解释],
  )

+ 关于波函数，下列说法正确的是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 波函数本身是粒子出现的概率], [B. $|Psi|^2$ 是概率密度，需满足归一化条件],
    [C. 波函数必须是实函数], [D. 波函数可以任意乘以常数而不需归一化],
  )

+ 一维无限深势阱中粒子的能量 $E_n$ 与势阱宽度 $a$ 的关系为 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. $E_n prop a$], [B. $E_n prop 1/a$],
    [C. $E_n prop 1/a^2$], [D. $E_n$ 与 $a$ 无关],
  )

+ 动生电动势的非静电力与感生电动势的非静电力分别是 $quad quad$。
  #grid(columns: (1fr, 1fr), gutter: 6pt,
    [A. 洛伦兹力与静电力], [B. 洛伦兹力与感生电场力],
    [C. 感生电场力与洛伦兹力], [D. 静电力与涡旋电场力],
  )

#qhead("二、计算题（4 小题，共 55 分。必须写出公式、代入与结果）")

#text(fill: navy, weight: "bold")[B 二（1）（14 分）]　圆形平行板电容器极板半径 $R = 0.10 "m"$，板间距 $d = 2.0 "mm"$，板间为真空。两极板间电压按 $U = U_0 sin omega t$ 变化，$U_0 = 200 "V"$，$omega = 1.0 times 10^4 "rad/s"$。
(1) 求极板间电场强度 $E(t)$ 与位移电流密度 $j_D(t)$；
(2) 求位移电流的最大值 $I_(D max)$；
(3) 当 $dif E/dif t$ 达最大值时，求极板间 $r = 0.050 "m"$ 处的磁感应强度 $B$；
(4) 若在极板间填满 $epsilon_r = 4.0$ 的电介质，位移电流密度变为原来的多少倍？

#text(fill: navy, weight: "bold")[B 二（2）（14 分）]　衍射光栅每毫米 500 条刻线，透光缝宽 $a = 0.50 mu "m"$，用波长 $lambda = 600 "nm"$ 的单色光垂直照射。
(1) 求光栅常数 $d$；
(2) 求第一级主极大的衍射角；
(3) 求最多可见的级次与缺级情况，并数出可见谱线总数；
(4) 若改用 $lambda' = 400 "nm"$ 的光，最多可见第几级？可见谱线共几条？

#text(fill: navy, weight: "bold")[B 二（3）（14 分）]　波长 $lambda_0 = 0.0200 "nm"$ 的 X 射线与静止自由电子发生康普顿散射，散射角 $phi = 90 degree$。
(1) 求散射光波长 $lambda'$ 与偏移量 $Delta lambda$；
(2) 求反冲电子的动能 $E_k$（用 eV 表示）；
(3) 求反冲电子的动量大小与方向（相对入射方向）；
(4) 若用该散射后的 X 射线照射逸出功 $A = 4.2 "eV"$ 的铝，能否产生光电效应？铝的红限波长是多少？

#text(fill: navy, weight: "bold")[B 二（4）（13 分）]　电子在一维无限深势阱中运动，势阱宽度 $a = 0.50 "nm"$。
(1) 求基态能量 $E_1$（用 eV 表示）与第 3 能级能量 $E_3$；
(2) 写出归一化的定态波函数 $psi_n(x)$ 与基态概率密度，指出基态概率最大位置；
(3) 求基态粒子在 $0 < x < a/3$ 区间内出现的概率；
(4) 若势阱宽度变为 $a' = 1.0 "cm"$，基态能量变为多少 eV？说明物理意义。

// ============================================================
//  第三部分 详解与评分点
// ============================================================
= 第三部分　A / B 卷答案、详解与评分点

== A 卷选择题答案与详解 <sol-a>

#table(columns: (0.45fr, 0.55fr, 3.9fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题], [答案], [解析]),
  [1], [A], [同向电流在中点磁场等大反向，$B = 0$。],
  [2], [C], [$R = m v/(q B)$，$R_alpha/R_p = (4/2) = 2$。],
  [3], [A], [$integral.cont bold(H) dot dif bold(l) = sum I_c$，$bold(M)$ 已吸收磁化电流；$bold(H)$ 是辅助量。],
  [4], [D], [位移电流 $j_D = partial bold(D)/partial t$，本质是变化电场，可在真空，无焦耳热。],
  [5], [B], [空气劈尖上界面玻璃→空气无损失、下界面空气→玻璃有损失，$e=0$ 时 $delta = lambda/2$ → 暗纹。],
  [6], [B], [$lambda' = lambda/n$，$Delta x' = D lambda' /d = Delta x/n = 2/3 Delta x$。],
  [7], [C], [中央明纹宽 $2 f lambda/a$，$a -> a/2$ → 宽度 2 倍。],
  [8], [C], [$I = (I_0)/2 cos^2 60 degree = (I_0)/2 times 1/4 = I_0/8$。],
  [9], [B], [布儒斯特角入射反射光完全偏振，振动垂直入射面；折射光部分偏振；$i_b + r = 90 degree$。],
  [10], [A], [固有时是同一只钟同地测得，最短；$tau = gamma tau_0$。],
  [11], [C], [$E_k = m_0 c^2$ → $gamma = 2$ → $v = sqrt(3)/2 c = 0.866c$。],
  [12], [C], [光强增大 → 光子数多 → 饱和电流增大；$U_a$ 只由频率决定，不变。],
  [13], [C], [$phi = 90 degree$ 时 $Delta lambda = lambda_c(1 - cos 90 degree) = lambda_c = 0.00243 "nm"$。],
  [14], [C], [不确定关系是波粒二象性的必然结果，不是仪器误差；只限微观但不是“只适用宏观”。],
  [15], [B], [$n = 2$ 波函数 $sin(2 pi x/a)$ 在 $a/2$ 为节点，峰值在 $a/4$ 与 $3a/4$。],
)

== A 卷计算题详解与评分点

#text(size: 11.5pt, fill: navy, weight: "bold")[A 二（1）（15 分）]
#strong[题目]：无限长直导线 $I_1 = 20 "A"$；(1) 距 $a = 5.0 "cm"$ 处 $B$；(2) 该处电子 $v = 2.0 times 10^6 "m/s"$ 垂直 $B$ 作圆周运动的 $R, T$；(3) 距 $b = 10 "cm"$ 处平行放置长 $l = 0.20 "m"$、同向 $I_2 = 5.0 "A"$ 的导线受力。
#linebreak()
#strong[解]：
(1) 无限长直导线磁场
$ B = (mu_0 I_1)/(2 pi a) = (4 pi times 10^(-7) times 20)/(2 pi times 0.050) = 8.0 times 10^(-5) "T" = 80 mu "T" $。
方向：右手螺旋（若电流向上，在导线右侧 $P$ 点磁场垂直纸面向里；按题图定）。
(2) 电子在匀强磁场中垂直 $bold(B)$ 运动，$bold(v) perp bold(B)$：
$ R = (m v)/(e B) = (9.11 times 10^(-31) times 2.0 times 10^6)/(1.60 times 10^(-19) times 8.0 times 10^(-5))) = 1.42 times 10^(-2) "m" = 1.42 "cm"; $
$ T = (2 pi m)/(e B) = (2 pi times 9.11 times 10^(-31)))/(1.60 times 10^(-19) times 8.0 times 10^(-5))) = 4.47 times 10^(-7) "s" $。
(3) 平行导线所在处 $B' = mu_0 I_1/(2 pi b) = (4 pi times 10^(-7) times 20)/(2 pi times 0.10) = 4.0 times 10^(-5) "T"$；
$ F = I_2 l B' = 5.0 times 0.20 times 4.0 times 10^(-5) = 4.0 times 10^(-5) "N"$，同向电流相吸，方向指向 $I_1$。
#scorebox[公式 $B = mu_0 I/(2 pi a)$ 对（2 分）；代入得 80 μT（2 分）；方向说明（1 分）；$R$ 公式（2 分）；$R$ 结果 1.42 cm（2 分）；$T$ 公式（1 分）；$T$ 结果 $4.47 times 10^(-7) "s"$（2 分）；$B'$ 与 $F$ 公式（2 分）；$F = 4.0 times 10^(-5) "N"$ 及“相吸”（1 分）。]

#text(size: 11.5pt, fill: navy, weight: "bold")[A 二（2）（15 分）]
#strong[题目]：长 $L = 0.50 "m"$ 的棒 $O A$ 在 $B = 0.50 "T"$ 中绕 $O$ 以 $omega = 100 "rad/s"$ 转动；(1) 动生电动势与高电势端；(2) 接 $R = 5.0 Omega$ 的电流与功率；(3) 维持匀速的外力矩。
#linebreak()
#strong[解]：
(1) 转棒动生电动势
$ cal(E) = 1/2 B omega L^2 = 1/2 times 0.50 times 100 times (0.50)^2 = 6.25 "V". $
方向：$bold(v) times bold(B)$ 沿棒由 $O$ 指向 $A$（$B$ 向里、$omega$ 使 $v$ 切向；按图定），#strong[$A$ 端电势高]（棒内非静电力由 $O$ 到 $A$）。
(2) 回路电流 $I = cal(E)/R = 6.25/5.0 = 1.25 "A"$；功率 $P = cal(E)^2/R = (6.25)^2/5.0 = 7.81 "W"$。
(3) 匀速转动，外力矩功率等于电功率（能量守恒）：
$ P_"外" = tau omega = P arrow.r tau = P/omega = 7.81/100 = 0.0781 "N" dot "m" $。
（也可由安培力对轴的力矩 $integral_0^L I B x dif x = 1/2 I B L^2$ 算，数值相同。）
#scorebox[$cal(E) = 1/2 B omega L^2$（3 分）；代入得 6.25 V（2 分）；$A$ 端电势高判断（2 分）；$I = cal(E)/R$（2 分）；$I = 1.25 "A"$（1 分）；$P = cal(E)^2/R = 7.81 "W"$（2 分）；力矩与功率关系 $P = tau omega$（2 分）；$tau = 0.078 "N" dot "m"$（1 分）。]

#text(size: 11.5pt, fill: navy, weight: "bold")[A 二（3）（12 分）]
#strong[题目]：牛顿环 $R = 2.0 "m"$，空气膜，$lambda = 600 "nm"$；(1) 第 5 级暗环半径；(2) 第 5 级明环半径；(3) 充水 $n = 1.33$ 后第 5 级暗环半径；(4) 由 $r_k, r_(k+5)$ 求 $R$ 的公式。
#linebreak()
#strong[解]：
(1) 空气膜牛顿环暗环：$r_"暗"^2 = k R lambda$，$k = 5$：
$ r_5 = sqrt(k R lambda) = sqrt(5 times 2.0 times 600 times 10^(-9))) = sqrt(6.0 times 10^(-6))) = 2.45 times 10^(-3) "m" = 2.45 "mm" $。
(2) 明环：$r_"明"^2 = (2k - 1) R lambda/2$，$k = 5$：
$ r'_5 = sqrt(9 R lambda/2) = sqrt(9 times 2.0 times 600 times 10^(-9)/2) = sqrt(5.4 times 10^(-6))) = 2.32 "mm" $。
(3) 充水（$n = 1.33$）后光程差变为 $2 n e + lambda/2$，暗环 $r^2 = k R lambda/n$：
$ r_5' = r_5/sqrt(n) = 2.45/sqrt(1.33) = 2.12 "mm" $。
(4) 由 $r_k^2 = k R lambda$、$r_(k+5)^2 = (k + 5) R lambda$，相减：
$ R = (r_(k+5)^2 - r_k^2)/(5 lambda) $。
#scorebox[暗环公式 $r^2 = k R lambda$（2 分）；$r_5 = 2.45 "mm"$（2 分）；明环公式 $(2k-1)$（2 分）；$r'_5 = 2.32 "mm"$（2 分）；充水 $r^2 = k R lambda/n$（2 分）；$R$ 公式（2 分）。]

#text(size: 11.5pt, fill: navy, weight: "bold")[A 二（4）（13 分）]
#strong[题目]：飞船 $v = 0.80c$ 飞往地球系测得距离 $4.0$ 光年的恒星；(1) 地球系时间；(2) 飞船固有时；(3) 飞船系测得距离；(4) $m_0 = 1.0 times 10^4 "kg"$ 时地球系测得动能。
#linebreak()
#strong[解]：
$ gamma = 1/sqrt(1 - 0.80^2) = 1/sqrt(0.36) = 5/3 = 1.667 $。
(1) 地球系中距离 $L_0 = 4.0 "ly"$，时间 $t = L_0/v = 4.0/0.80 = 5.0$ 年。
(2) 飞船上的钟测同一过程（飞船经过起点与到达终点为同一地点的事件）为固有时：
$ tau_0 = t/gamma = 5.0/(5/3) = 3.0 $ 年。
(3) 飞船系中地球与恒星间距离（相对飞船运动，长度收缩）：
$ L = L_0/gamma = 4.0 times 3/5 = 2.4 $ 光年。
（验证：$L = v tau_0 = 0.8c times 3.0 "年" = 2.4$ 光年，一致。）
(4) 动能
$ E_k = (gamma - 1) m_0 c^2 = (5/3 - 1) times 1.0 times 10^4 times (3.0 times 10^8)^2 = (2/3) times 9.0 times 10^(20)) = 6.0 times 10^(20)) "J" $。
#scorebox[$gamma = 5/3$（2 分）；$t = 5.0$ 年（2 分）；固有时判断与 $tau_0 = 3.0$ 年（3 分）；$L = 2.4$ 光年（3 分）；$E_k = (gamma - 1)m_0 c^2$（2 分）；结果 $6.0 times 10^(20)) "J"$（1 分）。]

== B 卷选择题答案与详解 <sol-b>

#table(columns: (0.45fr, 0.55fr, 3.9fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([题], [答案], [解析]),
  [1], [C], [平行分量 $v cos theta$ 做匀速直线；$h = v cos theta T = 2 pi m v cos theta/(q B)$。],
  [2], [A], [安培环路矩形得 $B l = mu_0 n l I$ → $B = mu_0 n I$；端口为一半。],
  [3], [B], [抗磁质 $mu_r < 1$，$chi_m < 0$，感应磁矩与外场反向；无固有磁矩。],
  [4], [B], [楞次定律：感应电流磁场反抗原磁通变化；A 只在磁通增大时成立。],
  [5], [C], [$bold(E) times bold(H)$ 沿 $+x$，$bold(e)_y times bold(e)_z = bold(e)_x$ → $H$ 沿 $+z$。],
  [6], [A], [光疏→光密界面反射有半波损失 $lambda/2$；折射无半波损失。],
  [7], [B], [$theta_1 prop lambda/D$，$D$ 增大 → 爱里斑与最小分辨角都减小，分辨本领提高。],
  [8], [B], [o 光振动垂直主平面；e 光振动平行主平面。],
  [9], [C], [$Delta t' = gamma(Delta t - v Delta x/c^2)$；$Delta t = 0$ 时 $Delta x != 0$ → $Delta t' != 0$。],
  [10], [C], [$E = gamma m_0 c^2 = 2 m_0 c^2$ → $gamma = 2$ → $v = sqrt(3)/2 c = 0.866c$。],
  [11], [B], [$lambda_m T = b$；$E_B = sigma T^4$；$T$ 升高 → $lambda_m$ 变短、$E_B$ 增大。],
  [12], [A], [$Delta lambda = lambda_c(1 - cos phi)$ 与 $lambda_0$、材料无关；变长成分来自自由电子。],
  [13], [B], [$|Psi|^2$ 是概率密度，需归一化；波函数可为复数，常数倍改变归一化。],
  [14], [C], [$E_n = n^2 h^2/(8 m a^2) prop 1/a^2$。],
  [15], [B], [动生非静电力为洛伦兹力 $q bold(v) times bold(B)$；感生非静电力为感生电场力 $q bold(E)_B$。],
)

== B 卷计算题详解与评分点

#text(size: 11.5pt, fill: navy, weight: "bold")[B 二（1）（14 分）]
#strong[题目]：圆形极板 $R = 0.10 "m"$、间距 $d = 2.0 "mm"$，$U = 200 sin(1.0 times 10^4 t) "V"$；(1) $E(t)$ 与 $j_D(t)$；(2) $I_(D max)$；(3) $dif E/dif t$ 最大时 $r = 0.050 "m"$ 处 $B$；(4) 填 $epsilon_r = 4.0$ 介质后 $j_D$ 变为几倍。
#linebreak()
#strong[解]：
(1) 极板间匀强电场 $E = U/d = (200 sin omega t)/(2.0 times 10^(-3))) = 1.0 times 10^5 sin(1.0 times 10^4 t) "V/m"$。
位移电流密度 $j_D = epsilon_0 (partial E)/(partial t) = epsilon_0 E_0 omega cos omega t$
$ j_D = 8.85 times 10^(-12) times 1.0 times 10^5 times 1.0 times 10^4 cos omega t = 8.85 times 10^(-3)) cos(1.0 times 10^4 t) "A/m"^2 $。
(2) 位移电流 $I_D = j_D pi R^2$（极板间电场均匀），最大值
$ I_(D max) = j_(D 0) pi R^2 = 8.85 times 10^(-3) times pi times (0.10)^2 = 2.78 times 10^(-4) "A" $。
(3) 当 $dif E/dif t$ 最大（$cos omega t = 1$，$j_D = j_(D 0)$），$r = 0.050 "m" < R$：
$ B = (mu_0 j_D r)/2 = (4 pi times 10^(-7) times 8.85 times 10^(-3) times 0.050)/2 = 2.78 times 10^(-10) "T" $。
（方向：由位移电流方向用右手螺旋；充电 / 放电按 $U$ 的符号段定。）
(4) 填介质 $bold(D) = epsilon_0 epsilon_r bold(E)$，$j_D = partial D/partial t = epsilon_r epsilon_0 partial E/partial t$，故变为原来的 $epsilon_r = 4.0$ 倍。
#scorebox[$E(t)$ 表达式（2 分）；$j_D = epsilon_0 partial E/partial t$（2 分）；$j_D$ 振幅 $8.85 times 10^(-3) "A/m"^2$（2 分）；$I_D = j_D pi R^2$（2 分）；$I_(D max) = 2.78 times 10^(-4) "A"$（2 分）；$B = mu_0 j_D r/2$（2 分）；$B = 2.78 times 10^(-10) "T"$（1 分）；$epsilon_r$ 倍（1 分）。]

#text(size: 11.5pt, fill: navy, weight: "bold")[B 二（2）（14 分）]
#strong[题目]：光栅 500 线 / mm，$a = 0.50 mu "m"$，$lambda = 600 "nm"$ 垂直入射；(1) $d$；(2) 第一级衍射角；(3) 最大级次、缺级与谱线总数；(4) 改用 $lambda' = 400 "nm"$ 时最大级次与谱线数。
#linebreak()
#strong[解]：
(1) $d = (1 "mm")/500 = 2.0 times 10^(-3) "mm" = 2.0 mu "m"$。
(2) 光栅方程 $d sin theta_1 = lambda$：$sin theta_1 = 600 "nm"/(2000 "nm") = 0.300$ → $theta_1 = 17.5 degree$。
(3) $k_max < d/lambda = 2.0/0.600 = 3.33$ → $k_max = 3$。缺级 $k = (d/a) k' = 4 k'$，$k = +-4, +-8, dots$（超出 $k_max$ 范围，无缺级）。可见级次 $k = 0, +-1, +-2, +-3$，共 #strong[7 条]。
(4) $lambda' = 400 "nm"$：$k_max < d/lambda' = 2.0/0.400 = 5.0$，严格 $sin theta < 1$ → $k_max = 4$；缺级 $k = 4 k'$ → $k = +-4$ 缺级。可见 $k = 0, +-1, +-2, +-3$，共 #strong[7 条]。
#scorebox[$d = 2.0 mu "m"$（2 分）；光栅方程与 $theta_1 = 17.5 degree$（3 分）；$k_max < d/lambda$ 判 $k_max = 3$（2 分）；缺级 $k = 4k'$ 说明（2 分）；可见 7 条（2 分）；$lambda' = 400 "nm"$ 时 $k_max = 4$ 且 $+-4$ 缺级（2 分）；可见仍 7 条（1 分）。]

#text(size: 11.5pt, fill: navy, weight: "bold")[B 二（3）（14 分）]
#strong[题目]：$lambda_0 = 0.0200 "nm"$ 的 X 射线康普顿散射 $phi = 90 degree$；(1) 散射光波长 $lambda'$ 与偏移量 $Delta lambda$；(2) 反冲电子动能；(3) 电子动量大小与方向；(4) 用散射后 X 射线照射铝（$A = 4.2 "eV"$）能否光电效应及铝红限。
#linebreak()
#strong[解]：
(1) $Delta lambda = lambda_c(1 - cos 90 degree) = lambda_c = 0.00243 "nm"$；$lambda' = 0.0200 + 0.00243 = 0.02243 "nm"$。
(2) 光子能量 $E_0 = h c/lambda_0 = 1240/0.0200 = 62000 "eV" = 62.0 "keV"$；$E' = 1240/0.02243 = 55283 "eV" = 55.28 "keV"$；
$ E_k = E_0 - E' = 62000 - 55283 = 6717 "eV" approx 6.72 "keV" $。
(3) 入射光子沿 $+x$，散射光子沿 $+y$：$bold(p)_e = (h/lambda_0) bold(e)_x - (h/lambda') bold(e)_y$，
$ p_e = h sqrt(1/lambda_0^2 + 1/(lambda')^2) = (6.63 times 10^(-34)))/(10^(-12)) sqrt((1/0.0200)^2 + (1/0.02243)^2) = 6.63 times 10^(-22) times sqrt(2500 + 1987) = 6.63 times 10^(-22) times 67.0 = 4.44 times 10^(-20) "kg" dot "m/s" $。
方向：与 $+x$ 轴夹角 $theta$ 满足 $tan theta = (1/lambda')/(1/lambda_0) = lambda_0/lambda' = 0.892$ → $theta = 41.7 degree$（电子向 $+y$ 的反方向，即第四象限反冲，相对入射方向偏 $180 degree - 41.7 degree = 138.3 degree$）。
(4) 散射后 X 射线能量 $55 "keV" >> 4.2 "eV"$ → #strong[能产生光电效应]；铝红限 $lambda_0' = h c/A = 1240/4.2 = 295 "nm" approx 296 "nm"$。
#scorebox[偏移公式与 $Delta lambda = 0.00243 "nm"$（2 分）；$lambda' = 0.02243 "nm"$（2 分）；$E_0$ 与 $E'$（2 分）；$E_k = 6.72 "keV"$（2 分）；动量矢量式与大小 $4.44 times 10^(-20)$（3 分）；方向 $138 degree$ / 与 $+x$ 成 $42 degree$（1 分）；能发生光电效应与红限 296 nm（2 分）。]

#text(size: 11.5pt, fill: navy, weight: "bold")[B 二（4）（13 分）]
#strong[题目]：电子在一维无限深势阱 $a = 0.50 "nm"$ 中；(1) $E_1$ 与 $E_3$；(2) 归一化波函数、基态概率密度与最大位置；(3) 基态在 $0 < x < a/3$ 的概率；(4) $a' = 1.0 "cm"$ 时 $E_1$ 及物理意义。
#linebreak()
#strong[解]：
(1) $E_1 = h^2/(8 m_e a^2) = (6.63 times 10^(-34))^2/(8 times 9.11 times 10^(-31) times (0.50 times 10^(-9))^2) = 2.41 times 10^(-19) "J" = 1.51 "eV"$。
$E_3 = 9 E_1 = 13.6 "eV"$。
(2) $psi_n(x) = sqrt(2/a) sin((n pi x)/a)$（$0 < x < a$），阱外为 0；基态 $psi_1 = sqrt(2/a) sin(pi x/a)$，$|psi_1|^2 = (2/a) sin^2(pi x/a)$；最大在 $x = a/2$。
(3) $P = integral_0^(a/3) (2/a) sin^2((pi x)/a) dif x = [x/a - (sin(2 pi x/a))/(2 pi)]_0^(a/3) = 1/3 - (sin(2 pi/3))/(2 pi) = 1/3 - 0.138 = 0.195$（$19.5%$）。
(4) $E_1' = E_1 (a/a')^2 = 1.51 "eV" times ((0.50 times 10^(-9)))/(1.0 times 10^(-2)))^2 = 1.51 times 2.5 times 10^(-15) "eV" = 3.8 times 10^(-15) "eV"$，几乎为零且能级间隔无法分辨 → 宏观尺度（$a$ 大）量子化消失，回归经典连续能量。
#scorebox[$E_1 = h^2/(8 m a^2)$ 与 $1.51 "eV"$（3 分）；$E_3 = 9 E_1 = 13.6 "eV"$（2 分）；归一化波函数与概率密度（2 分）；最大位置 $a/2$（1 分）；概率积分与 $0.195$（3 分）；$E_1 prop 1/a^2$ 与宏观极限（2 分）。]

#note("自批统计表")[
  #table(columns: (0.9fr, 0.7fr, 0.7fr, 1.5fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4pt,
    table.header([题型], [A 卷得分], [B 卷得分], [失分回查]),
    [选择题（45）], [ ], [ ], [主笔记对应章速记「题型索引」],
    [计算（55）], [ ], [ ], [《习题精讲》同章例题 + 附录 C 易错清单],
    [总分（100）], [ ], [ ], [低于 70 → 先回主笔记；≥ 80 → 限时再做另一卷],
  )
]
