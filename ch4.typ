#import "template.typ": *

= 第四章 电磁场与电磁波（课件第 15 章） <begin4>
#import "review.typ": start, recap
#start("4", [非稳恒电路中安培环路定理为何自相矛盾？统一的电磁场方程组是什么？电磁波有哪些基本性质？],
  [电容器充电矛盾 → 位移电流 $I_D = dif Phi_D / dif t$ → 全电流 $I_s = I_c + I_D$ → 全电流安培环路定理 $integral.cont bold(H) dot dif bold(l) = sum (I_c + I_D)$ → 麦克斯韦方程组（积分 / 微分）→ LC 振荡与振荡偶极子 → 平面波 E⊥H⊥u → 能量 $w = 1/2(epsilon E^2 + mu H^2)$、坡印廷矢量 $bold(S) = bold(E) times bold(H)$],
  [安培环路定理、感生电场、电容器电场能量、波动方程基础],
  [先判“有没有变化的电场”得位移电流，再用全电流环路定理求 $H$ 和 $B$；方程组按“两个高斯 + 两个环路”记忆],
  [位移电流 $I_D = dif Phi_D/dif t$；全电流安培环路定理；麦克斯韦方程组四种形式；$u = 1/sqrt(epsilon mu)$；$bold(S) = bold(E) times bold(H)$；$I = 1/2 E_0 H_0$],
  [圆形平行板电容器极板间 $B(r)$；由 $E(t)$ 求 $B(t)$；平面波 $E_0, H_0, I$ 计算；激光束辐射压],
  [全电流环路定理导出；无源波动方程 $nabla^2 bold(E) = epsilon mu (partial^2 bold(E))/(partial t^2)$；平面波 $E, H$ 振幅比 $E_0/H_0 = sqrt(mu/epsilon)$],
   [变化的电场（位移电流）与变化的磁场相互激发形成电磁波；电磁波是横波，$bold(E) times bold(H)$ 指传播方向；坡印廷矢量大小就是能流密度])

#exam("本章重点分级（对应第 23 章基本要求 1–5 条）")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [位移电流与全电流], [★★★], [$I_D = dif Phi_D/dif t = integral (partial bold(D))/(partial t) dot dif bold(S)$#linebreak() 位移电流与传导电流的异同#linebreak() 全电流连续性],
    [全电流安培环路定理], [★★★], [平行板电容器极板间磁场分布#linebreak() 某回路 $L_1, L_2$ 环流比较],
    [麦克斯韦方程组], [★★★], [积分式 ↔ 微分式互化（高斯公式、斯托克斯公式）#linebreak() 每个方程的物理意义#linebreak() 真空无源形式],
    [LC 振荡与电磁波产生], [★★], [$omega = 1/sqrt(L C)$、$T = 2 pi sqrt(L C)$#linebreak() 振荡偶极子：$bold(E)$ 在子午面、$bold(H)$ 平行赤道面#linebreak() $E, H$ 同相、$sin theta$ 方向性],
    [电磁波基本性质], [★★★], [横波、$bold(E) perp bold(H) perp bold(u)$、$bold(E) times bold(H)$ 为传播方向#linebreak() 真空 $c = 1/sqrt(epsilon_0 mu_0)$、介质 $u = c/n$#linebreak() $E$ 与 $H$ 同频率同相位、$E_0/H_0 = sqrt(mu/epsilon)$],
    [电磁波能量], [★★★], [$w = 1/2(epsilon E^2 + mu H^2) = sqrt(epsilon mu) E H$#linebreak() $bold(S) = bold(E) times bold(H)$，$I = 1/2 E_0 H_0 = 1/2 epsilon u E_0^2$#linebreak() 能流、动量、辐射压],
  )
]

#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　本章选择题最高频的三句话：① $bold(H)$ 的环流等于全电流；② 变化的磁场激发涡旋电场，变化的电场（位移电流）激发磁场；③ 电磁波中 $bold(E), bold(H), bold(u)$ 两两垂直且成右手螺旋。]

== 位移电流与全电流安培环路定理

#insight("问题的提出：稳恒安培环路定理在电容器充放电电路中失效")[
  导线中的传导电流 $I_c$ 在电容器两极板间中断。取同一闭合回路 $L$ 为周界：曲面 $S_1$ 穿过导线，有传导电流 $I_c$ 穿过；曲面 $S_2$ 穿过极板间，无传导电流。于是 $integral.cont_L bold(H) dot dif bold(l)$ 既等于 $I_c$ 又等于 0 —— 矛盾。原因：稳恒安培环路定理只对稳恒电流（$integral.cont bold(j)_c dot dif bold(S) = 0$）成立。
]

#defn("位移电流与位移电流密度")[
  充电时对包围正极板的闭合曲面用高斯定理：$Phi_D = ∯_S bold(D) dot dif bold(S) = q$（极板自由电荷）。对时间求导：
  $ (dif Phi_D)/(dif t) = (dif q)/(dif t) = I_c. $
  电位移通量的时间变化率与导线中传导电流等值、同量纲。麦克斯韦定义：
  $ I_D = (dif Phi_D)/(dif t) = integral.surf_S (partial bold(D))/(partial t) dot dif bold(S), quad bold(j)_D = (partial bold(D))/(partial t). $
  真空中 $bold(D) = epsilon_0 bold(E)$，故 $bold(j)_D = epsilon_0 (partial bold(E))/(partial t)$。
]

#table(columns: (1fr, 1.5fr, 1.5fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([对比项], [传导电流 $I_c$], [位移电流 $I_D$]),
  [来源], [电荷的定向移动], [电场（电位移矢量）随时间的变化],
  [存在空间], [只能在导体中], [导体、绝缘体、真空中均可（只要有变化的电场）],
  [热效应], [有焦耳热], [不产生焦耳热],
  [磁效应], [激发磁场], [以相同规律激发磁场],
  [电流方向], [正电荷流向], [充电时与 $I_c$ 同向；放电时与 $I_c$ 同向（均与 $I_c$ 一致），由 $dif bold(D)/dif t$ 定],
  [连续性], [单独不连续（电容器处中断）], [全电流 $I_s = I_c + I_D$ 处处连续],
)

#thm("全电流安培环路定理")[
  定义全电流 $I_s = I_c + I_D$，则全电流总是连续的（$∯ bold(j)_c dot dif bold(S) + ∯ (partial bold(D))/(partial t) dot dif bold(S) = 0$ 对任意闭合面成立）。麦克斯韦把安培环路定理推广为
  $ integral.cont_L bold(H) dot dif bold(l) = sum (I_c + I_D) = integral.surf_S (bold(j)_c + (partial bold(D))/(partial t)) dot dif bold(S), $
  其中 $S$ 以 $L$ 为边界，绕向与 $S$ 法向成右手螺旋。它对#hl[恒定与非恒定情况均适用]；电容器问题中对 $S_1$ 右边是 $I_c$，对 $S_2$ 右边是 $I_D = I_c$，矛盾消除。
  物理意义：#hl[变化的电场也能激发磁场]——这是位移电流假说的本质，也是麦克斯韦方程组中磁场环流方程的来源。
]

#example("圆形平行板电容器极板间的磁场（课件例）")[
  #strong[题目]：圆形平行板电容器极板半径 $R$，极板间为空气，充电时极板间电场均匀且 $dif E/dif t$ 为常量（忽略边缘效应）。求极板间 $r<R$ 与 $r>R$ 处的磁感应强度 $bold(B)(r)$ 及其方向。

  #strong[解]：极板间无传导电流，只有位移电流，$j_D = epsilon_0 (dif E)/(dif t)$（方向与 $bold(D)$ 同向，即充电时由正极板指向负极板，与传导电流方向一致）。取半径 $r$ 的同心圆为环路，绕向与 $bold(D)$ 成右手螺旋：
  $ r < R: quad H dot 2 pi r = j_D pi r^2 = epsilon_0 (dif E)/(dif t) pi r^2 arrow.r B = mu_0 H = (mu_0 epsilon_0 r)/2 (dif E)/(dif t) = (r)/(2 c^2) (dif E)/(dif t); $
  $ r > R: quad H dot 2 pi r = j_D pi R^2 arrow.r B = (mu_0 epsilon_0 R^2)/(2 r) (dif E)/(dif t) = (R^2)/(2 c^2 r) (dif E)/(dif t). $
  方向：充电时 $dif bold(E)/dif t$ 与 $bold(E)$ 同向，#hl[由全电流方向用右手螺旋判断]（与放电时反向）；$B$ 线为以极板中心轴为轴的同心圆，极板间 $B$ 与极板平行。
  #strong[检查]：$r=R$ 连续；$r>R$ 时 $B prop 1/r$；$dif E/dif t = 0$（稳恒）时 $B=0$。
]

#example("比较回路上 H 的环流（课件例 11 的类型）")[
  #strong[题目]：平行板电容器充电时极板间电场均匀、圆柱对称。取共轴圆形回路 $L_1$（半径 $r_1 < R$，位于极板间）与 $L_2$（半径 $r_2 > R$，位于极板外，与极板同轴）。判断 $integral.cont_(L_1) bold(H) dot dif bold(l)$ 与 $integral.cont_(L_2) bold(H) dot dif bold(l)$ 的大小关系与方向关系。

  #strong[解]：两环路绕向均与 $bold(D)$ 成右手螺旋时，$L_1$ 包围的位移电流 $I_(D 1) = j_D pi r_1^2$，$L_2$ 包围 $I_(D 2) = j_D pi R^2$。由于 $r_2 > R > r_1$，
  $ integral.cont_(L_1) bold(H) dot dif bold(l) = j_D pi r_1^2 < integral.cont_(L_2) bold(H) dot dif bold(l) = j_D pi R^2, $
  方向相同（均为右手螺旋绕向）。若 $L_2$ 半径在极板外但只包围部分极板间区域，则按实际被 $L_2$ 围住极板间的面积算位移电流。
]

== 麦克斯韦方程组

#insight("两个假设 → 四个方程")[
  麦克斯韦的两个重要假设：① #strong[感生电场假说]（变化的磁场激发涡旋电场）→ 电场环路定理；② #strong[位移电流假说]（变化的电场激发磁场）→ 磁场环路定理。把静电场、稳恒磁场、感生电场与位移电流产生的磁场统一起来，即得电磁场的基本方程——麦克斯韦方程组。
]

#fml[麦克斯韦方程组的积分形式（真空中 $bold(D) = epsilon_0 bold(E), bold(B) = mu_0 bold(H)$；介质中 $rho$ 为自由电荷体密度，$bold(j)_c$ 为传导电流密度）：

  #table(columns: (1fr, 2.4fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
    [电场高斯定理], [$∯_S bold(D) dot dif bold(S) = integral.vol_V rho dif V$（有源）],
    [电场环路定理], [$integral.cont_L bold(E) dot dif bold(l) = -integral.surf_S (partial bold(B))/(partial t) dot dif bold(S)$（变化的磁场激发涡旋电场）],
    [磁场高斯定理], [$∯_S bold(B) dot dif bold(S) = 0$（无源）],
    [全电流环路定理], [$integral.cont_L bold(H) dot dif bold(l) = integral.surf_S (bold(j)_c + (partial bold(D))/(partial t)) dot dif bold(S)$],
  )
  利用高斯公式 $∯ bold(A) dot dif bold(S) = integral.vol_V dv bold(A) dif V$ 与斯托克斯公式 $integral.cont_L bold(A) dot dif bold(l) = integral.surf_S rot bold(A) dot dif bold(S)$，得#strong[微分形式]：
  $ dv bold(D) = rho, quad rot bold(E) = -(partial bold(B))/(partial t), quad dv bold(B) = 0, quad rot bold(H) = bold(j)_c + (partial bold(D))/(partial t). $
  介质的电磁性质方程（各向同性线性介质）：$bold(D) = epsilon_0 epsilon_r bold(E)$，$bold(B) = mu_0 mu_r bold(H)$，$bold(j)_c = sigma bold(E)$。][积分形式中 $S$ 需闭合；环路积分中 $S$ 以 $L$ 为边界，$L$ 绕向与 $S$ 法向成右手螺旋]

#table(columns: (1.05fr, 1.55fr, 1.55fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([方程], [微分形式], [说明 / 如果某项为零]),
  [电场高斯], [$dv bold(D) = rho$], [电荷是电场的源；感生电场无源（$dv bold(E)_B=0$）],
  [电场环路], [$rot bold(E) = -(partial bold(B))/(partial t)$], [变化的磁场激发涡旋电场；静电场 $rot bold(E)_"静"=0$],
  [磁场高斯], [$dv bold(B) = 0$], [无磁单极，磁感线闭合；位移电流产生的磁场也无源],
  [磁场环路], [$rot bold(H) = bold(j)_c + (partial bold(D))/(partial t)$], [传导电流与变化的电场（位移电流）都激发磁场],
)

#note("真空、无源空间中的形式与波动方程")[
  真空无电荷无电流（$rho = 0, bold(j)_c = 0$），$bold(D) = epsilon_0 bold(E), bold(B) = mu_0 bold(H)$：
  $ dv bold(E) = 0, quad rot bold(E) = -(partial bold(B))/(partial t), quad dv bold(B) = 0, quad rot bold(B) = mu_0 epsilon_0 (partial bold(E))/(partial t). $
  两式互求旋度并利用 $rot(rot bold(A)) = grad(dv bold(A)) - nabla^2 bold(A)$，得波动方程
  $ nabla^2 bold(E) = epsilon_0 mu_0 (partial^2 bold(E))/(partial t^2), quad nabla^2 bold(B) = epsilon_0 mu_0 (partial^2 bold(B))/(partial t^2), $
  与 $nabla^2 bold(A) = (1/u^2) (partial^2 bold(A))/(partial t^2)$ 比较得 $u = 1/sqrt(epsilon_0 mu_0) = c approx 3.00 times 10^8 "m/s"$。麦克斯韦由此预言电磁波并断定光是电磁波；1887 年赫兹用振荡电火花实验证实。
]

== 电磁波的产生与传播

#thm("LC 电磁振荡与振荡偶极子")[
  理想 $L C$ 回路（无电阻、无辐射损耗）：电容电场能量与电感磁场能量相互转化，
  $ omega_0 = 1/sqrt(L C), quad T = 2 pi sqrt(L C), quad nu = 1/(2 pi sqrt(L C)); quad q = q_0 cos(omega_0 t + phi). $
  把 LC 回路逐渐打开（减小 $C$、增大 $L$ 的开放程度）→ 振荡电偶极子：一对作周期性往复运动的正负电荷，电偶极矩
  $ bold(p) = bold(p)_0 cos omega t. $
  振荡偶极子辐射的电磁波：$bold(E)$ 在包含极轴的子午面内，$bold(H)$ 平行于赤道面（垂直极轴），$bold(E) perp bold(H)$，传播方向沿 $bold(r)$ 且 $bold(E) times bold(H)$ 指向 $bold(r)$；$E, H$ 同频率、同相位；振幅含方向因子 $sin theta$（$theta$ 为极轴与 $r$ 的夹角），#hl[沿极轴方向不辐射，赤道面辐射最强]；波速 $u = 1/sqrt(epsilon mu)$，真空中 $c = 1/sqrt(epsilon_0 mu_0)$。振幅随 $r$ 按 $1/r$ 减小（球面波），$omega^2$ 越大辐射越强。
]

#thm("平面电磁波及其基本性质")[
  远离波源、局部小范围内视为平面波：
  $ bold(E) = bold(E)_0 cos omega(t - x/u), quad bold(H) = bold(H)_0 cos omega(t - x/u) quad ("沿 x 轴传播"). $
  + #strong[横波]：$bold(E) perp bold(u)$，$bold(H) perp bold(u)$，$bold(E) perp bold(H)$；
  + #strong[右手螺旋]：$bold(E) times bold(H)$ 指向传播方向，$bold(E), bold(H), bold(u)$ 构成右旋直角坐标；
  + $bold(E)$ 与 $bold(H)$ 同频率、同相位（同步变化），振幅比 $E_0/H_0 = sqrt(mu/epsilon) = mu u$（真空 $E_0 = c B_0$，$E_0/H_0 = sqrt(mu_0/epsilon_0) approx 377 Omega$）；
  + 波速 $u = 1/sqrt(epsilon mu) = c/n$，折射率 $n = sqrt(epsilon_r mu_r) approx sqrt(epsilon_r)$（非磁性介质）；真空中 $u = c$；
  + 电磁波具有能量、动量，能产生辐射压；电磁波谱：无线电波—微波—红外—可见光（400~760 nm）—紫外—X 射线—伽马射线。
]

#example("平面电磁波的场量关系与波强")[
  #strong[题目]：真空中沿 $x$ 轴正向传播的平面电磁波，电场沿 $y$ 轴，振幅 $E_0 = 100 "V/m"$（$omega = 2 pi times 10^8 "rad/s"$）。求：(1) $bold(H)$ 的方向、振幅 $H_0$ 与频率；(2) 平均能流密度 $I$ 与平均能量密度 $overline(w)$；(3) 波长。

  #strong[解]：(1) $bold(E) = E_0 cos(omega t - k x) bold(e)_y$；传播方向 $+x$，由 $bold(E) times bold(H) parallel bold(e)_x$ 得 $bold(H)$ 沿 $+z$ 轴（$bold(e)_y times bold(e)_z = bold(e)_x$）。
  $ H_0 = E_0 sqrt(epsilon_0/mu_0) = (100)/(377) approx 0.265 "A/m". $
  $ nu = omega/(2 pi) = 10^8 "Hz" = 100 "MHz" $。
  (2) $ I = 1/2 E_0 H_0 = 1/2 times 100 times 0.265 approx 13.3 "W/m"^2$；真空平面波 $w_e = w_m$，$overline(w) = I/c = (13.3)/(3.00 times 10^8) approx 4.4 times 10^(-8) "J/m"^3$。
  (3) $lambda = c T = c dot (2 pi)/omega = (3.00 times 10^8)/(10^8) = 3.0 "m"$。
]

#warn("E 与 B、H 的相位与方向")[
  平面波中 $bold(E)$ 与 $bold(H)$ #key[同相位]（不是相差 $90 degree$）；$E_0 = c B_0$ 只在真空中成立，介质中 $E_0/H_0 = sqrt(mu/epsilon)$。$bold(E) times bold(H)$ 的方向是能流方向（传播方向）；若题目给 $bold(E)$ 沿 $x$、$bold(H)$ 沿 $y$，则传播方向是 $+z$ 而不是 $-z$，按右手定则检验，不要想当然。
]

== 电磁波的能量、能流与动量

#thm("电磁波的能量密度、能流密度与坡印廷矢量")[
  电磁场中某点某时刻总能量密度（电场能量密度 + 磁场能量密度）：
  $ w = w_e + w_m = 1/2(epsilon E^2 + mu H^2). $
  对平面电磁波 $w_e = w_m$ 且 $sqrt(epsilon) E = sqrt(mu) H$，故
  $ w = sqrt(epsilon mu) E H = (E H)/u quad ("J/m"^3). $
  能流密度（单位时间垂直通过单位面积的能量）#strong[坡印廷矢量]：
  $ bold(S) = bold(E) times bold(H), quad S = E H = w u quad ("W/m"^2). $
  平均能流密度（波强）：
  $ I = overline(S) = 1/2 E_0 H_0 = 1/2 sqrt(epsilon/mu) E_0^2 = 1/2 epsilon u E_0^2 quad ("真空 " I = 1/2 epsilon_0 c E_0^2). $
  动量与辐射压：电磁波动量密度 $g = w/c$（真空中）；垂直入射到吸收表面（全吸收）的辐射压 $p = I/c = overline(w)$；全反射表面 $p = 2 I/c$（动量变化两倍）。光子动量 $p = h/lambda = E/c$ 与此一致。
]

#example("激光束的强度、场振幅与辐射压")[
  #strong[题目]：一束功率 $P = 1.0 "mW"$ 的连续激光，光束截面为半径 $r = 1.0 "mm"$ 的圆。求：(1) 平均能流密度 $I$ 与电场振幅 $E_0$；(2) 垂直照射到完全吸收屏上的辐射压。

  #strong[解]：(1) $I = P/(pi r^2) = (1.0 times 10^(-3))/(pi times 10^(-6)) approx 318 "W/m"^2$。
  由 $I = 1/2 epsilon_0 c E_0^2$：
  $ E_0 = sqrt((2 I)/(epsilon_0 c)) = sqrt((2 times 318)/(8.85 times 10^(-12) times 3.00 times 10^8)) approx 4.9 times 10^2 "V/m". $
  (2) 全吸收辐射压 $p = I/c = (318)/(3.00 times 10^8) approx 1.1 times 10^(-6) "Pa" $（全反射加倍为 $2.1 times 10^(-6)$ Pa）。
  #strong[检查]：$E_0 / c approx 1.6 times 10^(-6) "T" = 16 "G"$，远大于地磁场（$0.5 "G"$）但激光截面小、作用面积小所以功率仅 mW。
]

#example("电容器极板间电磁能量与坡印廷矢量（定性）")[
  #strong[题目]：圆形平行板电容器极板半径 $R$、板间距 $d$，板间为真空，充电时极板间电场 $E(t)$ 均匀且 $dif E/dif t > 0$（忽略边缘效应）。求极板间圆柱侧面（半径 $R$）上坡印廷矢量 $bold(S)$ 的方向与大小，计算 $bold(S)$ 通过该侧面的总功率，并与极板间电场能量的增加率 $dif W_e/dif t = dif/dif t(1/2 epsilon_0 E^2 dot pi R^2 d)$ 比较。

  #strong[解]：极板间 $bold(E)$ 沿轴向（由正极板指向负极板方向），边缘处 $bold(H)$ 沿圆周切向；在极板间圆柱侧面（半径 $R$ 附近）$bold(E) times bold(H)$ 由外侧指向内部轴向，说明能量从导线经极板边缘的电磁场流入极板间区域，储存为电场能。其大小 $S = E H = E dot epsilon_0 (R/2) thin dot(E)$（极板间），与静电能增加率 $dif W_e/dif t = dif/dif t(1/2 epsilon_0 E^2 pi R^2 d)$ 一致（$d$ 板间距）。
]

#recap("4", [电磁场与电磁波], [自测 4.1–4.5；例 4.1–4.4], [先问“有没有变化电场”→ 位移电流；电磁波题先判 $bold(E) times bold(H)$ 方向再代振幅公式],
[位移电流：$j_D = partial bold(D)/partial t$，$I_D = dif Phi_D/dif t$；电容器 $B(r)$：内 $mu_0 epsilon_0 r/2 thin dot(E)$、外 $mu_0 epsilon_0 R^2/(2r) thin dot(E)$；麦克斯韦方程组积分 / 微分式；速度 $u = 1/sqrt(epsilon mu)$；$bold(S) = bold(E) times bold(H)$；$I = 1/2 E_0 H_0 = 1/2 sqrt(epsilon/mu) E_0^2$；$E_0/H_0 = sqrt(mu/epsilon)$],
[位移电流方向由 $dif bold(D)/dif t$ 定；$B$ 的环流是 $bold(H)$ 不是 $bold(B)$；方程组中法拉第定律的负号不能丢；平面波 $E, H$ 同相；波强取时间平均要乘 $1/2$],
[全电流安培环路定理；$dv bold(D) = rho, rot bold(E) = -partial bold(B)/partial t, dv bold(B) = 0, rot bold(H) = bold(j)_c + partial bold(D)/partial t$；由无源方程导出 $nabla^2 bold(E) = epsilon mu partial^2 bold(E)/partial t^2$],
[① 位移电流不是电荷运动；② 真空中只有变化的电场时也有位移电流；③ $bold(S)$ 是瞬时值，$I$ 是平均值；④ 介质中 $E_0/H_0 = sqrt(mu/epsilon)$，不要用 $E_0 = c B_0$；⑤ 有介质时 $u = c/sqrt(epsilon_r mu_r)$],
([传导电流与位移电流的异同？], [圆形平行板电容器极板间 $r>R$ 的 $B$ 为何按 $1/r$ 衰减？], [麦克斯韦方程组中哪两个方程来自“变化的场激发场”？], [平面电磁波 $bold(E), bold(H), bold(u)$ 满足什么关系？], [激光强度 $I$ 与 $E_0, H_0$ 的关系及全吸收辐射压是多少？]),
[① 传导：电荷运动、需导体、有焦耳热；位移：$partial bold(D)/partial t$、可在真空、无焦耳热；两者都以相同规律激发磁场。#linebreak()
② 环路包围的位移电流总量固定为 $j_D pi R^2$，与 $r$ 无关，$B dot 2 pi r = mu_0 j_D pi R^2$ → $B prop 1/r$。#linebreak()
③ 电场环路（法拉第）与磁场环路（全电流）两个方程。#linebreak()
④ 两两垂直，$bold(E) times bold(H)$ 沿传播方向（右手螺旋），同频同相。#linebreak()
⑤ $I = 1/2 epsilon_0 c E_0^2 = 1/2 E_0 H_0$；$p = I/c$。]
) <end4>
