#import "template.typ": *

= 第三章 电磁感应（课件第 14 章） <begin3>
#import "review.typ": start, recap
#start("3", [磁通变化如何在回路中激起电动势？动生与感生电动势的非静电力分别是什么？],
  [法拉第定律 $cal(E)_i = -(dif Psi)/(dif t)$ → 感应电流与电量 → 动生：洛伦兹力 $bold(E)_k = bold(v) times bold(B)$ → 感生：涡旋电场 $integral.cont bold(E)_B dot dif bold(l) = -(dif Phi)/(dif t)$ → 自感 $Psi = L I$、互感 $Psi_(21) = M I_1$ → 磁场能量 $W_m = 1/2 L I^2$、$w_m = B^2/(2 mu)$],
  [磁通量积分、安培环路定理求螺线管 $B$、功能关系、楞次定律判方向],
  [先算磁通 $Phi(t)$ 或 $Psi(t)$ 再对时间求导；动生用 $integral (bold(v) times bold(B)) dot dif bold(l)$，感生先求 $E_B$ 再积分路径],
  [法拉第定律 $cal(E)_i = -dif Psi/dif t$；动生 $cal(E) = integral (bold(v) times bold(B)) dot dif bold(l)$；感生 $integral.cont bold(E)_B dot dif bold(l) = -dif Phi/dif t$；$cal(E)_L = -L dif I/dif t$；$W_m = 1/2 L I^2$；$w_m = B^2/(2 mu)$],
  [旋转线圈；动生：转棒、导轨、直导线旁运动棒；感生：圆柱磁场中直棒、圆环；自感：螺线管、同轴电缆；互感：双线圈、直导线与线框；磁能：同轴电缆],
  [感生电场环流公式；$integral.cont bold(H) dot dif bold(l) = sum I_c$ 推出螺线管 $L$；$W_m = 1/2 L I^2$ 的电路推导；磁能密度由螺线管导出],
  [涡旋电场无源有旋、非保守；楞次定律是能量守恒的体现；动生与感生是同一法拉第定律的两种表现；自感 $L$ 只由几何与介质决定])

#exam("本章重点分级（对应第 23 章基本要求 1–4 条）")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [法拉第定律、楞次定律、感应电量], [★★★], [旋转线圈 $cal(E)(t)$、$I(t)$、$q$#linebreak() 直导线旁运动线框#linebreak() 电量只看磁链变化量],
    [动生电动势], [★★★], [转棒 $1/2 B omega l^2$#linebreak() 导轨 $B l v$、安培力与功率#linebreak() 非均匀磁场中运动棒积分],
    [感生电动势与感生电场], [★★★], [圆柱匀磁场 $E_B = r/2 thin dot(B)$（内）、$R^2/(2r) thin dot(B)$（外）#linebreak() 棒上电动势：半径方向为 0、弦长 $1/2 l h thin dot(B)$#linebreak() 用 $epsilon = -dif Phi/dif t$ 与辅助三角形],
    [自感与互感], [★★★], [$L = mu n^2 V$、螺绕环 $L$#linebreak() 同轴电缆 / 双线单位长度自感#linebreak() $M = k sqrt(L_1 L_2)$、直导线与矩形框],
    [磁场能量], [★★★], [$W_m = 1/2 L I^2$#linebreak() $w_m = B^2/(2 mu) = 1/2 mu H^2$#linebreak() 同轴电缆单位长度磁能],
  )
]

#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　本章计算题的两条主线：①「求 $Phi(t)$ → 求导得 $cal(E)_i$ → 交流电方程」；②「判断非静电力是谁 → 沿导线积分」。符号若与所设正方向相反，只说明实际方向相反，大小取绝对值。]

== 电磁感应的基本定律

#defn("电磁感应现象与楞次定律")[
  只要穿过导体回路的磁通量发生变化，回路中就有感应电动势和感应电流产生，称为电磁感应。
  #strong[楞次定律]：感应电流产生的磁场总是#hl[反抗原磁通量的变化]。原磁通增大时感应磁场与原磁场反向；原磁通减小时同向。它本质上是能量守恒定律在电磁感应中的体现（要克服感应磁力做功）。
]

#thm("法拉第电磁感应定律 / 楞次定律")[
  $ cal(E)_i = -(dif Phi)/(dif t) quad ("单匝回路"), quad cal(E)_i = -(dif Psi)/(dif t) = -N (dif Phi)/(dif t) quad ("N 匝，磁链 " Psi = N Phi). $
  负号是楞次定律的数学表达：$cal(E)_i$ 的正负号相对所设回路绕向；规定回路绕向与法线 $bold(n)$ 成右手螺旋，则 $Phi$ 为通过该回路以 $bold(n)$ 为法线的磁通（$bold(B) dot bold(n)$ 代数和）。求方向：$dif Phi/dif t > 0$ 时 $cal(E)_i < 0$，即感应电动势与所设绕向相反。
  感应电流：$I_i = cal(E)_i/R$；通过回路的#strong[感应电量]（$N$ 匝，总电阻 $R$）：
  $ q_i = integral_(t_1)^(t_2) I_i dif t = -1/R integral_(t_1)^(t_2) (dif Psi)/(dif t) dif t = -(Psi_2 - Psi_1)/R = (Psi_1 - Psi_2)/R. $
  #hl[感应电量只与磁链的始末变化量有关，与变化快慢和过程无关]；而感应电动势与变化率有关。
]

#method("电磁感应计算：识别信号 → 步骤 → 检查")[
  #strong[识别信号]：题目含「线圈转动 / 运动 / 电流随时间变化 / 磁场变化」，求 $cal(E)_i(t)$、$I_i(t)$、$q$。
  #linebreak()
  #strong[步骤]：① 选回路正绕向，定法线 $bold(n)$（右手螺旋）；② 写任意时刻的 $Psi(t)$ 或 $Phi(t)$（含角度、距离、电流时间函数，注意$B$ 的分布）；③ 对其求导并加负号得 $cal(E)_i(t)$；④ 电量用 $q = Delta Psi / R$。
  #linebreak()
  #strong[检查]：交流电形式的 $cal(E)_i$ 应是 $sin$ 或 $cos$ 且幅度含 $omega$；匀速运动的 $cal(E)$ 与 $v$ 成正比；结果符号相对所设绕向。
]

#example("旋转正方形线圈的感应电动势、电流与电量（课件例 12）")[
  #strong[题目]：匝数 $N$、边长 $a$、总电阻 $R$ 的正方形线圈在均匀磁场 $B$ 中绕垂直于 $B$ 的中心轴以角速度 $omega$ 匀速转动。$t=0$ 时线圈法线 $bold(n)$ 与 $bold(B)$ 夹角为 $pi$。求：(1) $t$ 时刻 $cal(E)_i$ 与 $I_i$；(2) $t_1$ 到 $t_2$ 内通过的感应电量 $q_i$。

  #strong[解]：(1) $t$ 时刻 $bold(n)$ 与 $bold(B)$ 夹角为 $omega t + pi$，磁链
  $ Psi = N B a^2 cos(omega t + pi) = -N B a^2 cos omega t, quad cal(E)_i = -(dif Psi)/(dif t) = -N B a^2 omega sin omega t. $
  $ I_i = cal(E)_i/R = -(N B a^2 omega sin omega t)/R. $
  (2) $q_i = integral_(t_1)^(t_2) I_i dif t = -(1/R) integral_(t_1)^(t_2) dif Psi = (Psi_1 - Psi_2)/R$，
  $ q_i = (N B a^2)/(R)(cos omega t_1 - cos omega t_2). $
  #strong[讨论]：$q$ 只由始末磁链决定；$cal(E)_i$ 最大值为 $N B a^2 omega$（线圈平面平行于 $B$、磁通为零时变化率最大），磁通最大时电动势为零。
]

#example("长直导线中交变电流旁静止矩形线圈的感应电动势（课件例 13）")[
  #strong[题目]：无限长直导线中电流 $I = I_0 sin omega t$；其旁共面放一矩形线圈，长 $l_2$ 的边平行于导线，靠近导线的一边距导线 $x_0$，另一边距 $x_0 + l_1$，总匝数 $N$。求线圈中的感应电动势 $cal(E)_i(t)$（设线圈平面与长直导线共面）。

  #strong[解]：距导线 $x$ 处 $B = mu_0 I/(2 pi x)$，穿过矩形（面积元 $l_2 dif x$）的磁通
  $ Phi = integral_(x_0)^(x_0 + l_1) (mu_0 I)/(2 pi x) l_2 dif x = (mu_0 I l_2)/(2 pi) ln((x_0 + l_1)/x_0). $
  $ Psi = N Phi = (mu_0 N l_2)/(2 pi) ln((x_0 + l_1)/x_0) I_0 sin omega t. $
  $ cal(E)_i = -(dif Psi)/(dif t) = -(mu_0 N l_2 omega I_0)/(2 pi) ln((x_0 + l_1)/x_0) cos omega t. $
  负号表示 $t=0$ 时电动势与所设绕向相反；大小随 $cos omega t$ 变化，相位比电流落后 $90 degree$。
]

#example("匀速远离直导线的矩形线圈（课件例 14）")[
  #strong[题目]：无限长直导线通恒定电流 $I$；共面矩形线圈长 $l_2$ 的边与导线平行，近边距导线 $x_0$，另一边距 $x_0 + l_1$，以速度 $v$ 垂直导线方向远离（近边距离 $x(t) = x_0 + v t$）。设回路顺时针为正、法线与 $B$ 同向。求 $t$ 时刻的感应电动势。

  #strong[解]：$t$ 时刻磁通 $Phi(t) = (mu_0 I l_2)/(2 pi) ln((x + l_1)/x)$，其中 $x = x_0 + v t$。求导：
  $ (dif Phi)/(dif t) = (mu_0 I l_2)/(2 pi)((v)/(x + l_1) - (v)/(x)) = -(mu_0 I l_2 l_1 v)/(2 pi x(x + l_1)), $
  $ cal(E)_i = -(dif Phi)/(dif t) = (mu_0 I l_2 l_1 v)/(2 pi x(x + l_1)) > 0. $
  结果为正说明 $cal(E)_i$ 沿所设#hl[顺时针]方向；物理上远离时磁通减小，感应电流磁场与原磁场同向（向里），正对应顺时针。
]

== 动生电动势与感生电动势

#thm("动生电动势：洛伦兹力是非静电力")[
  磁场不随时间变化，仅由导体（回路）运动产生的感应电动势称为动生电动势。运动电荷受洛伦兹力 $bold(F) = q bold(v) times bold(B)$，等效非静电场
  $ bold(E)_k = bold(v) times bold(B), quad cal(E)_"动生" = integral_a^b (bold(v) times bold(B)) dot dif bold(l). $
  大小 $dif cal(E) = |bold(v) times bold(B)| dif l cos theta$（$theta$ 为 $bold(v) times bold(B)$ 与 $dif bold(l)$ 的夹角）；方向：运动导线中正电荷受 $bold(v) times bold(B)$ 的投影方向，即从低电位端（−）指向高电位端（+）。
  #hl[磁场对运动导线中电荷的洛伦兹力不做功]，动生电动势的能量来自维持导线运动的外力做功。
]

#fml[两类必背动生情形：
  (1) 直导线在匀强磁场中垂直切割磁感线：$cal(E) = B l v$（$l$ 为有效长度，$bold(l) perp bold(v) perp bold(B)$）；
  (2) 导体棒绕一端 $O$ 在垂直于 $bold(B)$ 的平面内以 $omega$ 转动，棒长 $l$：$cal(E) = integral_0^l B omega x dif x = 1/2 B omega l^2$，方向由 $bold(v) times bold(B)$ 定（$O$ 端或另一端电势高）。][条件：$bold(B)$ 均匀且 $perp$ 转轴；若棒绕中点转，总电动势为 0]

#example("转棒用两种方法求动生电动势（课件例 5）")[
  #strong[题目]：长 $L$ 的导体棒 $O b$ 在均匀磁场 $B$ 中绕 $O$ 点以角速度 $omega$ 在垂直于 $B$ 的平面内转动。求 $O b$ 上的动生电动势。

  #strong[解]（方法一，积分）：在距 $O$ 为 $x$ 处取棒元 $dif x$，$v = omega x$，$bold(v) perp bold(B)$ 且 $bold(v) times bold(B)$ 沿棒：
  $ cal(E) = integral_0^L B omega x dif x = 1/2 B omega L^2. $
  方向：$bold(v) times bold(B)$ 沿棒由 $O$ 指向 $b$ 时，#hl[$b$ 端电势高]（棒内从 $O$ 到 $b$ 相当于电源内部）。
  方法二（虚构回路）：连接 $O$、$b$ 成扇形回路，在 $dif t$ 内扫过面积 $dif S = 1/2 L^2 omega dif t$，$dif Phi = B dif S$，
  $ cal(E) = (dif Phi)/(dif t) = 1/2 B omega L^2. $
  #strong[注意]：两种方法结果相同，但 $O$ 点到棒的连线不切割或 $cal(E)_(O a)=0$ 才能直接代；用回路法时只有 $O b$ 段运动切割，所以总电动势全在 $O b$ 上。
]

#example("导体棒在导轨上滑动（课件例 2 的导轨模型）")[
  #strong[题目]：两平行光滑金属导轨相距 $l$，置于垂直导轨平面的均匀磁场 $B$ 中；导轨左端接电阻 $R$（导轨与金属棒电阻不计，回路总电阻为 $R$）。一根金属棒垂直导轨放置，以恒定速度 $v$ 向右滑动。求：(1) 棒中感应电动势与回路电流；(2) 棒所受安培力与维持匀速所需外力的功率；(3) 电阻消耗的电功率。

  #strong[解]：(1) $cal(E) = B l v$，$I = (B l v)/R$，方向使感应电流磁场反抗磁通增加。
  (2) 安培力 $F_A = I l B = (B^2 l^2 v)/R$，方向与 $v$ 相反。匀速需外力 $F_"外" = F_A$，功率
  $ P_"外" = F_A v = (B^2 l^2 v^2)/R. $
  (3) 回路电功率 $P_"电" = cal(E)^2/R = (B^2 l^2 v^2)/R = P_"外" $，能量守恒。
]

=== 感生电动势与感生电场

#thm("麦克斯韦感生电场假设（涡旋电场）")[
  导体回路不动、磁场随时间变化时，感生电动势来源于#hl[变化的磁场激发的电场] $bold(E)_B$（感生电场 / 涡旋电场），它施于电荷的力 $q bold(E)_B$ 是非静电力：
  $ cal(E)_i = integral.cont_L bold(E)_B dot dif bold(l) = -(dif Phi)/(dif t) = -integral.surf_S (partial bold(B))/(partial t) dot dif bold(S) quad (S "以 " L " 为边界"). $
  对一段导体 $a b$：$cal(E)_(a b) = integral_a^b bold(E)_B dot dif bold(l)$。
  #hl[$bold(E)_B$ 线是闭合曲线，$bold(E)_B$ 场无源、有旋、非保守]；与静电场相同之处是都对电荷有 $q bold(E)$ 的作用力，不同之处是产生原因与有无旋度。“变化的磁场激发涡旋电场”是麦克斯韦方程 $integral.cont bold(E) dot dif bold(l) = -integral.surf (partial bold(B))/(partial t) dot dif bold(S)$ 的雏形。
]

#fml[长圆柱空间内均匀磁场 $B(t)$（半径 $R$，$bold(B)$ 沿轴向）的感生电场（柱内、外）：

  取半径 $r$ 的同心圆，绕向与 $bold(B)$ 成右手螺旋：
  $ r < R: quad E_B dot 2 pi r = pi r^2 (dif B)/(dif t) arrow.r E_B = r/2 (dif B)/(dif t); $
  $ r > R: quad E_B dot 2 pi r = pi R^2 (dif B)/(dif t) arrow.r E_B = (R^2)/(2 r) (dif B)/(dif t). $
  方向：#hl[由楞次定律定]——$dif B/dif t > 0$ 时感生电场绕向产生的磁场反抗原磁通增加（与 $dif bold(B)/dif t$ 成左手螺旋，即与 $-dif bold(B)/dif t$ 成右手螺旋）。][$B(t)$ 在圆内均匀、轴对称；$E_B$ 线为同心圆，柱内 $E_B prop r$，柱外 $E_B prop 1/r$]

#method("圆柱匀磁场中导体棒感生电动势：识别信号 → 步骤 → 检查")[
  #strong[识别信号]：题目说“长直螺线管 / 圆柱形空间内磁场随时间均匀变化 $dif B/dif t = k$”，求某段直棒或回路的感生电动势。
  #linebreak()
  #strong[步骤]：① 先判棒上 $E_B$ 方向；② 若棒沿半径（或 $E_B$ 处处与棒垂直）→ $cal(E)=0$；③ 否则取辅助闭合回路（圆心 $O$ 与棒两端组成三角形 $O a b$）：$cal(E)_(a b) = |(dif Phi_triangle)/(dif t)| = (dif B)/(dif t) times S_"三角形"$，注意 $O a$、$O b$ 沿半径无贡献；④ 若棒在磁场区外，三角形被圆截成扇形，面积取有效部分（或用 $integral E_B cos theta dif l$）。
  #linebreak()
  #strong[检查]：棒沿半径应为 0；弦离圆心越远（在圆内）电动势是否按面积增大；方向用楞次定律（磁通增加 → 感应电流逆时针或顺时针）验证端点高低。
]

#example("圆内弦上直棒的感生电动势（课件例 8 后的应用）")[
  #strong[题目]：半径 $R$ 的长圆柱空间内有均匀磁场 $bold(B)$ 垂直纸面向里，$dif B/dif t > 0$ 且为常量。棒 $a b$ 放在磁场区内沿竖直方向（弦），弦长 $l$，到圆心 $O$ 的距离为 $h$。求棒上感生电动势的大小与方向。

  #strong[解]（辅助三角形法）：连接 $O a$、$O b$，三角形 $O a b$ 面积 $S = 1/2 l h$，磁通 $Phi = B dot 1/2 l h$。$O a$、$O b$ 沿半径方向，与 $E_B$ 处处垂直，$cal(E)_(O a) = cal(E)_(O b) = 0$，故
  $ |cal(E)_(a b)| = (dif)/(dif t)(B dot 1/2 l h) = 1/2 l h (dif B)/(dif t). $
  方向：$B$ 向里且增大 → 感应电流磁场向外 → 感应电场逆时针；在右侧竖直棒内由 $a$ 指向 $b$（向上），故 #hl[$b$ 端电势高]。
  #strong[对照]：若棒沿半径（$h=0$），电动势为 0——虽然棒上各点 $E_B != 0$，但 $E_B perp$ 棒。
]

#example("磁场区外直棒的感生电动势（课件例 9）")[
  #strong[题目]：半径 $R$ 的圆柱区域内磁场均匀且 $dif B/dif t > 0$（向里）；棒 $a b$ 长 $L$，中点距圆心 $O$ 为 $h'$（$h' > R$），棒与 $O$ 的垂线垂直。求棒上的感生电动势。

  #strong[解]：棒上 $r > R$，$E_B = R^2/(2 r) dot (dif B)/(dif t)$，切向。取棒元 $dif x$（$x$ 自中点量起），$r^2 = h'^2 + x^2$，$E_B$ 与棒夹角 $theta$ 满足 $cos theta = h'/r$：
  $ dif cal(E) = E_B cos theta dif x = (R^2)/(2) (dif B)/(dif t) dot (h')/(h'^2 + x^2) dif x, $
  $ cal(E)_(a b) = integral_(-L/2)^(L/2) (R^2 h')/(2(h'^2 + x^2)) (dif B)/(dif t) dif x = R^2 (dif B)/(dif t) arctan(L/(2 h')). $
  #strong[另法]：$cal(E) = |dif Phi/dif t|$，$Phi = B S_"扇形"$（$O a'$、$O b'$ 为棒两端到圆的切线围成的扇形减去三角形），结果同上；核心是#key[只有磁场区内有磁通]。
]

#insight("动生电动势 vs 感生电动势")[
  #table(columns: (1fr, 1.55fr, 1.55fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
    table.header([对比项], [动生电动势], [感生电动势]),
    [产生条件], [导体或回路运动，$bold(B)$ 不随时间变], [回路静止，磁场随时间变化],
    [非静电力], [洛伦兹力 $q bold(v) times bold(B)$], [感生电场力 $q bold(E)_B$],
    [非静电場], [$bold(E)_k = bold(v) times bold(B)$], [$integral.cont bold(E)_B dot dif bold(l) = -dif Phi/dif t$],
    [场的性质], [不是独立的电场，随导体运动], [涡旋电场，无源、有旋、非保守],
    [能量来源], [外力克服安培力做功], [产生变化磁场的电源（磁场能量）],
  )
  涡电流：大块导体处在变化磁场中时，内部自成闭合回路的感应电流。应用：感应加热、电磁灶、涡流制动、金属探测；危害：变压器铁芯发热损耗 → 用相互绝缘的硅钢片叠成减小涡流。
]

== 自感与互感

#thm("自感与自感电动势")[
  回路中电流 $I$ 产生的磁链 $Psi$ 与 $I$ 成正比（线性介质、无铁磁质）：$Psi = L I$，比例系数 $L$ 称#strong[自感系数]（自感），单位亨利 $1 "H" = 1 "Wb/A" = 1 "V" dot "s/A"$。$L$ 只由线圈的几何形状、匝数、尺寸及周围介质决定。
  $ cal(E)_L = -(dif Psi)/(dif t) = -L (dif I)/(dif t) quad (L "不变时"). $
  负号表示自感电动势反抗电流变化：电流增大时 $cal(E)_L$ 与 $I$ 反向，减小时同向。$L$ 也等于电流变化率为 1 A/s 时产生的自感电动势大小。
]

#fml[长直密绕螺线管（截面积 $S$，长 $l$，总匝数 $N$，媒质磁导率 $mu$）：
  $ B = mu n I, quad Phi = B S = mu (N I)/l S, quad Psi = N Phi = mu (N^2)/l S I, quad L = Psi/I = mu n^2 S l = mu n^2 V = (mu N^2 S)/l. $
  提高 $L$ 的途径：用高磁导率芯材、增大绕线密度 $n$、增大体积 $V$。有漏磁时 $L < mu n^2 V$。][$n = N/l$，$V = S l$；$mu = mu_0 mu_r$；密绕、截面均匀]

#example("螺绕环的自感（课件例 13 续）")[
  #strong[题目]：一总匝数 $N$、截面积 $S$、平均半径 $R$ 的细螺绕环（截面线度远小于 $R$）内充满磁导率为 $mu$ 的均匀介质。求其自感系数 $L$；若环中电流按 $I = I_0 sin omega t$ 变化，求自感电动势 $cal(E)_L(t)$。

  #strong[解]：环内 $B = (mu N I)/(2 pi R)$，穿过每匝 $Phi = B S$，磁链 $Psi = N Phi = (mu N^2 S)/(2 pi R) I$，
  $ L = (mu N^2 S)/(2 pi R) = (mu N^2 S)/l quad (l = 2 pi R). $
  $ cal(E)_L = -L (dif I)/(dif t) = -L I_0 omega cos omega t. $
  #strong[注意]：若题目给“总匝数 $N$”与“环内半径 $r$”，用 $2 pi r$；若给“单位长度匝数 $n$”和体积 $V$，用 $mu n^2 V$。
]

#example("双线传输线单位长度的自感（课件例 13）")[
  #strong[题目]：两根半径均为 $r_0$、轴线相距 $d$（$d >> r_0$）的无限长平行直导线通有等值反向电流 $I$。求两线之间单位长度的自感。

  #strong[解]：两线之间的磁场为两导线磁场叠加，方向相同：
  $ B(x) = (mu_0 I)/(2 pi x) + (mu_0 I)/(2 pi(d - x)). $
  取两线间长 $1$、从 $x = r_0$ 到 $d - r_0$ 的窄面，磁通（单位长度）
  $ Phi' = integral_(r_0)^(d - r_0) B(x) dif x = (mu_0 I)/(2 pi) [ln((d - r_0)/(r_0)) + ln((d - r_0)/(r_0))] = (mu_0 I)/pi ln((d - r_0)/(r_0)). $
  单位长度磁链 $Psi' = Phi'$（单匝），故
  $ L' = Psi'/I = (mu_0)/pi ln((d - r_0)/(r_0)) approx (mu_0)/pi ln(d/r_0). $
  #strong[提示]：注意两导线内部磁通（$x < r_0$）另计；题中 $r_0 ->$ 细线时取近似。
]

#thm("互感与互感电动势")[
  线圈 1 中电流 $I_1$ 在线圈 2 中产生的磁链 $Psi_(21) = M_(21) I_1$；反之 $Psi_(12) = M_(12) I_2$。理论与实验证明 $M_(12) = M_(21) = M$（#hl[互感系数互易]），单位 H，只由两线圈几何形状、相对位置及介质决定。
  $ cal(E)_(21) = -(dif Psi_(21))/(dif t) = -M (dif I_1)/(dif t), quad cal(E)_(12) = -M (dif I_2)/(dif t). $
  $M$ 在数值上等于一个线圈电流变化率为 1 A/s 时在另一线圈中产生的互感电动势大小。耦合系数 $k = M/sqrt(L_1 L_2)$，$0 <= k <= 1$；无漏磁（全耦合）时 $k = 1$，$M = sqrt(L_1 L_2)$。
]

#example("共轴双螺线管的互感与耦合系数（课件例 14）")[
  #strong[题目]：长 $l$、截面积 $S$ 的密绕螺线管（单位长度 $n_1$ 匝）外套另一密绕线圈（总匝数 $N_2$，同样面积，无漏磁），内外均充满磁导率 $mu$ 的介质。求互感 $M$ 与耦合系数 $k$。

  #strong[解]：设内管通电流 $I_1$，管内 $B_1 = mu n_1 I_1$，穿过外套每匝 $Phi_(21) = B_1 S$，磁链 $Psi_(21) = N_2 Phi_(21) = mu n_1 N_2 S I_1$，
  $ M = Psi_(21)/I_1 = mu n_1 N_2 S = (mu N_1 N_2 S)/l. $
  自感 $L_1 = mu n_1^2 S l$，$L_2 = mu n_2^2 S l$（$n_2 = N_2/l$），$sqrt(L_1 L_2) = mu n_1 n_2 S l = mu N_1 N_2 S/l = M$，故 $k = 1$。若外套未绕满或无漏磁不完全，则 $k < 1$。
]

#example("无限长直导线与共面矩形线圈的互感（课件例 15）")[
  #strong[题目]：一无限长直导线与一单匝矩形线圈共面：线圈与导线平行的边长为 $l$、另一边长为 $a$，近边到导线距离为 $d$。求二者之间的互感系数 $M$。

  #strong[解]：设直导线通电流 $I$，距导线 $x$ 处 $B = mu_0 I/(2 pi x)$，穿过矩形线圈的磁通
  $ Phi = integral_d^(d+a) (mu_0 I)/(2 pi x) l dif x = (mu_0 I l)/(2 pi) ln((d+a)/d), quad M = Phi/I = (mu_0 l)/(2 pi) ln((d+a)/d). $
  若线圈有 $N$ 匝乘 $N$；注意 $M$ 与 $I$ 无关（线性介质）。
]

== 磁场的能量

#thm("自感磁能与磁能密度")[
  回路建立电流 $I$ 的过程中，电源克服自感电动势做功转化为磁场能量：
  $ W_m = integral_0^I L i dif i = 1/2 L I^2. $
  以长直螺线管为例（$L = mu n^2 V$，$B = mu n I$，$H = n I$）：
  $ W_m = 1/2 mu n^2 V (B/(mu n))^2 = (B^2)/(2 mu) V arrow.r w_m = (W_m)/V = (B^2)/(2 mu) = 1/2 mu H^2 = 1/2 B H. $
  $w_m$ 称#strong[磁场能量密度]（单位 $"J/m"^3$）；非均匀磁场中 $dif W_m = w_m dif V$，总磁能 $W_m = integral_V w_m dif V = integral_V (B^2)/(2 mu) dif V$。
  与电场能量密度对比：$w_e = 1/2 epsilon E^2 = D^2/(2 epsilon) = 1/2 D E$。对线性各向同性介质，$w_m = 1/2 bold(B) dot bold(H)$。
]

#example("同轴电缆单位长度的磁能与自感（课件例 17）")[
  #strong[题目]：同轴电缆由半径 $R_1$ 的内薄圆筒与半径 $R_2$ 的外薄圆筒组成，通有等值反向电流 $I$，两筒间为真空。求单位长度内储存的磁能及单位长度自感。

  #strong[解]：两筒间 $R_1 < r < R_2$，由安培环路定理 $B = mu_0 I/(2 pi r)$（筒内、筒外 $B=0$）。磁能密度
  $ w_m = (B^2)/(2 mu_0) = (mu_0 I^2)/(8 pi^2 r^2). $
  取长 $1$、半径 $r$、厚 $dif r$ 的圆筒体积 $dif V = 2 pi r dif r$：
  $ W_m' = integral_(R_1)^(R_2) (mu_0 I^2)/(8 pi^2 r^2) 2 pi r dif r = (mu_0 I^2)/(4 pi) ln(R_2/R_1). $
  由 $W_m' = 1/2 L' I^2$ 得 $L' = (mu_0)/(2 pi) ln(R_2/R_1)$。若填介质 $mu$，结果乘 $mu_r$。
]

#note("自感与互感的计算套路")[
  自感：设电流 $I$ → 求 $B$（对称时用安培环路） → 求每匝磁通 $Phi = integral B dif S$ → 磁链 $Psi = N Phi$ → $L = Psi/I$。
  互感：设线圈 1 电流 $I_1$ → 求它在线圈 2 中的磁链 $Psi_(21)$ → $M = Psi_(21)/I_1$。若线圈 2 的磁场难求而线圈 1 的容易，可反过来设 $I_2$，用 $M$ 互易性。
]

#recap("3", [电磁感应], [自测 3.1–3.5；例 3.1–3.6], [先写 $Phi(t)$ 或 $Psi(t)$，再求导；动生看 $v times B$，感生先判 $E_B$ 方向],
[旋转线圈：$Psi = N B S cos(...)$，$cal(E) = -dif Psi/dif t$，$q = Delta Psi/R$；转棒 $1/2 B omega l^2$；导轨 $B l v$、$F = B^2 l^2 v/R$；感生：$E_B = r/2 thin dot(B)$（内）、$R^2/(2r) thin dot(B)$（外），弦棒 $1/2 l h thin dot(B)$；$L = mu n^2 V$，$W_m = 1/2 L I^2$，$w_m = B^2/(2 mu)$],
[磁链必须乘匝数 $N$；$q$ 不含 $dif t$；感生电场方向用楞次定律；自感电动势负号表示反抗；$L$ 与电流无关],
[$integral.cont bold(E)_B dot dif bold(l) = -dif Phi/dif t$；$cal(E)_L = -L dif I/dif t$；$W_m = 1/2 L I^2$ 及 $w_m = B^2/(2 mu)$ 的螺线管推导],
[① 求 $cal(E)$ 时 $Phi$ 是整个回路的通量，不是局部 $B$；② $q$ 与变化快慢无关；③ 转棒轴在中点总电动势为 0；④ 自感 $L$ 不是“每匝磁通”；⑤ 磁能密度中 $B$ 是总场],
([法拉第定律中负号的含义与楞次定律的关系？], [感应电量与哪些因素有关？与哪些无关？], [转棒电动势 $1/2 B omega l^2$ 如何用回路法得到？], [圆柱磁场区内沿半径的棒感生电动势为何为 0？], [长直螺线管自感与磁能密度公式各是什么？]),
[① 负号表示感应电动势反抗磁通变化，即楞次定律；其正负相对所设绕向。#linebreak()
② 只与始末磁链变化量 $Psi_1 - Psi_2$ 及电阻 $R$ 有关，与快慢无关。#linebreak()
③ 扇形面积 $dif S = 1/2 l^2 dif theta$，$dif Phi/dif t = B dot 1/2 l^2 omega$。#linebreak()
④ $E_B$ 沿切向，与半径垂直，$bold(E)_B dot dif bold(l) = 0$。#linebreak()
⑤ $L = mu n^2 V = mu N^2 S/l$；$w_m = B^2/(2 mu) = 1/2 mu H^2$。]
) <end3>
