#import "template.typ": *

= 第十章 量子力学基础（课件第 22 章） <begin10>
#import "review.typ": start, recap
#start("10", [微观粒子为什么既像粒子又像波？波函数怎样描述状态、怎样求能量？],
  [德布罗意关系 $lambda = h/p$、$nu = E/h$ → 不确定关系 $Delta x Delta p_x >= planck/2$ → 波函数 $Psi(bold(r), t)$ 与 Born 统计解释 $rho = |Psi|^2$、归一化 → 薛定谔方程 $i planck (partial Psi)/(partial t) = hat(H) Psi$ → 定态薛定谔方程 → 一维无限深势阱：$E_n = n^2 h^2/(8 m a^2)$、$psi_n = sqrt(2/a) sin(n pi x/a)$ → 势垒隧道效应、谐振子 $E_n = (n+1/2)planck omega$],
  [德布罗意关系（承接上一章光子）、波的叠加与驻波、复数、微分方程（简谐振动方程）、概率归一化],
  [物质波题先算 $p$（非相对论 $p = sqrt(2 m E_k)$）再 $lambda = h/p$；不确定关系题注意 $Delta x$ 与 $Delta p_x$ 配对；势阱题背住 $E_n prop n^2/a^2$ 与 $psi_n$ 形式、先归一化再积分概率],
  [德布罗意关系 $E = h nu$、$p = h/lambda$；$lambda = h/sqrt(2 m q U)$；$Delta x Delta p_x >= planck/2$；$Delta E Delta t >= planck/2$；$|Psi|^2$ 概率密度、$integral |Psi|^2 dif V = 1$；$i planck (partial Psi)/(partial t) = hat(H) Psi$；无限深势阱 $E_n = n^2 h^2/(8 m a^2)$；谐振子 $E_n = (n + 1/2) h nu$],
  [电子加速后的德布罗意波长；不确定关系估算电子速度不确定量与能级宽度；归一化波函数与概率；无限深势阱能级、概率密度与概率；隧道效应透射系数；谐振子能级与零点能],
  [德布罗意关系与驻波导出玻尔角动量量子化；不确定关系由单缝衍射电子导出；波函数标准条件与归一化；薛定谔方程由自由粒子平面波推广；无限深势阱求解（边界条件定 $k$、归一化定 $A$）、能量量子化；隧道效应波函数三区通解与 $T$],
  [波函数统计解释（概率波不是经典波）；定态的物理含义；势阱中 $n -> oo$ 对应原理回归经典；隧道效应是波动性体现；零点能 $1/2 h nu$ 是量子力学重要结果])

#exam("本章重点分级（对应第 23 章基本要求 1–5 条；B 类只考到一维无限深势阱为止）")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [德布罗意物质波假设与德布罗意关系], [★★★], [$lambda = h/p$、$nu = E/h$#linebreak() 加速电子 $lambda = h/sqrt(2 m e U) = 1.226/sqrt(U/"V") "nm"$#linebreak() 非相对论与相对论自由粒子 $p$ 的选取#linebreak() 由驻波导出玻尔量子化条件],
    [物质波的实验验证], [★★], [戴维孙–革末电子衍射（54 V）、汤姆孙电子衍射#linebreak() 电子双缝、中子 / 原子衍射、电子显微镜],
    [不确定关系（位置–动量、能量–时间）], [★★★], [$Delta x Delta p_x >= planck/2$；单缝衍射推导 $Delta x Delta p_x ~ h$#linebreak() 原子中电子速度不确定量#linebreak() 激发态寿命与谱线宽度 $Delta E ~ planck/tau$#linebreak() 光子波列长度 $L = lambda^2/Delta lambda$],
    [波函数与统计解释、归一化、标准条件], [★★★], [Born 解释 $rho = |Psi|^2$；$integral |Psi|^2 dif V = 1$#linebreak() 求归一化常数 $A$、概率密度、最大概率位置、区间概率#linebreak() 连续、单值、有限#linebreak() 概率波与经典波区别],
    [薛定谔方程、定态薛定谔方程], [★★★], [含时方程 $i planck (partial Psi)/(partial t) = hat(H) Psi$#linebreak() 定态 $Psi = psi(bold(r)) e^(-i E t/planck)$、定态方程 $hat(H) psi = E psi$#linebreak() 定态特点：能量确定、概率密度不随时间变],
    [一维无限深势阱], [★★★], [$psi_n = sqrt(2/a) sin(n pi x/a)$#linebreak() $E_n = n^2 h^2/(8 m a^2)$、$E_1 = h^2/(8 m a^2)$#linebreak() 概率密度 $|psi_n|^2$ 分布、节点数 $n-1$#linebreak() 能级差 $Delta E = (2n+1)h^2/(8 m a^2)$、宏观极限],
    [一维势垒与隧道效应（B 不考）], [★★ #tag("B 不考")], [$T approx 16(E/U_0)(1 - E/U_0) e^(-2 kappa a)$、$kappa = sqrt(2 m(U_0 - E))/planck$#linebreak() $T$ 对 $a, m, (U_0 - E)$ 指数敏感#linebreak() 扫描隧道显微镜 STM],
    [一维线性谐振子（B 不考）], [★★ #tag("B 不考")], [$E_n = (n + 1/2) planck omega = (n + 1/2) h nu$，$n = 0,1,2,dots$#linebreak() 能级间隔 $Delta E = h nu$，零点能 $1/2 h nu$#linebreak() 厄米多项式波函数（了解）],
  )
]

#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　本章主线：德布罗意给出“波长”；不确定关系限定“能不能同时测准”；波函数回答“状态怎么描述”；薛定谔方程回答“状态怎样随时间 / 空间变化”；势阱 / 势垒 / 谐振子是最基本的三个可解模型。]

== 德布罗意物质波

#thm("德布罗意假设与德布罗意关系（1924）")[
  实物粒子（电子、质子、中子乃至宏观物体）与光子一样具有#hl[波粒二象性]：既可用粒子量 $E, p$ 描述，也可用波动量 $nu, lambda$ 描述，关系为
  $ E = h nu, quad p = h/lambda quad ("或 " nu = E/h, lambda = h/p). $
  与实物粒子相联系的波称#hl[德布罗意波（物质波）]；$p$ 的方向即波的传播方向。$E, p$ 是相对论意义下的总能量与动量。
]

#fml[自由粒子的德布罗意波长：

  + 相对论关系：$p = (m_0 v)/sqrt(1 - v^2/c^2)$，$E = sqrt(p^2 c^2 + m_0^2 c^4)$，$lambda = h/p$；
  + 低速（$v << c$，$E_k << m_0 c^2$）：$p = m_0 v = sqrt(2 m_0 E_k)$，$lambda = h/sqrt(2 m_0 E_k)$；
  + 电子经电压 $U$ 加速（非相对论）：$e U = 1/2 m_e v^2$ →
    $ lambda = (h)/sqrt(2 m_e e U) = (1.226 "nm")/sqrt(U/"V"). $][$m_0$ 静止质量；$U$ 加速电压（伏）；高速电子 $U > 10^5 "V"$ 时须用相对论动量 $p = sqrt(2 m_0 e U + (e U)^2/c^2)$]

#example("加速电子的德布罗意波长（课件例）")[
  #strong[题目]：电子经加速电压 $U = 54 "V"$ 加速后从电子枪射出（非相对论）。求该电子的德布罗意波长；并说明此波长的数量级与晶体原子间距的关系。

  #strong[解]：$E_k = e U = 54 "eV" << m_e c^2 = 5.11 times 10^5 "eV"$，非相对论：
  $ p = sqrt(2 m_e e U) = sqrt(2 times 9.11 times 10^(-31) times 1.6 times 10^(-19) times 54) = 3.97 times 10^(-24) "kg" dot "m/s"; $
  $ lambda = h/p = (6.63 times 10^(-34))/(3.97 times 10^(-24)) = 1.67 times 10^(-10) "m" = 0.167 "nm" $。
  用公式 $lambda = 1.226/sqrt(54) "nm" = 0.167 "nm"$。该波长与晶体中原子间距（约 $0.1~0.3 "nm"$）同量级，所以电子穿过镍单晶能产生明显衍射（戴维孙–革末实验）。
]

#example("宏观子弹的“物质波”（课件例）")[
  #strong[题目]：质量 $m = 10 "g"$ 的子弹以 $v = 800 "m/s"$ 飞行。求其德布罗意波长，并说明为什么宏观物体观察不到波动性。

  #strong[解]：$p = m v = 0.010 times 800 = 8.0 "kg" dot "m/s"$；
  $ lambda = h/p = (6.63 times 10^(-34))/(8.0) = 8.3 times 10^(-35) "m" $。
  该波长比原子核尺度（$10^(-15) "m"$）还小 19 个数量级，任何障碍物都无法使其发生可观测衍射；宏观物体波动性完全可忽略。（电子 $lambda ~ 10^(-10) "m"$，故微观粒子波动性显著。）
]

#thm("物质波的实验证明与玻尔量子化条件")[
  + #strong[戴维孙–革末实验（1927）]：电子束经 $54 "V"$ 加速后射向镍单晶，在衍射角 $50 degree$ 附近出现强极大，测得电子波长 $0.165 "nm"$，与德布罗意公式 $0.167 "nm"$ 一致；用布拉格公式 $2 d sin theta = k lambda$ 分析（$d$ 为晶面间距）。
  + #strong[汤姆孙电子衍射实验（1927）]：电子束穿薄铝箔得到与 X 射线相似的衍射圆环。
  + 1961 年约恩松电子双缝干涉；后来中子、原子、分子束衍射均成功；电子显微镜（1932 年鲁斯卡）利用电子波长短提高分辨本领。
  + #strong[驻波解释玻尔条件]：把电子绕核圆周运动看成驻波，轨道周长满足 $2 pi r = n lambda$；结合 $lambda = h/(m v)$ 得 $m v r = n h/(2 pi)$，正是玻尔角动量量子化条件——物质波思想为玻尔假设提供了波动解释。
]

== 不确定关系

#thm("位置与动量的不确定关系（海森堡，1927）")[
  $ Delta x Delta p_x >= planck/2, quad Delta y Delta p_y >= planck/2, quad Delta z Delta p_z >= planck/2, quad planck = h/(2 pi). $
  含义：微观粒子的位置与动量#hl[不可能同时具有确定值]；位置测得越准（$Delta x$ 越小），动量不确定量 $Delta p_x$ 越大，反之亦然。这不是测量仪器误差，而是波粒二象性的必然结果，是自然界的客观规律。
  #strong[电子单缝衍射解释（课件）]：缝宽 $Delta x = a$；第一级暗纹 $a sin theta = lambda$ → 电子在 $x$ 方向获得动量不确定量 $Delta p_x = p sin theta = (h/lambda)(lambda/a) = h/a$，于是 $Delta x Delta p_x = h$；考虑一级以上明纹则 $Delta x Delta p_x > h$（数量级估计，与 $planck/2$ 同量级）。
]

#example("原子中电子的速度不确定量（课件例）")[
  #strong[题目]：电子在原子中运动，若测量其 $x$ 坐标的不确定量 $Delta x = 1.0 times 10^(-10) "m"$（约原子大小的 $1/10$，取 $m_e = 9.11 times 10^(-31) "kg"$，$planck = 1.055 times 10^(-34) "J" dot "s"$）。求同时测速度时 $Delta v_x$ 至少多大？

  #strong[解]：由 $Delta x Delta p_x >= planck/2$，$Delta p_x = m_e Delta v_x$：
  $ Delta v_x >= (planck)/(2 m_e Delta x) = (1.055 times 10^(-34))/(2 times 9.11 times 10^(-31) times 1.0 times 10^(-10)) = 5.8 times 10^5 "m/s". $
  与原子中电子典型速率 $v approx 2.2 times 10^6 "m/s"$ 同量级——在原子内部谈“电子同时有确定位置和速度”没有意义。若按数量级 $Delta x Delta p_x ~ h$ 估计，$Delta v_x ~ 1.2 times 10^6 "m/s"$。
  #strong[对比宏观物体]：质量 $10 "g"$ 的子弹，$Delta x = 1.0 mu "m"$ 时 $Delta v >= planck/(2 m Delta x) ~ 5 times 10^(-30) "m/s"$，完全可忽略——不确定关系只对微观粒子显著。）
]

#thm("能量与时间的不确定关系")[
  $ Delta E Delta t >= planck/2. $
  物理意义：能量确定（$Delta E = 0$）的定态必须是稳定态（$Delta t -> oo$）；原子激发态平均寿命 $tau$ 有限（$Delta t ~ tau$），能级有不确定量（自然宽度）
  $ Delta E ~ planck/(2 tau) quad ("数量级 " planck/tau), quad Delta nu = (Delta E)/h. $
  $tau$ 越长，能级越稳定、$Delta E$ 越小；由 $E = h nu$ 得谱线频率 / 波长有一范围，即#hl[谱线自然宽度]。基态稳定（$tau -> oo$），能级宽度为 0（无自然宽度）。
]

#example("激发态寿命与谱线宽度（课件例）")[
  #strong[题目]：氢原子第一激发态（$n = 2$）平均寿命 $tau = 1.0 times 10^(-8) "s"$，向基态跃迁发出 $lambda = 121.5 "nm"$ 的谱线。估算该能级宽度 $Delta E$ 与谱线宽度 $Delta lambda$。

  #strong[解]：取 $Delta t ~ tau$，$Delta E ~ planck/(2 tau) = (1.055 times 10^(-34)))/(2 times 1.0 times 10^(-8))) = 5.3 times 10^(-27) "J" = 3.3 times 10^(-8) "eV"$。
  $ Delta nu = (Delta E)/h = (5.3 times 10^(-27)))/(6.63 times 10^(-34))) = 8.0 times 10^6 "Hz"; $
  $ Delta lambda = (lambda^2)/c Delta nu = ((121.5 times 10^(-9))^2 times 8.0 times 10^6)/(3.0 times 10^8) = 3.9 times 10^(-16) "m" = 3.9 times 10^(-7) "nm". $
  #strong[数量级]：相对线宽 $Delta lambda/lambda ~ 3 times 10^(-9)$，谱线极窄；实际谱线展宽常由多普勒效应、碰撞等决定，远大于自然宽度。
]

#note("光子与“单色”光的波列长度（课件例）")[
  由 $Delta x Delta p_x >= planck$ 类关系（光子 $p = h nu/c$），波长 $lambda$、谱线宽度 $Delta lambda$ 的光波列长度
  $ L = (lambda^2)/(Delta lambda) quad ("波列长度 / 相干长度"). $
  单色性越好（$Delta lambda$ 越小），波列越长、时间相干性越好。例如 $lambda = 600 "nm"$ 的 He–Ne 激光若 $Delta lambda = 10^(-6) "nm"$，则 $L approx (600 times 10^(-9))^2/(10^(-15)) approx 3.6 times 10^5 "m"$？这里 $Delta lambda = 10^(-15) "m"$ 太小；取 $Delta lambda = 10^(-4) "nm" = 10^(-13) "m"$，$L approx 3.6 times 10^3 "m"$；普通钠灯 $Delta lambda ~ 0.01 "nm"$ → $L ~ 3.6 times 10^(-2) "m"$。数量级理解即可。
]

== 波函数与统计解释

#defn("波函数与自由粒子波函数")[
  量子力学基本假设之一：微观粒子的运动状态用空间和时间的#strong[复值函数] $Psi(bold(r), t)$（#strong[波函数]）描述。自由粒子（能量 $E$、动量 $bold(p)$ 为常量）对应平面简谐波，沿 $x$ 正向：
  $ Psi(x, t) = A e^(i (p x - E t)/planck), quad Psi(bold(r), t) = A e^(-i (E t - bold(p) dot bold(r))/planck). $
  （波函数必须用复指数形式表示；$A$ 为归一化常数。）外场中非自由粒子的波函数不是平面波，由薛定谔方程确定。
]

#thm("Born 波函数的统计解释（1926）")[
  波函数本身不代表任何可观测物理量的大小，而是#hl[概率幅]。$t$ 时刻在 $bold(r)$ 处单位体积内发现粒子的概率（#strong[概率密度]）为
  $ rho(bold(r), t) = |Psi(bold(r), t)|^2 = Psi Psi^* quad (Psi^* "为复共轭"). $
  在体积元 $dif V = dif x dif y dif z$ 中发现粒子的概率 $dif P = |Psi|^2 dif V$。$|Psi|^2$ 是波的#hl[强度]；在明纹（波强大）处光子 / 粒子出现的概率大，暗纹处概率小。
]

#thm("归一化条件与标准条件")[
  粒子必在空间某处出现，全空间找到粒子的概率为 1：
  $ integral.vol_V |Psi(bold(r), t)|^2 dif V = 1 quad ("归一化条件"); $
  若 $integral |Psi|^2 dif V = N$，则乘常数 $1/sqrt(N)$ 归一化。波函数还必须满足#strong[标准条件]：
  + #strong[连续]：概率不会突变，$Psi$ 处处连续（有界势场中其一阶导数也连续）；
  + #strong[单值]：同一点同一时刻概率确定；
  + #strong[有限]：概率不能无限大（平方可积）。
  不满足标准条件的波函数在量子力学中没有物理意义。
]

#table(columns: (1fr, 1.55fr, 1.55fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([对比项], [物质波（概率波）], [经典波]),
  [物理意义], [波函数表示粒子运动状态，$|Psi|^2$ 为概率密度；不表示任何具体物理量的传播], [机械波表示质点位移、电磁波表示 $E, H$ 强弱；有振动状态和能量传播],
  [波的强度], [$|Psi|^2$ 是相对概率密度，关心相对分布], [波强（能流密度）有绝对大小，关心能量],
  [归一化], [$integral |Psi|^2 dif V = 1$，需要归一化], [无归一化问题],
  [振幅倍乘], [$C Psi$ 与 $Psi$ 描述同一状态（概率分布相同）], [$C times$ 改变波强 $C^2$ 倍，是不同波],
)

#example("无限深势阱波函数的归一化与概率（课件例）")[
  #strong[题目]：已知粒子波函数
  $ Psi(x, t) = A e^(-i E t/planck) sin((pi x)/a) quad (0 < x < a), quad Psi = 0 quad ("其他"), $（$a > 0$）
  求：(1) 归一化常数 $A$；(2) 概率密度；(3) 粒子出现概率最大的位置；(4) 粒子在 $0 < x < a/4$ 内出现的概率。

  #strong[解]：(1) 在 $[0, a]$ 上归一化：
  $ integral_0^a |A|^2 sin^2((pi x)/a) dif x = |A|^2 dot a/2 = 1 arrow.r A = sqrt(2/a) quad ("取正实数"). $
  (2) $|Psi|^2 = (2/a) sin^2((pi x)/a)$（$0 < x < a$），与时间无关（定态）。
  (3) $|Psi|^2$ 最大要求 $sin^2((pi x)/a) = 1$ → $x = a/2$（唯一最大点，位于势阱中央）。
  (4) $P = integral_0^(a/4) (2/a) sin^2((pi x)/a) dif x = (2/a)[x/2 - (a)/(4 pi) sin((2 pi x)/a)]_0^(a/4) = 1/4 - 1/(2 pi) approx 0.091$（$9.1%$）。
  #strong[注意]：$|A|^2$ 积分为 1 而非 $A^2$ 单独为 1；时间因子 $e^(-i E t/planck)$ 模为 1，不影响概率密度。
]

== 薛定谔方程

#thm("薛定谔方程（含时）")[
  奥地利物理学家薛定谔（1925–1926）基于波粒二象性，通过与经典波动方程类比，提出波函数满足的动力学方程：
  $ i planck (partial Psi(bold(r), t))/(partial t) = hat(H) Psi(bold(r), t), quad hat(H) = -(planck^2)/(2 m) nabla^2 + U(bold(r), t), $
  其中 $hat(H)$ 称#strong[哈密顿算符]（动能算符 + 势能算符）。一维形式：
  $ i planck (partial Psi(x, t))/(partial t) = [-(planck^2)/(2 m) (partial^2)/(partial x^2) + U(x, t)] Psi(x, t). $
  薛定谔方程是#hl[非相对论量子力学的基本假设]，不能由更基本理论证明；地位相当于经典力学中的牛顿第二定律；在微观领域与实验高度吻合。
]

#thm("定态薛定谔方程与定态特点")[
  当势能函数 $U(bold(r))$ 与时间无关时，令 $Psi(bold(r), t) = psi(bold(r)) f(t)$，分离变量得
  $ f(t) = e^(-i E t/planck), quad [-(planck^2)/(2 m) nabla^2 + U(bold(r))] psi(bold(r)) = E psi(bold(r)) quad ("定态薛定谔方程"). $
  一维：$-(planck^2)/(2 m) (dif^2 psi)/(dif x^2) + U(x) psi = E psi$。$E$ 为微观粒子的总能量，$psi(bold(r))$ 称定态空间波函数。定态特点：
  + 能量 $E$ 有确定值；
  + 概率密度 $|Psi|^2 = |psi|^2$ 不随时间变化；
  + 波函数具有 $psi(bold(r)) e^(-i E t/planck)$ 的形式。原子中电子不受激发时处于定态。
]

== 一维无限深势阱

#thm("一维无限深势阱的解")[
  势能 $U(x) = 0$（$0 <= x <= a$）；$U = oo$（$x < 0$ 或 $x > a$）。阱外 $psi = 0$（能量不能无穷大，粒子不能在阱外出现）。阱内定态方程
  $ -(planck^2)/(2 m) (dif^2 psi)/(dif x^2) = E psi arrow.r (dif^2 psi)/(dif x^2) + k^2 psi = 0, quad k^2 = (2 m E)/planck^2. $
  通解 $psi(x) = A sin(k x + phi)$；边界条件 $psi(0) = psi(a) = 0$（波函数连续）→ $phi = 0$，$k a = n pi$，$n = 1,2,3,dots$（$n=0$ 给出零解无物理意义）：
  $ psi_n(x) = sqrt(2/a) sin((n pi x)/a), quad E_n = (n^2 pi^2 planck^2)/(2 m a^2) = (n^2 h^2)/(8 m a^2), quad n = 1,2,3,dots. $
  #hl[能量量子化]：$n$ 为量子数；$E_1 = h^2/(8 m a^2)$ 称#strong[基态能量]（零点能，$> 0$，由不确定关系也可看出）；相邻能级差
  $ Delta E = E_(n+1) - E_n = (2n+1) h^2/(8 m a^2). $
  概率密度 $|psi_n(x)|^2 = (2/a) sin^2(n pi x/a)$：$n=1$ 中央概率最大；第 $n$ 个定态有 $n-1$ 个节点（概率为零的点）；$n$ 增大时概率分布趋于均匀。
]

#example("势阱中电子的基态能量（课件例 / 标准型）")[
  #strong[题目]：把电子看作在一维无限深势阱中运动，阱宽 $a = 0.10 "nm"$（原子线度量级）。求：(1) 基态能量 $E_1$（用 eV 表示）；(2) 第 2 能级与基态的能量差；(3) 若阱宽为 $1.0 "cm"$（宏观），基态能量是多少？

  #strong[解]：(1) $E_1 = (h^2)/(8 m_e a^2) = ((6.63 times 10^(-34)))^2)/(8 times 9.11 times 10^(-31) times (1.0 times 10^(-10))^2) = (4.40 times 10^(-67))/(7.29 times 10^(-50)) = 6.03 times 10^(-18) "J" = 37.7 "eV"$。
  (2) $E_2 = 4 E_1 = 150.7 "eV"$，$Delta E = 3 E_1 = 113 "eV"$。
  (3) $a' = 10^(-2) "m"$，$E_1' = E_1 (a/a')^2 = 37.7 "eV" times (10^(-10)/10^(-2))^2 = 3.77 times 10^(-15) "eV"$，完全观察不到分立能级，回归经典连续。
  #strong[检查]：$E_n prop 1/a^2$，$a$ 放大 $10^8$ 倍能量缩小 $10^16$ 倍。同理判别“量子”与“经典”的尺度：只有 $a$ 与德布罗意波长可比时量子效应显著。
]

#example("势阱中粒子的概率分布与概率（课件例类型）")[
  #strong[题目]：粒子处于一维无限深势阱（宽 $a$）的基态 $n = 1$。求粒子在 $a/4 < x < 3a/4$ 内出现的概率；并说明 $n = 2$ 时概率密度有何特点。

  #strong[解]：基态概率密度 $|psi_1|^2 = (2/a) sin^2((pi x)/a)$。所求概率
  $ P = integral_(a/4)^(3a/4) (2/a) sin^2((pi x)/a) dif x = 1/2 + 1/pi approx 0.818 quad (81.8%). $
  $n = 2$：$|psi_2|^2 = (2/a) sin^2((2 pi x)/a)$，在 $x = a/2$ 处为零（一个节点），概率集中在 $0~a/2$ 与 $a/2~a$ 两半区各一个峰，两峰对称。$n=1$ 概率峰在中央，$n=2$ 中央概率为零——与经典粒子“均匀分布”不同，但 $n$ 很大时多个峰平均趋于均匀（对应原理）。
]

== 一维势垒与隧道效应（B 不考）

#thm("一维矩形势垒与隧道效应")[
  势垒：$U(x) = U_0$（$0 < x < a$），其余区域 $U = 0$。粒子能量 $E < U_0$ 从左侧入射：经典力学中粒子必被反射；量子力学中势垒区波函数为 $psi_2 = A_2 e^(kappa x) + B_2 e^(-kappa x)$（$kappa = sqrt(2 m(U_0 - E))/planck$），透射区 $x > a$ 存在 $psi_3 = A_3 e^(i k x) != 0$，故粒子有一定概率穿透势垒到达右侧，称#hl[隧道效应]。
  透射系数（透射波强度与入射波强度之比）对 $E$ 不大、$kappa a >> 1$ 的低速粒子：
  $ T = (|A_3|^2)/(|A_1|^2) approx 16 (E)/(U_0)(1 - E/U_0) e^(-2 kappa a), quad kappa = (sqrt(2 m(U_0 - E)))/planck. $
  $T$ 随 $a$、$m$、$(U_0 - E)$ 增大按指数迅速减小：电子 $1 "eV"$、势垒 $2 "eV"$：$a = 2 times 10^(-10) "m"$ 时 $T approx 0.51$；$a = 5 times 10^(-10) "m"$ 时 $T approx 0.024$；质子同能量同宽度 $T ~ 3 times 10^(-38)$。
  应用：扫描隧道显微镜（STM，1981 年宾尼希与罗雷尔，1986 年诺贝尔奖）：隧道电流对针尖–样品距离极敏感，横向分辨 $0.1 "nm"$、纵向 $0.01 "nm"$，可观察并操纵单个原子；隧道二极管、α 衰变。
]

== 一维线性谐振子（B 不考）

#thm("一维谐振子的能级与零点能")[
  势能 $U(x) = 1/2 m omega^2 x^2 = 1/2 k x^2$（$omega = sqrt(k/m)$）。定态薛定谔方程解得
  $ E_n = (n + 1/2) planck omega = (n + 1/2) h nu, quad n = 0,1,2,dots $；
  能级#hl[等间距]，$Delta E = planck omega = h nu$，与普朗克能量子假设一致；基态 $n=0$ 仍有#hl[零点能] $E_0 = 1/2 planck omega = 1/2 h nu$（经典弹簧振子最低能量为 0）。波函数
  $ psi_n(x) = N_n H_n(alpha x) e^(-alpha^2 x^2/2), quad alpha = sqrt((m omega)/planck), $
  $H_n$ 为厄米多项式；基态 $psi_0 prop e^(-alpha^2 x^2/2)$ 为高斯型，概率密度呈高斯分布；$n$ 大时概率分布趋于经典谐振子分布。零点能是波动性的表现，被光的散射等实验证实。
]

#recap("10", [量子力学基础], [自测 10.1–10.5；例 10.1–10.6], [物质波先求 $p$ 再 $lambda = h/p$；不确定关系看配对量（$x$–$p_x$、$E$–$t$）；波函数先归一化再求概率；势阱背 $E_n prop n^2/a^2$],
[德布罗意 $lambda = h/p$、$nu = E/h$；$lambda = 1.226/sqrt(U/"V") "nm"$（电子）；$Delta x Delta p_x >= planck/2$、$Delta E Delta t >= planck/2$；$rho = |Psi|^2$、$integral |Psi|^2 dif V = 1$；$i planck (partial Psi)/(partial t) = hat(H) Psi$；定态 $Psi = psi e^(-i E t/planck)$；$psi_n = sqrt(2/a) sin(n pi x/a)$，$E_n = n^2 h^2/(8 m a^2)$；$E_n = (n + 1/2)h nu$；$T approx 16(E/U_0)(1 - E/U_0) e^(-2 kappa a)$],
[电子加速用非相对论 $p = sqrt(2 m e U)$；$Delta E$ 是能级宽度不是能量本征值；$A^2 = 2/a$（概率）不是 $1/a$；势阱 $n$ 从 1 开始；$E_n$ 与 $a^2$ 成反比；$E_n$ 谐振子从 0 开始；$T$ 中 $kappa$ 要乘 $a$ 再乘 2],
[德布罗意关系与驻波导出玻尔条件；单缝衍射导出不确定关系；Born 统计解释与归一化；薛定谔方程的建立（自由粒子平面波 → 势场）；无限深势阱的求解与能量量子化；隧道效应透射系数],
[① 德布罗意波长 $lambda = h/p$，$p$ 是相对论动量；② 不确定关系不是“测不准”，是本质限制；③ 波函数是概率幅，不是概率，$|Psi|^2$ 才是概率密度；④ 定态波函数含时因子模为 1，概率密度不随时间变；⑤ 势阱 $n=0$ 无解，$E_1 > 0$；⑥ 宏观极限 $n -> oo$ 或 $a$ 大时量子化消失；⑦ 隧道效应是 $E < U_0$ 仍能穿透],
([德布罗意关系是什么？电子经 100 V 加速后的波长约为多少？], [不确定关系 $Delta x Delta p_x >= planck/2$ 的物理意义？为什么原子中电子不能用轨道描述？], [波函数标准条件与归一化条件各是什么？], [一维无限深势阱 $E_n$ 与 $a$ 的关系？$n=1$ 与 $n=2$ 概率密度最大位置？], [谐振子的能级与零点能是多少？]),
[① $E = h nu$、$p = h/lambda$；$lambda = 1.226/sqrt(100) "nm" = 0.123 "nm"$。#linebreak()
② 位置与动量不能同时确定，是波粒二象性必然；原子尺度 $Delta x ~ 10^(-10) "m"$ 时 $Delta v ~ 10^6 "m/s"$，与电子速度同量级，轨道概念失效。#linebreak()
③ 连续、单值、有限；$integral |Psi|^2 dif V = 1$。#linebreak()
④ $E_n prop n^2/a^2$；$n=1$ 最大在 $a/2$；$n=2$ 在 $a/4$ 与 $3a/4$ 各有峰、$a/2$ 为零。#linebreak()
⑤ $E_n = (n + 1/2)h nu$，$n = 0,1,2,dots$；零点能 $E_0 = h nu/2$。]
) <end10>
