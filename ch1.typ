#import "template.typ": *

= 第一章 真空中的恒定磁场（课件第 12 章） <begin1>
#import "review.typ": start, recap
#start("1", [电流在周围空间产生怎样的磁场？磁场又如何反过来作用于电流与运动电荷？],
  [电流密度 $bold(j)$ → 毕奥–萨伐尔定律 $dif bold(B)$ → 叠加求 $bold(B)$ → 两条定理：$∯_S bold(B) dot dif bold(S)=0$、$integral.cont_L bold(B) dot dif bold(l)=mu_0 sum I$ → 安培力 $dif bold(F)=I dif bold(l) times bold(B)$ 与洛伦兹力 $bold(F)=q bold(v) times bold(B)$],
  [静电场高斯定理与环路定理、叠加积分、叉积与右手螺旋、圆周运动向心力],
  [先由电流分布积分出 $bold(B)$，再用安培环路定理处理对称情形；受力一律先判方向再算大小],
  [毕奥–萨伐尔定律；无限长直导线、圆电流轴线的 $bold(B)$；安培环路定理；$bold(F)=q bold(v) times bold(B)$；安培力公式],
  [直导线与圆电流磁场；组合导线、载流圆柱、螺线管、螺绕环；半圆安培力；霍尔效应],
  [用安培环路定理求无限长直导线与螺线管磁场；洛伦兹力不做功],
  [磁感线闭合、磁场无源有旋；磁矩 $bold(M)=bold(m) times bold(B)$ 使线圈转向；霍尔效应判别载流子类型])

#exam("本章重点分级（对应第 23 章基本要求 1–6 条）")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [电流密度、连续性方程、欧姆定律微分式、电动势], [★★], [选择：$bold(j)=sigma bold(E)$ 方向与电流方向#linebreak() 电动势由电源本身决定],
    [$bold(B)$ 的定义与洛伦兹力], [★★★], [$bold(F)=q bold(v) times bold(B)$ 方向与大小#linebreak() 与电场力对比],
    [毕奥–萨伐尔定律及应用], [★★★], [直导线、圆弧、圆电流轴线#linebreak() 组合导线叠加、旋转带电体等效电流],
    [磁通量与磁场高斯定理], [★★★], [非均匀磁场 $Phi=integral bold(B) dot dif bold(S)$#linebreak() 半球面、矩形框、闭合曲面通量为零],
    [安培环路定理及应用], [★★★], [直导线、均匀载流圆柱、螺线管、螺绕环#linebreak() 环路绕向与电流正负号],
    [安培力、磁力矩、磁力功], [★★★], [半圆导线等效直导线#linebreak() $bold(M)=bold(m) times bold(B)$，磁矩 $bold(m)=N I S bold(n)$],
    [带电粒子在磁场中的运动], [★★★], [圆运动半径与周期、螺旋线螺距#linebreak() 速度选择器、质谱仪],
    [霍尔效应], [★★★], [霍尔电压 $U_H=I B / (n q d)$、$R_H$ 正负判类型#linebreak() 测载流子浓度与磁场],
  )
]

#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　本章所有选择题几乎都先问「方向」：电流方向 → 右手螺旋定 $bold(B)$ 方向 → 再用叉积定力与力矩方向。符号错了，大小算对也不得分。]

== 恒定电流：电流密度、欧姆定律微分式与电动势

#defn("电流与电流密度")[
  + #strong[电流强度]：$I = (dif q)/(dif t)$，单位 A（基本单位）。规定#hl[正电荷定向漂移方向]为电流方向；金属中自由电子漂移方向与电流相反。电流是标量，但谈方向时指「正电荷流向」。
  + #strong[电流密度]：空间某点 $bold(j) = (dif I)/(dif S_perp) bold(n)$，方向为该点正电荷运动方向，大小等于单位时间通过垂直于运动方向单位面积的电量。单位 $"A/m"^2$。
  + 通过任意曲面 $S$ 的电流：$I = integral.surf_S bold(j) dot dif bold(S)$；曲面法向取定后，$bold(j) dot dif bold(S)$ 可正可负。
  + #strong[载流子微观图像]：$j = n q v_d$（$n$ 为载流子数密度，$q$ 为每载流子电荷含符号，$v_d$ 为定向漂移速率），$I = n q S v_d$。
]

#warn("电流密度是矢量，电流是标量")[
  在分支电路中不能说「电流密度方向」，要指明是正电荷运动方向；$n$ 是数密度（单位 $"m"^(-3)$），不是总个数。电子导电时 $q = -e$，微观公式中的 $v_d$ 与 $I$ 方向相反，所以 $j = n e v_d$ 中 $v_d$ 取漂移速率大小时要看清符号约定。
]

#thm("电流连续性方程与稳恒条件")[
  任意闭合曲面 $S$（法向取外法向）：
  $ ∯_S bold(j) dot dif bold(S) = -(dif q_"内")/(dif t). $
  #hl[稳恒电流] 时电荷分布不随时间变化，$dif q_"内" / dif t = 0$，故
  $ ∯_S bold(j) dot dif bold(S) = 0, $
  即流进任一闭合面的电流等于流出的电流（节点电流定律的普遍形式）。
]

#thm("欧姆定律及微分形式")[
  $ I = U/R, quad R = rho l/S quad ("均匀柱形导体"), quad R = integral rho (dif l)/S quad ("非均匀"). $
  取一小段微流管 $dif l$、截面积 $dif S$，两端电压 $dif U = E dif l$，电流 $dif I = j dif S$，代入 $dif U = (rho dif l / dif S) dif I$ 得
  $ bold(j) = sigma bold(E) = bold(E)/rho quad (sigma = 1/rho "为电导率"). $
  矢量式表明 #hl[电流密度方向与电场方向一致（各向同性导体）]；这是欧姆定律的微分形式，适用于每一点，而 $I=U/R$ 是整体关系。
]

#defn("电动势")[
  要维持稳恒电流，必须有非静电力 $bold(F)_k$ 把正电荷从负极经电源内部搬到正极。定义非静电场 $bold(E)_k = bold(F)_k / q$，
  $ cal(E) = integral_(-)^(+) bold(E)_k dot dif bold(l) quad ("电源内部，负极→正极") = integral.cont bold(E)_k dot dif bold(l). $
  电动势是#hl[标量]，习惯规定经电源内部由负极指向正极为正；其大小由电源性质决定，与外电路无关。单位 V。
  例：化学电池 $approx 1.5$ V；铅蓄电池 $approx 2$ V；光电池、发电机靠光电效应、磁场力提供非静电力。
]

#example("铜导线中的电流密度与电子漂移速率（课件 §12 例，数据改编）")[
  #strong[题目]：均匀铜导线直径 $d = 2.0 "mm"$，通有电流 $I = 10 "A"$（取单位体积自由电子数 $n = 8.4 times 10^28 "m"^(-3)$，电子电量绝对值 $e = 1.6 times 10^(-19) "C"$）。求：(1) 电流密度大小 $j$；(2) 自由电子定向漂移速率平均值 $v_d$。

  #strong[解]：(1) 横截面积 $S = pi d^2 / 4 = pi (2.0 times 10^(-3))^2 / 4 = 3.14 times 10^(-6) "m"^2$，
  $ j = I/S = 10/(3.14 times 10^(-6)) approx 3.2 times 10^6 "A/m"^2. $
  (2) 由 $I = n e v_d S$（大小）：
  $ v_d = I/(n e S) = j/(n e) = (3.2 times 10^6)/(8.4 times 10^28 times 1.6 times 10^(-19)) approx 2.4 times 10^(-4) "m/s". $
  #strong[讨论]：漂移速率比热运动速率（$approx 10^5 "m/s"$）小 9 个数量级；接通电源后电场以光速传播，因此灯「立刻」亮。
]

#method("电流类问题：识别信号 → 步骤 → 检查")[
  #strong[识别信号]：题目给直径/电流/载流子密度，或给电阻率与电压，求 $j, v_d, E$。
  #linebreak()
  #strong[步骤]：① 面积用 $pi d^2/4$，不要用 $pi d^2$；② 微观用 $I = n q S v_d$，宏观用 $j = sigma E$；③ 若是电阻分布，先写 $dif R = rho dif l / S$ 再积分。
  #linebreak()
  #strong[检查]：$j$ 单位为 $"A/m"^2$，$v_d$ 常为 $10^(-5)~10^(-4) "m/s"$ 量级；电阻串并联公式只对均匀截面成立。
]

== 基本磁现象与磁感应强度

#insight("磁现象的本质")[
  1820 年奥斯特发现电流使磁针偏转，安培随后发现平行载流导线间相互作用，并提出#hl[分子圆电流假说]：一切磁现象都起源于电荷的运动（导线中定向移动的电荷、原子中电子绕核与自旋运动）。磁极总是成对出现（无磁单极），这是磁感线闭合、磁场无源的根源。
]

#defn("磁感应强度 B 的定义")[
  在磁场中放一以速度 $bold(v)$ 运动的正试探电荷 $q$：
  + 当 $bold(v)$ 沿某个特殊方向（或其反向）时，磁力为零；该特殊方向就是小磁针静止时 #hl[N 极指向]；
  + 当 $bold(v)$ 与该方向垂直时，磁力最大，记为 $F_max$。
  $ B = (F_max)/(q v) quad ("大小"), quad bold(B) "指向小磁针 N 极" quad ("方向"). $
  更一般地，洛伦兹力为 $bold(F) = q bold(v) times bold(B)$（$bold(F) perp bold(v)$ 且 $perp bold(B)$，右手螺旋）。
  单位：特斯拉 $1 "T" = 1 "N"/(1 "A" dot 1 "m") = 1 "Wb/m"^2$；$1 "T" = 10^4 "G"$（高斯）。
  常用数量级：地磁场 $approx 0.5 "G" = 5 times 10^(-5) "T"$；永磁体表面 $0.1~1 "T"$。
]

#cmptbl(
  [对比项], [静电场 $bold(E)$], [磁场 $bold(B)$],
  [定义式], [$bold(E)=bold(F)/q$，方向为试探正电荷受力方向], [$B=F_max/(q v)$，方向为小磁针 N 极指向],
  [基本力], [电场力 $bold(F)=q bold(E)$，做功、可改变动能], [洛伦兹力 $bold(F)=q bold(v) times bold(B)$，#key[永不做功]],
  [场线], [起于正电荷、止于负电荷（或无穷远），不闭合], [闭合曲线，无起点终点，与电流成右手螺旋],
  [高斯定理], [$∯_S bold(E) dot dif bold(S) = q_"内"/epsilon_0$（有源）], [$∯_S bold(B) dot dif bold(S) = 0$（无源）],
  [环路定理], [$integral.cont bold(E) dot dif bold(l) = 0$（无旋、保守）], [$integral.cont bold(B) dot dif bold(l) = mu_0 sum I$（有旋、非保守）],
  [能量], [$w_e = 1/2 epsilon_0 E^2$], [$w_m = B^2/(2 mu_0)$（真空）],
)

== 毕奥–萨伐尔定律及其应用

#thm("毕奥–萨伐尔定律（真空，稳恒电流）")[
  电流元 $I dif bold(l)$ 在矢径 $bold(r)$（由电流元指向场点）处产生的磁感应强度
  $ dif bold(B) = (mu_0)/(4 pi) (I dif bold(l) times hat(bold(r)))/(r^2) = (mu_0)/(4 pi) (I dif bold(l) times bold(r))/(r^3), $
  大小 $dif B = (mu_0)/(4 pi) (I dif l sin theta)/(r^2)$，$theta$ 为 $I dif bold(l)$ 与 $bold(r)$ 的夹角；方向由 $dif bold(l) times hat(bold(r))$ 的右手螺旋决定。真空磁导率
  $ mu_0 = 4 pi times 10^(-7) "N/A"^2 = 4 pi times 10^(-7) "T" dot "m/A". $
  总磁场由叠加原理：$bold(B) = integral dif bold(B)$。#key[实际计算一律先分解成分量再积分]，因为各电流元的 $dif bold(B)$ 方向通常不同。
]

#warn("毕奥–萨伐尔定律的三个前提")[
  ① 只适用于#strong[真空]中的#strong[稳恒电流]（恒定电流分布，电流线闭合）；② $bold(r)$ 必须是「由电流元指向场点」，反向则结果整体变号；③ $dif bold(l)$ 的方向就是电流方向，负电荷运动产生的电流方向与其运动方向相反。
]

=== 三种必背标准结果

#fml[无限长直载流导线（距离 $a$ 处）：
  $ B = (mu_0 I)/(2 pi a), quad "方向：右手握住导线，拇指指电流，四指绕向即 " bold(B) " 方向". $
  有限长直导线（$a$ 为场点到导线所在直线的垂直距离，$theta_1, theta_2$ 分别为#hl[从导线起始端和终止端指向场点的矢径与电流方向的夹角]）：
  $ B = (mu_0 I)/(4 pi a)(cos theta_1 - cos theta_2). $
  半无限长导线：一端在垂足处（$theta_1 = pi/2$）或场点在端面垂线上（$theta_2 = pi/2$）时 $B = mu_0 I / (4 pi a)$；场点在导线延长线上时 $B = 0$。][$a$ 为垂直距离；无限长对应 $theta_1 -> pi, theta_2 -> 0$]

#fml[圆电流轴线上（半径 $R$，轴线坐标 $x$ 自圆心量起）：
  $ B = (mu_0 I R^2)/(2(R^2 + x^2)^(3/2)), quad "方向沿轴线，与电流成右手螺旋". $
  圆心处（$x=0$）：$B_0 = (mu_0 I)/(2 R)$；圆心角为 $phi$（弧度）的圆弧在圆心处：
  $ B = (mu_0 I phi)/(4 pi R) = (phi)/(2 pi) times (mu_0 I)/(2 R). $][$R$ 为半径；$phi$ 用弧度；远处 $x >> R$ 时 $B approx mu_0 I R^2/(2 x^3)$]

#fml[无限长密绕直螺线管（单位长度 $n$ 匝，电流 $I$）：内部 $B = mu_0 n I$，均匀，方向沿轴并满足右手螺旋；外部 $B = 0$。端口处与半无限长螺线管内部：$B = 1/2 mu_0 n I$。
  螺绕环（总匝数 $N$，环内半径 $r$）：环内 $B = (mu_0 N I)/(2 pi r)$，环外 $B = 0$；细环 $B = mu_0 n I$（$n = N/(2 pi r)$）。][密绕、匝距远小于半径、忽略端部效应；螺绕环取环内同心圆为环路]

#fml[运动电荷（电量 $q$，速度 $bold(v)$，场点相对电荷矢径 $bold(r)$）：
  $ bold(B) = (mu_0)/(4 pi) (q bold(v) times hat(bold(r)))/(r^2) = (mu_0)/(4 pi) (q bold(v) times bold(r))/(r^3). $
  大小 $B = (mu_0)/(4 pi) (|q| v sin theta)/(r^2)$，$theta$ 为 $bold(v)$ 与 $bold(r)$ 夹角；$q<0$ 时方向与 $q bold(v) times hat(bold(r))$ 一致（已含符号）。][$v << c$，匀速运动，无加速度辐射]

#note("推导主线：为什么是这些形状")[
  直导线：$dif B = (mu_0 I / 4 pi) dif x sin theta / r^2$，代 $x = a cot theta$ 化成 $integral sin theta dif theta$，得 $cos theta_1 - cos theta_2$。
  圆电流轴线：$dif bold(l) perp bold(r)$ 且各 $dif bold(B)$ 垂直分量抵消，只剩轴向 $dif B_x = dif B sin alpha = dif B dot R/r$，$r = sqrt(R^2+x^2)$，积分得 $R^2/(R^2+x^2)^(3/2)$。
  螺线管：把每匝圆电流的轴线公式沿轴积分（$x = R cot beta$），或直接用安培环路定理，二者都给出 $mu_0 n I$。
]

#example("电子做圆周运动的圆心磁场（课件例）")[
  #strong[题目]：电子（电荷量为 $e$、质量为 $m$）以速率 $v$ 沿半径为 $R$ 的圆轨道做匀速圆周运动。求圆心处磁感应强度 $bold(B)$ 的大小与方向。

  #strong[解]：电子绕行一周时间 $T = 2 pi R / v$，等效圆电流大小 $I = e/T = e v / (2 pi R)$；因电子带负电，等效电流方向与电子运动方向#key[相反]。圆心处
  $ B = (mu_0 I)/(2 R) = (mu_0 e v)/(4 pi R^2), quad "方向由等效电流用右手螺旋判断". $
  用角速度 $omega = v/R$ 写为 $B = mu_0 e omega / (4 pi R)$。
]

#example("旋转带电圆盘在盘心处的磁场（课件例，两种方法）")[
  #strong[题目]：半径为 $R$ 的均匀带电薄圆盘，面电荷密度 $sigma > 0$，绕过盘心且垂直盘面的轴以角速度 $omega$ 转动。求盘心 $O$ 处的磁感应强度。

  #strong[解]（方法一，取圆环）：取半径 $r$、宽 $dif r$ 的圆环，电荷 $dif q = sigma 2 pi r dif r$；转动周期 $T = 2 pi / omega$，等效电流
  $ dif I = (dif q)/T = sigma omega r dif r. $
  它在圆心产生的磁场 $dif B = (mu_0 dif I)/(2 r) = 1/2 mu_0 sigma omega dif r$，所有圆环方向相同，故
  $ B = integral_0^R 1/2 mu_0 sigma omega dif r = 1/2 mu_0 sigma omega R, quad "方向沿转轴，由 " omega " 的右手螺旋确定". $
  方法二（取面元）：$dif q = sigma dif S = sigma r dif r dif theta$，$dif I = dif q omega/(2 pi)$，对 $theta$ 从 $0$ 到 $2 pi$ 积分；因每个面元的 $dif bold(B)$ 方向均垂直盘面，矢量和直接代数相加，结果相同。
]

#example("组合载流导线的叠加（课件例）")[
  #strong[题目]：一导线由直导线 $a b$、圆心角为 $120 degree$ 的圆弧 $b c$（半径 $R$）和直导线 $c d$ 串联而成，电流为 $I$。两段直导线所在直线均通过圆心 $O$（$O$ 在 $a b$、$c d$ 的延长线上）。求 $O$ 处磁感应强度。

  #strong[解]：① $a b$ 段与 $c d$ 段：$O$ 在其延长线上，$dif bold(l) times hat(bold(r)) = 0$，贡献为 0；② 圆弧 $b c$：圆心角 $phi = 120 degree = 2 pi/3$，
  $ B_(b c) = (mu_0 I phi)/(4 pi R) = (mu_0 I)/(6 R), quad "方向：由圆弧电流绕向用右手螺旋判断". $
  总场即 $B_O = mu_0 I/(6 R)$，垂直纸面（由 $b c$ 电流方向定进出）。
]

#example("无限长载流薄板的磁场（课件例）")[
  #strong[题目]：一无限大薄导体板位于 $x O y$ 平面内，面电流密度为 $i$（A/m，沿 $y$ 轴正方向）。求板外距板面 $d$ 处的磁感应强度 $bold(B)$ 的大小与方向。

  #strong[解]：把板看成无限多平行细导线，每根线电流 $dif I = i dif x$。在板外某点，由对称性知垂直板面的 $x$ 分量两两抵消，只剩平行板面的 $y$ 分量；距板 $x$ 处的细条在该点产生的 $dif B = (mu_0 i dif x)/(2 pi r)$，其中 $r = sqrt(x^2 + d^2)$，且 $dif B_y = dif B dot d/r$。积分
  $ B = integral_(-oo)^(+oo) (mu_0 i dif x)/(2 pi) dot d/(x^2 + d^2) = (mu_0 i)/2. $
  方向：#hl[平行于板面且垂直于电流方向]，板两侧反向（右手定则：四指沿电流，拇指由板面一侧指向另一侧）。
]

== 磁通量、磁感线与磁场的高斯定理

#defn("磁感线（B 线）与磁通量")[
  + 磁感线上每点切线方向为该点 $bold(B)$ 方向，疏密表示 $B$ 大小；磁感线#hl[恒闭合、不相交]，与电流方向成右手螺旋。
  + 通过曲面 $S$ 的#strong[磁通量]：$Phi_m = integral.surf_S bold(B) dot dif bold(S)$（单位 Wb，$1 "Wb" = 1 "T" dot "m"^2$）。匀强磁场中平面 $Phi = B S cos theta$，$theta$ 为 $bold(B)$ 与法线 $bold(n)$ 的夹角。
  + 闭合曲面取#hl[外法向]：穿入为负、穿出为正。
]

#thm("磁场的高斯定理")[
  $ ∯_S bold(B) dot dif bold(S) = 0. $
  物理意义：#hl[磁场是无源场]，不存在磁单极子；磁感线无头无尾。与静电场 $∯_S bold(E) dot dif bold(S) = q/epsilon_0$ 形成鲜明对比。
]

#example("匀强磁场中半球面的磁通量（课件例）")[
  #strong[题目]：匀强磁场 $bold(B)$ 沿 $z$ 轴正向，半球面半径为 $R$、开口底面垂直于 $B$。求通过半球曲面的磁通量 $Phi$。

  #strong[解]：把半球面与底面（半径 $R$ 的圆面，法向向下）组成闭合曲面。由高斯定理 $Phi_"曲" + Phi_"底" = 0$。底面法向向下，$bold(B) dot bold(n)_"底" = -B$，故 $Phi_"底" = -B pi R^2$，于是
  $ Phi_"曲" = -Phi_"底" = B pi R^2. $
  穿入半球的磁感线全部从另一侧穿出，净通量为 0，但#key[单个曲面的通量不是 0]。
]

#example("无限长直导线旁矩形线框的磁通量（课件例）")[
  #strong[题目]：无限长直导线通有电流 $I$，其旁共面放置一矩形线框：与导线平行的边长为 $l$、垂直于导线的边长为 $a$，线框近边到导线的距离为 $d$。求穿过线框的磁通量。

  #strong[解]：导线磁场 $B(x) = mu_0 I / (2 pi x)$，方向垂直线框平面，且在线框内各处同向。取距导线 $x$、宽 $dif x$、高 $l$ 的窄条，$dif Phi = B(x) l dif x$：
  $ Phi = integral_d^(d+a) (mu_0 I)/(2 pi x) l dif x = (mu_0 I l)/(2 pi) ln((d+a)/d). $
  #key[不能直接用 $Phi = B S cos theta$]，因为 $B$ 随 $x$ 变化，必须积分。
]

#method("磁通量计算：识别信号 → 步骤 → 检查")[
  #strong[识别信号]：出现「穿过某面积 / 线框的磁通量」且 $B$ 不均匀（直导线、同轴电缆、长直导线附近的线框）。
  #linebreak()
  #strong[步骤]：① 写出该处 $B(x)$；② 取面元 $dif S$ 使其上 $B$ 处处相同且与面元法向同向，$dif Phi = B(x) dif S$；③ 定积分上下限按几何距离（常出现 $ln$）。
  #linebreak()
  #strong[检查]：结果是否与 $a -> 0$ 时趋于 0；$d$ 增大时是否减小；量纲 $mu_0 I l$ 为 Wb，$ln$ 无量纲。
]

== 安培环路定理及其应用

#thm("真空中恒定磁场的安培环路定理")[
  $ integral.cont_L bold(B) dot dif bold(l) = mu_0 sum_(i) I_i, $
  其中 $sum I_i$ 是穿过以 $L$ 为边界的任意曲面的电流代数和。约定：若电流流向与回路 $L$ 的绕行方向成#hl[右手螺旋]关系，则 $I_i$ 取正，反之取负。$bold(B)$ 是 $L$ 上各点的#key[总磁场]（不仅由被围电流产生），但环流只由被围电流决定。
  物理意义：磁场是#hl[有旋场（涡旋场）]，$integral.cont bold(B) dot dif bold(l) != 0$，不是保守场。该定理对任意闭合回路成立，但只有#key[对称性]（无限长直导线、无限大平面、密绕螺线管、螺绕环、均匀载流圆柱）时才能用来反求 $bold(B)$。
]

#method("安培环路定理求 B：识别信号 → 步骤 → 检查")[
  #strong[识别信号]：题目求「无限长 / 均匀载流圆柱 / 密绕螺线管 / 螺绕环 / 无限大平板」的磁场分布。
  #linebreak()
  #strong[步骤]：① 判对称性，选环路（同心圆、矩形、沿轴矩形）；② 令环路上 $B$ 大小相等、方向沿切向（或某些边 $B perp dif bold(l)$ 或 $B=0$）；③ 规定绕向 → 定电流正负 → 写 $B dot 2 pi r = mu_0 I_"内"$；④ 分段讨论 $r<R$ 与 $r>R$，$I_"内"$ 用电流密度乘面积。
  #linebreak()
  #strong[检查]：$r=R$ 处两段表达式是否连续；$r -> oo$ 时 $B -> 0$；$r->0$ 时 $B -> 0$。
]

#example("无限长均匀载流圆柱体的磁场（课件例）")[
  #strong[题目]：半径 $R$ 的无限长圆柱导体，电流 $I$ 均匀分布，求导体内外的 $B(r)$。

  #strong[解]：取半径 $r$ 的同心圆为安培环路，绕向与电流成右手螺旋。
  当 $r < R$：$I_"内" = I (pi r^2)/(pi R^2) = I r^2/R^2$，$B dot 2 pi r = mu_0 I r^2/R^2$，得
  $ B = (mu_0 I r)/(2 pi R^2) quad (r <= R); $
  当 $r >= R$：$I_"内" = I$，$B dot 2 pi r = mu_0 I$，得
  $ B = (mu_0 I)/(2 pi r) quad (r >= R). $
  方向沿切向，右手螺旋。$r=R$ 处两式相等 $B=mu_0 I/(2 pi R)$；内部 $B$ 随 $r$ 线性增大，外部按 $1/r$ 衰减（等效于全部电流集中在轴线上）。
]

#example("载流密绕长直螺线管与螺绕环（课件例）")[
  #strong[题目]：(1) 无限长密绕螺线管单位长度 $n$ 匝、电流 $I$，求管内 $B$；(2) 螺绕环总匝数 $N$、电流 $I$，环内外半径远大于截面，求环内 $B(r)$。

  #strong[解]：(1) 取一边在管内沿轴、对边在管外的矩形回路，令管内边长为 $l$ 且与 $B$ 同向。管外 $B=0$，两短边 $B perp dif bold(l)$，故环流 $= B l$；穿过回路的电流匝数为 $n l$，$B l = mu_0 n l I$，得
  $ B = mu_0 n I quad ("管内均匀，方向沿轴，右手螺旋"). $
  (2) 取环内半径 $r$ 的同心圆，$B dot 2 pi r = mu_0 N I$，$B = mu_0 N I / (2 pi r)$；环外环路不包围电流或内外电流抵消，$B=0$。细环 $r approx R$ 时 $B approx mu_0 (N/(2 pi R)) I = mu_0 n I$。
]

#note("电场与磁场的通量–环量对照（课件第 99 张）")[
  #table(columns: (0.9fr, 1.6fr, 1.6fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
    table.header([], [$bold(E)$ 静电场], [$bold(B)$ 稳恒磁场]),
    [通量], [$∯ bold(E) dot dif bold(S) = sum q/epsilon_0$], [$∯ bold(B) dot dif bold(S) = 0$],
    [环量], [$integral.cont bold(E) dot dif bold(l) = 0$], [$integral.cont bold(B) dot dif bold(l) = mu_0 sum I$],
  )
]

== 磁场对载流导线与线圈的作用

#thm("安培定律与均匀磁场中的安培力")[
  电流元在磁场中受力：$dif bold(F) = I dif bold(l) times bold(B)$（大小 $dif F = I dif l B sin theta$，方向由叉积与右手螺旋定）。
  积分：$bold(F) = integral I dif bold(l) times bold(B)$。
  #hl[均匀磁场中任意形状载流导线受力等效于从起点到终点的直导线]：$bold(F) = I bold(L)_("起→终") times bold(B)$。闭合线圈在匀强磁场中合力为零。非均匀磁场必须分量积分。
]

#example("半圆形载流导线在均匀磁场中的受力（课件例）")[
  #strong[题目]：半径为 $R$、电流为 $I$ 的半圆形刚性导线 $M N$ 置于与其平面垂直的均匀磁场 $B$ 中（磁场指向纸内），求导线所受磁力。

  #strong[解]：等效直导线法：从 $M$ 到 $N$ 的矢量长为 $2R$，方向沿直径。$F = I (2R) B sin 90 degree = 2 I R B$，方向#hl[垂直于直径 $M N$、平行于磁场所在平面的横向]（具体由 $I bold(L)_("M→N") times bold(B)$ 定）。也可取 $dif bold(l) = R dif alpha$ 分量积分：沿直径方向分量 $dif F cos alpha$ 对称抵消，垂直分量 $dif F sin alpha$ 积分得 $I B R integral_0^pi sin alpha dif alpha = 2 I B R$，与等效法一致。
  #strong[讨论]：若在 $M$、$N$ 间补一根电流也为 $I$ 的直导线，其受力同样为 $2 I R B$，说明「等效直导线」结论普遍成立（仅限匀强磁场）。
]

#example("无限长直电流旁有限长载流导线的受力（课件例）")[
  #strong[题目]：无限长直导线通电流 $I_1$；在其旁垂直放置长为 $l$、电流为 $I_2$ 的直导线，近端距长导线 $d$，导线与长导线共面且垂直于它。求 $I_2$ 所受磁力。

  #strong[解]：$I_1$ 在距离 $r$ 处产生 $B = mu_0 I_1/(2 pi r)$，方向垂直导线所在平面。取距长导线 $r$、长 $dif r$ 的电流元，$dif F = I_2 B dif r = mu_0 I_1 I_2 dif r/(2 pi r)$，各电流元受力同向：
  $ F = integral_d^(d+l) (mu_0 I_1 I_2)/(2 pi r) dif r = (mu_0 I_1 I_2)/(2 pi) ln((d+l)/d). $
  方向：用 $I_2 dif bold(l) times bold(B)$ 判断；结果出现 $ln$ 是「非均匀磁场」的标志。
]

#thm("平行长直载流导线间作用力")[
  相距 $d$ 的两无限长平行导线，电流 $I_1, I_2$：单位长度受力
  $ (dif F)/(dif l) = (mu_0 I_1 I_2)/(2 pi d). $
  #hl[同向电流相吸，反向电流相斥]。（历史上曾用此定义安培：$d=1"m"$、单位长度受力 $2 times 10^(-7) "N/m"$ 时电流为 1 A；2019 年后安培改用基本电荷定义。）
]

#thm("均匀磁场对载流线圈的磁力矩")[
  定义平面载流线圈的#strong[磁矩]：$bold(m) = N I S bold(n)$，$N$ 匝数、$S$ 面积、$bold(n)$ 为线圈正法向，方向与电流成#hl[右手螺旋]。
  匀强磁场中线圈受力矩：
  $ bold(M) = bold(m) times bold(B), quad M = N I S B sin theta, $
  $theta$ 为 $bold(n)$ 与 $bold(B)$ 的夹角（注意不是线圈平面与 $B$ 的夹角）。
  平衡：$theta = 0$（$bold(m) parallel bold(B)$）#hl[稳定平衡]，$M=0$；$theta = pi$ #key[不稳定平衡]；$theta = pi/2$ 时 $M_max = N I S B$。
  磁力与磁力矩的功（$I$ 恒定）：$A = I Delta Phi$（单匝）；$N$ 匝线圈 $A = N I Delta Phi = I Delta Psi$，其中磁链 $Psi = N Phi$。力矩形式 $dif A = M dif phi = -m dif(B cos theta)$。
]

#example("圆线圈的磁力矩（课件例）")[
  #strong[题目]：半径 $R$、电流 $I$ 的圆线圈置于匀强磁场 $B$ 中，线圈法线与 $B$ 垂直。求其所受磁力矩。

  #strong[解]：线圈磁力合力为零（闭合线圈在匀强磁场中 $bold(F)=0$）；磁矩大小 $m = I pi R^2$，法线与 $B$ 夹角 $theta = 90 degree$，
  $ M = m B sin 90 degree = I pi R^2 B, quad "方向 " bold(M) = bold(m) times bold(B). $
  此时线圈有使 $bold(m)$ 转向 $bold(B)$ 的趋势（法线转向磁场方向）。
]

== 磁场对运动电荷的作用

#thm("洛伦兹力与带电粒子在均匀磁场中的运动")[
  电荷 $q$ 在电磁场中受力 $bold(F) = q(bold(E) + bold(v) times bold(B))$；纯磁场力 $bold(F) = q bold(v) times bold(B)$ #hl[不做功]，只改变速度方向不改变速率。
  + $bold(v) parallel bold(B)$：$F=0$，匀速直线运动。
  + $bold(v) perp bold(B)$：匀速圆周运动，向心力由洛伦兹力提供 $q v B = m v^2 / R$：
    $ R = (m v)/(q B), quad T = (2 pi m)/(q B), quad f = (q B)/(2 pi m). $
    $R$ 与速率成正比，$T$ 与速率和半径无关。
  + $bold(v)$ 与 $bold(B)$ 成 $theta$：分解为平行分量 $v cos theta$（匀速直线）与垂直分量 $v sin theta$（圆周），合成为螺旋线：
    $ R = (m v sin theta)/(q B), quad h = v cos theta dot T = (2 pi m v cos theta)/(q B). $
]

#insight("三个仪器同一原理，只差「先选速度、再偏转、再测偏转」")[
  + #strong[速度选择器]：电场 $E$ 与磁场 $B$ 垂直，$q E = q v B$ → 只有 $v = E/B$ 的粒子沿直线通过（与电荷正负、质量无关）。
  + #strong[质谱仪]：经速度选择器后进入偏转磁场 $B_0$，$R = m v / (q B_0)$；若经电压 $U$ 加速 $q U = 1/2 m v^2$，则 $R = 1/B_0 sqrt(2 m U / q)$，$m = q B_0^2 R^2 / (2 U)$，由落点 $R$ 分辨同位素。
  + #strong[磁聚焦]：从同一点出发、$v cos theta$（沿 $B$ 分量）相同的粒子，螺距 $h$ 相同，经过一个周期 $T$ 后在轴上同一点相聚（$T$ 与 $theta$ 无关的近似下）。
]

#thm("霍尔效应")[
  长 $l$、宽 $b$、厚 $d$ 的导体/半导体中沿长度方向通电流 $I$，外加垂直厚度方向的磁场 $B$。载流子受洛伦兹力偏转，在侧面堆积形成横向电场，稳定时 $q E_H = q v B$，$E_H = v B$；霍尔电压
  $ U_H = E_H b = v B b = (I B)/(n q d), quad "其中用 " I = n q v b d. $
  定义霍尔系数 $R_H = 1/(n q)$，则 $U_H = R_H I B / d$。
  #hl[$R_H > 0$ 为空穴导电（p 型），$R_H < 0$ 为电子导电（n 型）]；反推载流子数密度 $n = I B / (q d U_H)$。霍尔元件可做高斯计测磁场、测载流子浓度、判别半导体类型。
]

#example("霍尔效应测载流子浓度与判别类型（课件例）")[
  #strong[题目]：一厚度 $d = 0.10 "mm"$ 的半导体薄片沿 $+x$ 方向（向右）通有电流 $I = 10 "mA"$，置于垂直纸面向里、大小 $B = 0.30 "T"$ 的均匀磁场中。测得薄片上下两侧的横向霍尔电压大小 $U_H = 6.0 "mV"$，且上表面电势高于下表面。求该半导体的载流子数密度 $n$，并判断它是 n 型还是 p 型半导体。

  #strong[解]：由 $U_H = I B / (n e d)$：
  $ n = (I B)/(e d U_H) = (10 times 10^(-3) times 0.30)/(1.6 times 10^(-19) times 1.0 times 10^(-4) times 6.0 times 10^(-3)) approx 3.1 times 10^22 "m"^(-3). $
  类型判断：用 $bold(F) = q bold(v) times bold(B)$ 看向哪一侧偏转。磁场向里。若载流子为正：$v$ 向右，$v times B$ 向上 → 正电荷偏向上表面，上表面带正电，与实测一致，故 $R_H = 1/(n q) > 0$，为 #hl[p 型（空穴导电）]。若载流子为电子：$v$ 向左，电子受洛伦兹力向上偏转，但电子带负电，上表面应带负电，与实测矛盾。
]

== 本章公式总表（课件「需要记忆的几个常用结果」）

#table(columns: (1.35fr, 2.1fr, 1.35fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([电流分布], [$B$ 大小], [方向 / 备注]),
  [无限长直导线（距 $a$）], [$mu_0 I/(2 pi a)$], [右手螺旋环绕导线],
  [半无限长直导线（端面垂线）], [$mu_0 I/(4 pi a)$], [无限长的一半],
  [有限长直导线], [$mu_0 I/(4 pi a)(cos theta_1 - cos theta_2)$], [$theta$ 为矢径与电流方向夹角],
  [圆弧圆心（圆心角 $phi$）], [$mu_0 I phi/(4 pi R)$], [$phi$ 弧度；右手螺旋],
  [圆电流圆心 / 轴线上], [$mu_0 I/(2R)$ 或 $mu_0 I R^2/(2(R^2+x^2)^(3/2))$], [沿轴，右手螺旋],
  [无限长螺线管内部], [$mu_0 n I$], [端口 $mu_0 n I/2$；外部 0],
  [螺绕环内部], [$mu_0 N I/(2 pi r)$], [环外 0],
  [均匀载流圆柱], [$mu_0 I r/(2 pi R^2)$（内）；$mu_0 I/(2 pi r)$（外）], [切向],
  [运动电荷], [$(mu_0/4 pi) |q| v sin theta/r^2$], [方向 $q bold(v) times hat(bold(r))$],
)

#recap("1", [真空中的恒定磁场], [自测 1.1–1.5；例 1.1–1.6], [先定方向，再算大小：右手螺旋定 $B$，叉积定 $F$、$M$],
[毕氏定律积分（直导线 / 圆弧 / 圆电流）；安培环路定理（圆柱 / 螺线管 / 螺绕环）；$F = B I L$ 等效直线；$M = m B sin theta$；$R = m v/(q B)$、$T = 2 pi m/(q B)$；$U_H = I B/(n q d)$],
[直导线公式中的 $a$ 是垂直距离；有限长直导线角度从两端量起；螺线管 $n = N/l$ 不是 $N$；安培力方向用 $I bold(L)_("起→终") times bold(B)$ 验一次],
[安培环路定理（选对称环路、电流代数和）；洛伦兹力不做功],
[① 安培环路只适用对称场；② 圆电流轴线的 $B$ 沿轴，圆心 $B = mu_0 I / 2 R$ 不要与轴线远处混淆；③ 磁力矩公式中 $theta$ 是法线与 $B$ 的夹角；④ 霍尔系数符号含载流子电荷符号],
([粒子在 $B$ 中做圆周运动的 $R$、$T$ 是否与速率有关？], [磁感线为何闭合？由此得什么定理？], [均匀载流圆柱内部 $B(r)$ 与 $r$ 成什么关系？], [匀强磁场中闭合线圈受力、力矩各如何？], [霍尔电压 $U_H$ 与哪些量有关？如何分辨 n 型 p 型？]),
[① $R = m v/(q B)$ 与速率成正比；$T = 2 pi m/(q B)$ 与速率无关。#linebreak()
② 无磁单极，磁感线无始无终 → $∯ bold(B) dot dif bold(S)=0$。#linebreak()
③ $B = mu_0 I r/(2 pi R^2) prop r$（线性增大）。#linebreak()
④ 合力 $bold(F)=0$（闭合）；力矩 $bold(M)=bold(m) times bold(B)$，$M=N I S B sin theta$。#linebreak()
⑤ $U_H = I B/(n q d)$；$R_H>0$ 为 p 型，$R_H<0$ 为 n 型。]
) <end1>
