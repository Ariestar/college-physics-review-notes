#import "review.typ": jump, sheet
#import "template.typ": *

= 附录

== 附录 A　考前总复习与重点映射（第 23 章总结） <summary>

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.9em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.5pt)[本附录逐条对应课件第 23 章《大物 B 总结》：考纲范围、各章「基本要求」、常用公式表（表 12.2）、考试题型与易错点。第 23 章原话结尾是「多看书！多做题！！」——本附录把「看什么、做什么」映射成页码与题号。
]
]

#text(size: 12pt, fill: navy, weight: "bold")[A.1 考纲范围（课件第 12 章首页 + 第 23 章）]
#table(columns: (1.15fr, 2.5fr, 1.35fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 5pt,
  table.header([课件章], [B（下）考试范围], [本笔记]),
  [第 12 章 真空中的磁场], [全部（基本要求 1–6 条）], [#jump("begin1")],
  [第 13 章 磁介质], [全部（基本要求 1–4 条）], [#jump("begin2")],
  [第 14 章 电磁感应], [全部（基本要求 1–4 条）], [#jump("begin3")],
  [第 15 章 电磁场与电磁波], [全部（基本要求 1–5 条）], [#jump("begin4")],
  [第 17 章 光的干涉], [A 全部；*B：光的时、空相干性不考*], [#jump("begin5")],
  [第 18 章 光的衍射], [A 全部；*B：X 射线的衍射不考*], [#jump("begin6")],
  [第 19 章 光的偏振], [A 全部；*B：波片、偏振光干涉不考*], [#jump("begin7")],
  [第 20 章 狭义相对论], [全部（基本要求 1–6 条）], [#jump("begin8")],
  [第 21 章 早期量子论], [全部（基本要求 1–4 条）], [#jump("begin9")],
  [第 22 章 量子力学基础], [A 全部；*B 只考到一维无限深势阱为止*（势垒 / 隧道效应、谐振子不考）], [#jump("begin10")],
  [第 23 章 原子和固体], [A 全部；*B 不考*], [未展开],
)

#text(size: 12pt, fill: navy, weight: "bold")[A.2 课件所附考试形式与成绩构成（2025 年通知原文要点，供题型参考）]
#table(columns: (1fr, 1fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 5pt,
  table.header([题型], [分值]),
  [一、选择题 15 道], [每题 3 分，共 45 分],
  [二、计算题 4 道], [共 55 分（一般 2–3 小问，覆盖电磁感应、光学、相对论、量子）],
  [闭卷、笔试], [120 分钟；不得携带资料；计算器按任课老师要求],
  [成绩构成（通知原文）], [期末 60%（含期中 15%）+ 考勤 10% + 作业 15% + 期中 15%；以本学期通知为准],
)
#note("题型规律（由 4 道计算题反推复习优先级）")[电磁学（第 12–15 章）通常出 1 题（电磁感应 / 磁场二选一）；光学（第 17–19 章）出 1–2 题（干涉、衍射、偏振轮换）；近代物理（第 20–22 章）出 1–2 题（相对论、光电 / 康普顿 / 氢原子、势阱）。选择题覆盖全部 10 章，以概念辨析、方向判断、小计算为主。]

#text(size: 12pt, fill: navy, weight: "bold")[A.3 各章基本要求逐条 → 必背 / 必算 / 题型映射（第 23 章原表）]
#table(columns: (0.55fr, 2.2fr, 1.55fr, 0.8fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 4.5pt,
  table.header([章], [老师所列基本要求（浓缩）], [必背 / 必算 / 常见题型], [习题精讲]),
  [12], [1 电流密度、欧姆定律微分式、电动势；2 B 的定义；3 毕奥–萨伐尔定律与叠加；4 磁感线、磁通量、高斯定理（非均匀磁通量计算）；5 安培环路定理（特殊对称性）；6 安培力、洛伦兹力、磁矩与磁力矩、霍尔效应], [必背：毕氏定律、安培环路、安培力、洛伦兹力#linebreak() 必算：组合导线 B、圆柱 / 螺线管 B、磁通、磁力矩、粒子圆运动 / 螺旋线、霍尔#linebreak() 题型：选择（方向）+ 计算（磁场 / 受力）], [例 1.1–1.6#linebreak() 自测 1.1–1.5],
  [13], [1 磁介质分类与微观机制；2 磁化电流与磁化强度；3 H 的概念、各向同性介质 B–H 关系、介质安培环路定理及应用；4 铁磁质磁化特性、分类与应用], [必背：μr 分类、M 与 Is、H 定义、介质环路#linebreak() 必算：同轴双层介质、螺绕环#linebreak() 题型：选择为主 + 小计算], [例 2.1–2.4#linebreak() 自测 2.1–2.5],
  [14], [1 法拉第电磁感应定律与楞次定律；2 洛伦兹力 / 感生电场力分别对应动生 / 感生电动势，动生、感生电动势计算；3 自感、互感系数估算与自感 / 互感电动势；4 磁场能量与自感磁能、空间磁能计算], [必背：法拉第定律、动生 / 感生公式、自感互感、Wm#linebreak() 必算：旋转线圈、转棒、导轨、圆柱感生电场、自感、磁能#linebreak() 题型：计算必考], [例 3.1–3.6#linebreak() 自测 3.1–3.5],
  [15], [1 位移电流概念（实质是变化电场）、位移电流与位移电流密度计算；2 全电流安培环路定理及意义；3 麦克斯韦方程组及意义；4 LC 振荡能量转换；5 电磁波基本性质、能量与能流计算、动量], [必背：ID、全电流环路、麦氏方程组、u、S、I#linebreak() 必算：电容器极板间 B、平面波 E0/H0/I#linebreak() 题型：选择 + 小计算], [例 4.1–4.4#linebreak() 自测 4.1–4.5],
  [17], [1 相干性、相干条件、获得相干光的两种方法、光强公式、加强 / 减弱条件；2 光程、光程差、相位差；3 杨氏双缝条纹分布、间距、光程差、明暗纹位置；4 薄膜光程差与半波损失判断、等倾条纹、增反膜 / 增透膜；5 等厚干涉（劈尖、牛顿环）原理、特点、测长应用；6 迈克耳孙干涉仪；7（了解）空间 / 时间相干性（B 不考）], [必背：δ、双缝、薄膜 + 半波损失、劈尖 l、牛顿环 r、迈克耳孙#linebreak() 必算：双缝、油膜 / 增透、劈尖测 θ / n、牛顿环测 R、迈克耳孙数条纹#linebreak() 题型：计算必考], [例 5.1–5.6#linebreak() 自测 5.1–5.5],
  [18], [1 惠更斯–菲涅耳原理；2 菲涅耳 / 夫琅禾费衍射区别；3 单缝半波带法、图样与规律；4 圆孔衍射规律、瑞利判据、分辨本领；5 光栅衍射成因与特点、光栅方程及应用、缺级、光栅光谱；6（了解）X 射线衍射、布拉格公式（B 不考）], [必背：半波带暗纹、中央宽、爱里斑 / 瑞利、光栅方程、缺级#linebreak() 必算：单缝宽、缺级与谱线数、分辨角#linebreak() 题型：计算必考], [例 6.1–6.6#linebreak() 自测 6.1–6.5],
  [19], [1 自然光与偏振光；2 偏振片 / 反射折射起偏检偏、马吕斯定律、布儒斯特定律；3 双折射、o 光 e 光、光轴、主截面 / 主平面、传播规律；4 波片、椭圆 / 圆偏振光获得与检验（B 不考）；5 偏振光干涉、人为双折射（B 不考）], [必背：自然光减半、马吕斯、布儒斯特、o/e 振动方向#linebreak() 必算：混合光偏振度、三偏振片、布儒斯特角#linebreak() 题型：选择 + 计算], [例 7.1–7.5#linebreak() 自测 7.1–7.5],
  [20], [1 狭义相对论两条假设；2 洛伦兹变换及计算；3 洛伦兹速度变换；4 长度收缩、时间膨胀、同时相对性、经典与相对论时空观区别；5 质速关系、质能关系、相对论动能；6 相对论动力学基本方程、能量–动量三角关系], [必背：两条假设、洛伦兹变换、γ、L / τ、m / p / E / E²–p²#linebreak() 必算：速度变换、同时性、尺缩钟慢、动能 / 加速功、质量亏损#linebreak() 题型：计算必考], [例 8.1–8.6#linebreak() 自测 8.1–8.5],
  [21], [1 黑体辐射实验规律、普朗克能量子假设、斯特藩–玻尔兹曼与维恩位移定律计算；2 光电效应、康普顿效应实验规律、光子假设、光电方程与康普顿偏移公式；3 氢原子光谱规律、玻尔理论、里德伯公式与频率条件；4（了解）弗兰克–赫兹实验], [必背：两条黑体定律、h、hc=1240、光电方程、Δλ 公式、RH、En#linebreak() 必算：太阳温度、光电 E_k/U_a/λ0、康普顿偏移与电子动能、氢原子谱线#linebreak() 题型：计算 + 选择], [例 9.1–9.6#linebreak() 自测 9.1–9.5],
  [22], [1 物质波假设与实验验证、德布罗意波长计算；2 不确定关系（位置–动量、能量–时间）及计算；3 波函数及统计解释、归一化条件与标准条件；4 薛定谔方程（基本假设）；5 一维无限深势阱、一维势垒与隧道效应、一维谐振子（B 只考到势阱为止）], [必背：λ=h/p、ΔxΔp≥ħ/2、|Ψ|²、归一化、薛定谔方程、势阱 En/ψn#linebreak() 必算：电子波长、不确定量、归一化与概率、势阱能级#linebreak() 题型：计算 + 选择], [例 10.1–10.6#linebreak() 自测 10.1–10.5],
)

#text(size: 12pt, fill: navy, weight: "bold")[A.4 第 23 章课件常用公式表（表 12.2 型：「需要记忆的几个常用结果」）]
#table(columns: (1.35fr, 2.3fr, 1.35fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 4.5pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([物理情形], [公式（真空 / 条件）], [记忆钩子]),
  [无限长直导线磁场], [$B = mu_0 I/(2 pi r)$], [安培环路一算即得；$1/r$],
  [有限长直导线], [$B = mu_0 I/(4 pi a)(cos theta_1 - cos theta_2)$], [两端角；延长线为 0],
  [圆弧圆心磁场], [$B = mu_0 I phi/(4 pi R)$], [$phi = 2 pi$ → 圆 $mu_0 I/2R$],
  [圆电流轴线], [$B = mu_0 I R^2/[2(R^2+x^2)^(3/2)]$], [$x=0$ 圆心；远场 $1/x^3$],
  [无限长螺线管], [$B = mu_0 n I$；端口 $mu_0 n I/2$], [$n = N/l$],
  [螺绕环], [$B = mu_0 N I/(2 pi r)$], [环内；环外 0],
  [安培环路定理], [$integral.cont bold(B) dot dif bold(l) = mu_0 sum I$], [右手螺旋定正负],
  [磁通量 / 高斯定理], [$Phi = integral bold(B) dot dif bold(S)$；$∯ bold(B) dot dif bold(S) = 0$], [磁感线闭合 / 无源],
  [安培力], [$dif bold(F) = I dif bold(l) times bold(B)$；匀强 $bold(F) = I bold(L)_("起→终") times bold(B)$], [等效直导线],
  [磁力矩], [$bold(M) = bold(m) times bold(B)$，$m = N I S$], [法线与 B 夹角],
  [洛伦兹力], [$bold(F) = q bold(v) times bold(B)$], [不做功；右手定则],
  [带电粒子圆周 / 螺旋], [$R = m v/(q B)$，$T = 2 pi m/(q B)$，$h = v cos theta T$], [$T$ 与速率无关],
  [介质安培环路], [$integral.cont bold(H) dot dif bold(l) = sum I_c$，$B = mu_0 mu_r H$], [只数传导电流],
  [法拉第定律], [$cal(E)_i = -dif Psi/dif t$，$Psi = N Phi$], [负号 = 楞次],
  [动生电动势], [$cal(E) = integral (bold(v) times bold(B)) dot dif bold(l)$；转棒 $1/2 B omega l^2$], [洛伦兹力],
  [感生电场（圆柱）], [$E_B = r/2 thin dot(B)$（内）、$R^2/(2r) thin dot(B)$（外）], [同心圆；楞次定方向],
  [自感 / 互感], [$cal(E)_L = -L dif I/dif t$，$L = mu n^2 V$，$cal(E)_(21) = -M dif I_1/dif t$], [$Psi = L I$],
  [磁场能量], [$W_m = 1/2 L I^2$，$w_m = B^2/(2 mu) = 1/2 mu H^2$], [与电场 $1/2 epsilon E^2$ 对照],
  [位移电流], [$I_D = dif Phi_D/dif t$，$bold(j)_D = partial bold(D)/partial t$], [变化的电场],
  [全电流安培环路], [$integral.cont bold(H) dot dif bold(l) = sum (I_c + I_D)$], [麦氏第四方程],
  [电磁波], [$u = 1/sqrt(epsilon mu)$，$E_0/H_0 = sqrt(mu/epsilon)$，$bold(S) = bold(E) times bold(H)$，$I = 1/2 E_0 H_0$], [E⊥H⊥u 右旋],
  [干涉 / 光程], [$delta = sum n_i l_i - sum n_j l_j$，$Delta phi = 2 pi delta/lambda$], [统一用真空波长],
  [杨氏双缝], [$delta = d x/D$，$Delta x = D lambda/d$], [$x_k = k D lambda/d$],
  [薄膜], [$delta = 2 n_2 e cos r + delta'$（反射）；正入射 $2 n_2 e + delta'$], [半波损失判断],
  [劈尖 / 牛顿环], [$l = lambda/(2 n_2 theta)$；$r_"暗"^2 = k R lambda$，$r_"明"^2 = (2k-1)R lambda/2$], [空气膜 + 下界面损失],
  [迈克耳孙], [$2 Delta d = N lambda$], [往返乘 2],
  [单缝 / 圆孔 / 光栅], [$a sin theta = +-k lambda$；$theta_1 = 1.22 lambda/D$；$d sin theta = +-k lambda$], [中央明纹宽 $2f lambda/a$；缺级 $d/a$],
  [马吕斯 / 布儒斯特], [$I = I_0 cos^2 alpha$；$tan i_b = n_2/n_1$], [自然光先减半；$i_b + r = 90 degree$],
  [双折射 / 波片], [$delta_0 = (n_o - n_e)d$，$lambda/4$ 片 $Delta phi = pi/2$], [o⊥主平面、e∥主平面],
  [相对论运动学], [$gamma = 1/sqrt(1-v^2/c^2)$，$x' = gamma(x-v t)$，$t' = gamma(t-v x/c^2)$；$L = L_0/gamma$，$tau = gamma tau_0$], [固有最长 / 最短],
  [相对论动力学], [$m = gamma m_0$，$p = gamma m_0 v$，$E = gamma m_0 c^2$，$E_k = (gamma-1)m_0 c^2$，$E^2 = p^2 c^2 + m_0^2 c^4$], [$E_0 = m_0 c^2$],
  [黑体], [$E_B = sigma T^4$，$lambda_m T = b$，$epsilon = h nu$], [$sigma, b$ 两常数],
  [光电 / 康普顿], [$h nu = A + 1/2 m v_max^2 = A + e U_a$；$Delta lambda = lambda_c(1 - cos phi)$], [$lambda_c = 0.00243 "nm"$],
  [氢原子 / 玻尔], [$1/lambda = R_H(1/m^2 - 1/n^2)$；$E_n = -13.6/n^2 "eV"$，$r_n = n^2 a_0$，$L = n planck$], [$a_0 = 0.0529 "nm"$],
  [德布罗意 / 不确定], [$lambda = h/p$，$nu = E/h$；$Delta x Delta p_x >= planck/2$，$Delta E Delta t >= planck/2$], [$planck = h/(2 pi)$],
  [波函数 / 势阱], [$rho = |Psi|^2$，$integral |Psi|^2 dif V = 1$；$i planck partial Psi/partial t = hat(H) Psi$；$E_n = n^2 h^2/(8 m a^2)$], [$psi_n = sqrt(2/a) sin(n pi x/a)$],
)

#text(size: 12pt, fill: navy, weight: "bold")[A.5 老师强调的易错点（第 23 章总结课与各章讲稿中反复提醒）]
#table(columns: (0.4fr, 1.8fr, 2.6fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 4.5pt,
  table.header([序号], [易错点], [纠正 / 记忆]),
  [1], [把 $bold(B)$ 方向当电流方向], [右手螺旋：拇指电流、四指 B（直导线）；圆电流：四指电流、拇指轴线 B],
  [2], [有限长直导线角度代错 / 用 $2 pi a$], [只有无限长才 $mu_0 I/(2 pi a)$；有限长 $cos theta_1 - cos theta_2$，延长线为 0],
  [3], [介质中 $B$ 直接用真空公式], [先 $H = I_c/(2 pi r)$ 再 $B = mu_0 mu_r H$；$H$ 只数传导电流],
  [4], [法拉第定律漏负号或漏匝数 $N$], [磁链 $Psi = N Phi$；$cal(E) = -dif Psi/dif t$；楞次定律定方向],
  [5], [感生电场方向判反], [$B$ 增大 → 感应电流磁场反抗 → 用右手螺旋反推 $E_B$；$E_B = r/2 dot(B)$ 的符号随 $dif B/dif t$],
  [6], [自感 / 磁能忘乘 / 忘除 2], [$cal(E)_L = -L dif I/dif t$；$W_m = 1/2 L I^2$；$w_m = B^2/(2 mu)$],
  [7], [位移电流当成电荷运动], [$I_D = dif Phi_D/dif t$；真空中也有；不产生焦耳热],
  [8], [麦氏方程 $rot bold(H)$ 写成 $rot bold(B)$], [$rot bold(H) = bold(j)_c + partial bold(D)/partial t$（真空中 $bold(j)=0$ 时 $rot bold(B) = mu_0 epsilon_0 partial bold(E)/partial t$）],
  [9], [平面波 $E, H$ 差 $90 degree$ 相位], [同频同相；$E_0/H_0 = sqrt(mu/epsilon)$；$E_0 = c B_0$ 仅真空],
  [10], [波强忘乘 $1/2$], [$I = overline(S) = 1/2 E_0 H_0 = 1/2 epsilon_0 c E_0^2$],
  [11], [半波损失判断错], [反射光从光疏→光密才有 $lambda/2$；两界面各判一次，恰一个才加],
  [12], [薄膜光程差漏 $n_2$ 或漏 $cos r$], [斜入射 $2 n_2 e cos r$；正入射 $2 n_2 e$；附加 $delta'$ 单独判],
  [13], [劈尖棱边 / 牛顿环中心明暗记反], [空气劈尖棱边暗纹 $k=0$；牛顿环中心暗斑 $k=0$],
  [14], [牛顿环明环半径写成 $(2k+1)$], [明环 $r = sqrt((2k-1)R lambda/2)$，$k = 1,2,dots$；暗环 $r = sqrt(k R lambda)$，$k = 0,1,dots$],
  [15], [迈克耳孙动镜移动当成 $N lambda$], [往返光程差 $2 Delta d = N lambda$；插片 $2(n-1)h$],
  [16], [单缝公式解成明纹], [$a sin theta = k lambda$ 是暗纹；中央明纹 $theta=0$，宽 $2 f lambda/a$],
  [17], [光栅方程用 $a$ 不用 $d$], [$d = a + b$；缺级 $k = (d/a) k'$；最大级次 $k < d/lambda$],
  [18], [缺级只扣 $k'=1$], [$k'$ 可取 1,2,...；先求所有 $k = (d/a)k'$ 在 $k_max$ 内的值再扣],
  [19], [爱里斑少 1.22], [$theta_1 = 1.22 lambda/D$；圆孔才有 1.22，单缝没有],
  [20], [自然光过偏振片不减半 / 马吕斯用 $cos$], [自然光 $I_0/2$；线偏振 $I = I_0 cos^2 alpha$],
  [21], [布儒斯特角分子分母颠倒], [$tan i_b = n_2/n_1$（折射方 / 入射方）；$i_b + r = 90 degree$；反射光垂直入射面],
  [22], [o 光 e 光振动方向对调], [o 光振动 ⊥ 主平面（主截面）；e 光振动 ∥ 主平面（主截面）],
  [23], [洛伦兹变换正负号、$gamma$ 乘反], [明确 $S'$ 相对 $S$ 速度方向；逆变换 $v -> -v$；$L = L_0/gamma$（固有最长）、$tau = gamma tau_0$（固有时最短）],
  [24], [同时性只代 $Delta t$ 不算 $Delta x$], [$Delta t' = gamma(Delta t - v Delta x/c^2)$；同地同时才绝对],
  [25], [相对论动能写成 $1/2 m v^2$ 或 $gamma m_0 c^2$], [$E_k = (gamma - 1) m_0 c^2$；$E = gamma m_0 c^2 = E_0 + E_k$],
  [26], [光子动量 / 质量混用], [$p = h/lambda = E/c$；$m = E/c^2$；静质量 0],
  [27], [光电方程漏逸出功或把 $U_a$ 乘错], [$h nu = A + e U_a$；$A = h nu_0 = h c/lambda_0$；$U_a$ 单位 V],
  [28], [康普顿偏移与入射波长有关 / 角度代错], [$Delta lambda = lambda_c(1 - cos phi)$ 与 $lambda_0$ 无关；$phi = 90 degree$ 为 $lambda_c$，$180 degree$ 为 $2 lambda_c$],
  [29], [玻尔能级 $E_n = -13.6/n^2$ 代成正的或 $n$ 取错], [激发能 $E = E_n - E_1$ 反解 $n = sqrt(13.6/(13.6 - E))$；$n$ 取整到不超过；类氢乘 $Z^2$],
  [30], [波函数归一化求 $A$、概率密度当概率], [$integral |Psi|^2 dif V = 1$；$|Psi|^2$ 为概率密度，概率要积分；势阱 $A = sqrt(2/a)$],
  [31], [势阱 $n$ 从 0 开始 / $E_n$ 与 $a$ 成正比], [$n = 1,2,dots$；$E_n = n^2 h^2/(8 m a^2) prop 1/a^2$],
  [32], [不确定关系 $Delta E Delta t$ 中 $Delta t$ 用错], [$Delta t ~ tau$（寿命）→ 能级宽度 $Delta E ~ planck/(2 tau)$；谱线宽度 $Delta lambda = lambda^2 Delta nu/c$],
)

== 附录 B　公式速查（按章默写清单） <formula>

#block(fill: rgb("#F3F6FA"), stroke: (left: 3pt + navy), inset: 0.8em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.2pt)[用法：遮住右列，只看左列口述公式与条件；写错的行回到对应章节。标有条件括号的必须一起背。
]
]

=== B.1 电磁学（第 1–4 章）

#table(columns: (1.25fr, 3.2fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([知识点], [公式 / 条件]),
  [电流密度 / 欧姆定律微分式], [$I = integral bold(j) dot dif bold(S)$，$j = n q v_d$，$bold(j) = sigma bold(E)$，$∯ bold(j) dot dif bold(S) = -dif q_"内"/dif t$],
  [电动势], [$cal(E) = integral_(-)^(+) bold(E)_k dot dif bold(l)$（标量，电源内部 − → +）],
  [毕奥–萨伐尔], [$dif bold(B) = mu_0/(4 pi) (I dif bold(l) times hat(bold(r)))/r^2$；$mu_0 = 4 pi times 10^(-7) "N/A"^2$],
  [直导线 / 圆弧 / 圆电流], [$(mu_0 I)/(4 pi a)(cos theta_1 - cos theta_2)$；$mu_0 I phi/(4 pi R)$；轴线 $(mu_0 I R^2)/(2(R^2+x^2)^(3/2))$],
  [螺线管 / 螺绕环 / 圆柱], [$mu_0 n I$（端口一半）；$(mu_0 N I)/(2 pi r)$；内 $(mu_0 I r)/(2 pi R^2)$ 外 $(mu_0 I)/(2 pi r)$],
  [磁场高斯 / 安培环路], [$∯ bold(B) dot dif bold(S) = 0$；$integral.cont bold(B) dot dif bold(l) = mu_0 sum I$（右手螺旋定正负）],
  [安培力 / 磁力矩], [$bold(F) = I bold(L)_("起→终") times bold(B)$（匀强）；$bold(M) = bold(m) times bold(B)$，$m = N I S$，$M = m B sin theta$],
  [磁矩受力矩功], [$A = I Delta Phi$（单匝）、$N I Delta Phi$（$N$ 匝，$I$ 恒定）],
  [洛伦兹力 / 圆周], [$bold(F) = q bold(v) times bold(B)$；$R = (m v)/(q B)$，$T = (2 pi m)/(q B)$；螺旋 $R = m v sin theta/(q B)$，$h = v cos theta T$],
  [速度选择器 / 质谱仪], [$v = E/B$；$m = q B^2 R^2/(2 U)$],
  [霍尔效应], [$U_H = (I B)/(n q d)$，$R_H = 1/(n q)$，$U_H = R_H I B/d$],
  [磁介质], [$mu_r = B/B_0$，$bold(M) = sum bold(p)_m/Delta V$，$bold(j)_s = bold(M) times bold(n)$，$integral.cont bold(M) dot dif bold(l) = sum I_s$],
  [H 与介质环路], [$bold(H) = bold(B)/mu_0 - bold(M)$，$integral.cont bold(H) dot dif bold(l) = sum I_c$；$bold(B) = mu_0 mu_r bold(H)$，$mu_r = 1 + chi_m$],
  [法拉第 / 楞次], [$cal(E)_i = -dif Psi/dif t$，$Psi = N Phi$；$q = (Psi_1 - Psi_2)/R$],
  [动生 / 感生], [$cal(E) = integral (bold(v) times bold(B)) dot dif bold(l)$，转棒 $1/2 B omega l^2$；$integral.cont bold(E)_B dot dif bold(l) = -dif Phi/dif t$],
  [圆柱感生电场], [$E_B = r/2 dif B/dif t$（$r<R$），$R^2/(2r) dif B/dif t$（$r>R$）；弦棒 $1/2 l h dif B/dif t$],
  [自感 / 互感 / 磁能], [$cal(E)_L = -L dif I/dif t$，$L = mu n^2 V = mu N^2 S/l$；$cal(E)_(21) = -M dif I_1/dif t$；$W_m = 1/2 L I^2$，$w_m = B^2/(2 mu) = 1/2 mu H^2$],
  [位移电流 / 全电流], [$I_D = dif Phi_D/dif t$，$bold(j)_D = partial bold(D)/partial t$；$integral.cont bold(H) dot dif bold(l) = sum (I_c + I_D)$],
  [麦克斯韦方程组], [$∯ bold(D) dot dif bold(S) = integral rho dif V$；$integral.cont bold(E) dot dif bold(l) = -integral partial bold(B)/partial t dot dif bold(S)$；$∯ bold(B) dot dif bold(S)=0$；$integral.cont bold(H) dot dif bold(l) = integral (bold(j)_c + partial bold(D)/partial t) dot dif bold(S)$],
  [电磁波], [$u = 1/sqrt(epsilon mu)$，$c = 1/sqrt(epsilon_0 mu_0)$，$E_0/H_0 = sqrt(mu/epsilon)$；$w = 1/2(epsilon E^2 + mu H^2)$，$bold(S) = bold(E) times bold(H)$，$I = 1/2 E_0 H_0 = 1/2 epsilon_0 c E_0^2$],
)

=== B.2 光学（第 5–7 章）

#table(columns: (1.25fr, 3.2fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([知识点], [公式 / 条件]),
  [相干叠加], [$I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi$；$Delta phi = 2 pi delta/lambda$；明 $delta = +-k lambda$，暗 $delta = +-(2k+1)lambda/2$],
  [光程 / 光程差], [$L = n l$，$delta = sum n_i l_i - sum n_j l_j$；盖薄膜 $delta$ 增 $(n-1)h$；透镜不附加光程差],
  [杨氏双缝], [$delta = d x/D$，明 $x = +-k D lambda/d$，暗 $x = +-(2k+1)D lambda/(2d)$，$Delta x = D lambda/d$],
  [洛埃镜 / 双面镜 / 双棱镜], [半波损失 $lambda/2$；镜端暗纹；$Delta x = D lambda/d$，虚源间距 $d$ 等效],
  [薄膜（反射）], [$delta = 2 n_2 e cos r + delta'$；正入射 $2 n_2 e + delta'$；半波损失恰一次时 $delta' = lambda/2$，否则 0],
  [增透 / 增反], [增透：$2 n_2 e = (2k+1)lambda/2$，$e_"min" = lambda/(4n_2)$；增反：$2 n_2 e + lambda/2 = k lambda$，$e n_2 = lambda/4$],
  [等倾条纹吐 / 吞], [$Delta e = N lambda/(2 n_2)$；膜厚增加条纹从中心吐出],
  [劈尖], [$delta = 2 n_2 e + lambda/2$（空气劈尖）；暗 $e_k = k lambda/(2n_2)$（棱边 $k=0$ 暗）；明 $e_k = (2k-1)lambda/(4 n_2)$；$l = lambda/(2 n_2 theta)$，$Delta e = lambda/(2 n_2)$],
  [牛顿环], [空气膜：暗环 $r_"暗" = sqrt(k R lambda)$（$k=0,1,dots$），明环 $r_"明" = sqrt((2k-1)R lambda/2)$（$k=1,2,dots$）；介质中 $r_"暗"^2 = k R lambda/n$],
  [迈克耳孙], [$2 Delta d = N lambda$；插片 $2(n-1)h = N lambda$],
  [多光束 / 可见度], [$I = I_0 [sin(N phi/2)/(N sin(phi/2))]^2$，$phi = 2 pi d sin theta/lambda$；$V = (I_max - I_min)/(I_max + I_min)$；$L_max = lambda^2/Delta lambda$（B 不考）],
  [单缝衍射], [暗 $a sin theta = +-k lambda$；明 $a sin theta = +-(2k+1)lambda/2$（近似）；$x_k approx f k lambda/a$；中央宽 $2 f lambda/a$；$I = I_0(sin u/u)^2$，$u = pi a sin theta/lambda$],
  [圆孔 / 分辨], [$theta_1 = 1.22 lambda/D$，$d = 2.44 f lambda/D$；$theta_0 = 1.22 lambda/D$，$R = D/(1.22 lambda)$],
  [光栅], [$d sin theta = +-k lambda$，$d = a+b$；缺级 $k = (d/a)k'$；$k_max < d/lambda$；斜入射 $d(sin theta +- sin i) = k lambda$；$I = I_0(sin u/u)^2 [sin(N phi/2)/(N sin(phi/2))]^2$],
  [X 射线衍射（B 不考）], [$2 d sin theta = k lambda$（掠射角）],
  [偏振片 / 马吕斯], [自然光过偏振片 $I_0/2$；线偏振 $I = I_0 cos^2 alpha$；两偏振片自然光 $I = 1/2 I_0 cos^2 alpha$],
  [偏振度], [$P = (I_max - I_min)/(I_max + I_min)$；自然光 0，线偏振 1],
  [布儒斯特], [$tan i_b = n_2/n_1$；$i_b + r = 90 degree$；反射光垂直入射面完全偏振],
  [双折射 / 波片], [o 光振动 ⊥ 主平面、e 光 ∥ 主平面；方解石 $n_o = 1.658 > n_e = 1.486$（负晶体）；$delta_0 = (n_o - n_e)d$#linebreak() 波片（B 不考）：$lambda/4$ 片 $Delta phi = pi/2$ 奇数倍，$lambda/2$ 片 $Delta phi = pi$ 奇数倍],
  [偏振光干涉（B 不考）], [$Delta phi_perp = 2 pi(n_o - n_e)d/lambda + pi$；$Delta phi_(parallel) = 2 pi(n_o - n_e)d/lambda$],
)

=== B.3 近代物理（第 8–10 章）

#table(columns: (1.25fr, 3.2fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4pt,
  fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
  table.header([知识点], [公式 / 条件]),
  [伽利略 / 洛伦兹], [$x' = x - v t$，$t' = t$；$x' = gamma(x - v t)$，$t' = gamma(t - v x/c^2)$，$gamma = 1/sqrt(1 - v^2/c^2)$；逆变换 $v -> -v$],
  [速度变换], [$u'_x = (u_x - v)/(1 - v u_x/c^2)$，$u'_y = u_y sqrt(1 - v^2/c^2)/(1 - v u_x/c^2)$；逆变换 $v -> -v$],
  [同时 / 因果], [$Delta t' = gamma(Delta t - v Delta x/c^2)$；异地同时 → 不同时；因果事件 $Delta x <= c Delta t$ 时序不变],
  [尺缩 / 钟慢], [$L = L_0 sqrt(1 - v^2/c^2)$（固有最长，仅运动方向）；$tau = tau_0/sqrt(1 - v^2/c^2)$（固有时最短）],
  [质速 / 动量 / 力], [$m = gamma m_0$，$bold(p) = gamma m_0 bold(v)$，$bold(F) = dif bold(p)/dif t$],
  [动能 / 质能], [$E_k = (gamma - 1)m_0 c^2$，$E_0 = m_0 c^2$，$E = m c^2 = E_0 + E_k$，$Delta E = Delta m c^2$],
  [能量–动量 / 光子], [$E^2 = p^2 c^2 + m_0^2 c^4$；光子 $m_0 = 0$：$E = p c = h nu = h c/lambda$，$p = h/lambda$],
  [黑体], [$E_B = sigma T^4$（$sigma = 5.67 times 10^(-8)$），$lambda_m T = b$（$b = 2.898 times 10^(-3) "m" dot "K"$）；$epsilon = h nu$],
  [普朗克公式], [$e_B(lambda, T) = (2 pi h c^2)/(lambda^5) 1/(e^(h c/(lambda k T)) - 1)$；$e_B(nu, T) = (2 pi h nu^3)/(c^2) 1/(e^(h nu/(k T)) - 1)$],
  [光电效应], [$h nu = A + 1/2 m v_max^2 = A + e U_a$；$nu_0 = A/h$，$lambda_0 = h c/A$；$h = 6.63 times 10^(-34) "J" dot "s"$，$h c approx 1240 "eV" dot "nm"$],
  [康普顿], [$Delta lambda = lambda - lambda_0 = (h)/(m_0 c)(1 - cos phi) = lambda_c(1 - cos phi)$，$lambda_c = h/(m_0 c) = 0.00243 "nm"$],
  [氢原子光谱 / 玻尔], [$1/lambda = R_H(1/m^2 - 1/n^2)$（$n > m$，$R_H = 1.097 times 10^7 "m"^(-1)$）；$L = m_e v r = n planck$；$h nu = E_n - E_m$],
  [氢原子轨道 / 能级], [$r_n = n^2 a_0$，$a_0 = 0.0529 "nm"$；$E_n = -13.6/n^2 "eV"$（$E_1 = -13.6 "eV"$，电离能 $13.6 "eV"$）；类氢 $E_n = -13.6 Z^2/n^2 "eV"$],
  [德布罗意], [$lambda = h/p$，$nu = E/h$；非相对论 $p = sqrt(2 m E_k)$；电子 $lambda = 1.226/sqrt(U/"V") "nm"$],
  [不确定关系], [$Delta x Delta p_x >= planck/2$，$Delta E Delta t >= planck/2$（$planck = h/(2 pi)$）；$Delta E ~ planck/tau$],
  [波函数], [$|Psi|^2$ 概率密度，$integral |Psi|^2 dif V = 1$；自由粒子 $Psi = A e^(-i(E t - bold(p) dot bold(r))/planck)$；标准条件：连续、单值、有限],
  [薛定谔方程], [$i planck (partial Psi)/(partial t) = hat(H) Psi$，$hat(H) = -(planck^2)/(2 m) nabla^2 + U$；定态 $Psi = psi e^(-i E t/planck)$，$hat(H) psi = E psi$],
  [一维无限深势阱], [$psi_n = sqrt(2/a) sin(n pi x/a)$，$E_n = n^2 h^2/(8 m a^2)$，$n = 1,2,dots$；$Delta E = (2n+1)h^2/(8 m a^2)$],
  [势垒 / 谐振子（B 不考）], [$T approx 16(E/U_0)(1 - E/U_0) e^(-2 kappa a)$，$kappa = sqrt(2 m(U_0 - E))/planck$；$E_n = (n + 1/2) h nu$，$n = 0,1,2,dots$，零点能 $h nu/2$],
)

== 附录 C　易错清单（考前 10 分钟只查这一页） <errors>

#block(fill: rgb("#FBF0EE"), stroke: (left: 3pt + red), inset: 0.85em, radius: (right: 3pt))[
  #set par(first-line-indent: 0em)
  #text(size: 9.5pt)[
    下面每行格式：*症状 → 动作*。做题时若发现自己在对应位置犹豫，立刻按「动作」列处理。
  ]
]

#table(columns: (0.35fr, 2.3fr, 2.45fr), stroke: 0.4pt + rgb("#C9D3E0"), inset: 4pt,
  fill: (_, y) => if y == 0 { rgb("#FDE9D9") },
  table.header([序号], [症状 / 易错], [动作 / 纠正]),
  [1], [$bold(B)$ 方向判断犹豫], [先画电流，右手螺旋；线圈看磁矩 $bold(m)$ 与 $bold(B)$ 叉积],
  [2], [安培环路电流正负不会取], [先定回路绕向，右手螺旋判电流正负，被围代数和],
  [3], [螺线管 $n$ 与 $N$ 混], [$n = N/l$，$L = mu n^2 V = mu N^2 S/l$],
  [4], [磁通积分忘乘 $l$ 或用 $B S$], [不均匀磁场取窄条 $dif S = l dif x$，积分上限几何距离],
  [5], [磁力矩夹角 $theta$ 取错], [$theta$ 是法线 $bold(n)$ 与 $bold(B)$ 夹角；$M = m B sin theta$],
  [6], [洛伦兹力做功], [洛伦兹力永不做功；向心力 = 洛伦兹力只改方向],
  [7], [$R = m v/(q B)$ 忘用相对论质量], [高速粒子用 $p = gamma m_0 v$，$R = p/(q B)$],
  [8], [霍尔系数符号], [$R_H = 1/(n q)$；电子 $q = -e$ 为负；p 型为正],
  [9], [介质中求 $B$ 忘乘 $mu_r$], [先 $H$（只数 $I_c$）→ $B = mu_0 mu_r H$ → $M = chi_m H$],
  [10], [铁磁质用固定 $mu_r$], [铁磁质 $B$–$H$ 非线性有磁滞；只可按题给工作点算],
  [11], [法拉第定律漏 $N$ 或漏负号], [$Psi = N Phi$，$cal(E) = -dif Psi/dif t$；楞次定律定实际方向],
  [12], [感应电量用变化率], [$q = (Psi_1 - Psi_2)/R$，只看始末磁链差],
  [13], [转棒电动势漏 $1/2$], [$cal(E) = 1/2 B omega l^2$；绕中点转总电动势 0],
  [14], [感生电场方向 / 大小搞混], [内 $E_B = r/2 thin dot(B)$、外 $R^2/(2r) thin dot(B)$；方向由楞次定；沿半径棒为 0],
  [15], [自感电动势正负号], [$cal(E)_L = -L dif I/dif t$：$I$ 增时反抗（与 $I$ 反向）],
  [16], [磁能密度漏 2 / 用错 $B$], [$w_m = B^2/(2 mu) = 1/2 mu H^2$；$W_m = 1/2 L I^2$],
  [17], [位移电流方向], [充电时与 $I_c$ 同向、放电时与 $I_c$ 同向变化（均由 $dif bold(D)/dif t$ 定）],
  [18], [麦氏方程符号], [$rot bold(E) = -partial bold(B)/partial t$ 有负号；$rot bold(H) = bold(j)_c + partial bold(D)/partial t$ 全为正],
  [19], [平面波 $E_0/H_0$ 用 $c$], [$E_0/H_0 = sqrt(mu/epsilon)$；真空才 $E_0 = c B_0$；$E, H$ 同相],
  [20], [波强漏 $1/2$], [$I = 1/2 E_0 H_0 = 1/2 epsilon_0 c E_0^2$],
  [21], [半波损失乱加], [只反射；从光疏到光密才加 $lambda/2$；两界面分别判，恰一次才加],
  [22], [薄膜公式忘 $cos r$ 或 $n_2$], [$delta = 2 n_2 e cos r + delta'$；正入射 $2 n_2 e + delta'$],
  [23], [劈尖棱边明暗反], [空气劈尖 $e=0$ 处 $delta = lambda/2$ → 暗纹 $k=0$],
  [24], [牛顿环半径明暗反], [暗 $r = sqrt(k R lambda)$（$k=0,1,dots$）；明 $r = sqrt((2k-1)R lambda/2)$（$k=1,2,dots$）],
  [25], [迈克耳孙光程差少 2], [$2 Delta d = N lambda$；插片 $2(n-1)h = N lambda$],
  [26], [单缝把暗纹当明纹], [$a sin theta = k lambda$ 为暗纹；中央明纹宽 $2 f lambda/a$],
  [27], [光栅缺级只扣第一级], [缺级 $k = (d/a)k'$ 所有 $k'$ 都列；$k_max < d/lambda$ 取严格小于],
  [28], [爱里斑漏 1.22 / 分辨本领倒置], [$theta_0 = 1.22 lambda/D$；$R = 1/theta_0$；$D$ 越大、$lambda$ 越短越分辨],
  [29], [自然光过偏振片不 / 2], [自然光 $I = I_0/2$；线偏振 $I = I_0 cos^2 alpha$],
  [30], [布儒斯特角反过来], [$tan i_b = n_2/n_1$；$i_b + r = 90 degree$；反射光垂直入射面],
  [31], [o、e 光振动方向反], [o ⊥ 主平面（主截面），e ∥ 主平面；方解石 $n_o > n_e$],
  [32], [$gamma$ 乘反 / 同时性漏 $Delta x$], [固有长度最长、固有时最短；$Delta t' = gamma(Delta t - v Delta x/c^2)$；先明确 $S'$ 相对 $S$ 的 $v$ 方向],
  [33], [相对论动能公式错], [$E_k = (gamma - 1)m_0 c^2$；$E = gamma m_0 c^2$；加速功 = $Delta E_k$],
  [34], [康普顿角度 / 波长混], [$Delta lambda = lambda_c(1 - cos phi)$ 与 $lambda_0$ 无关；$90 degree$ → $lambda_c$，$180 degree$ → $2 lambda_c$],
  [35], [光电方程/红限混], [$h nu = A + e U_a$，$nu_0 = A/h$，$lambda_0 = h c/A$；$U_a$ 单位 V，$E_k$ 用 eV 与 $h c = 1240$ 配合],
  [36], [玻尔能级 $n$ 取错], [先 $E_n = E_1 + E$，再 $n = sqrt(-13.6/E_n)$，取不超过的整数；谱线按 $n -> m$ 全列],
  [37], [德布罗意用 $p = m v$ 未看相对论], [电子加速 $U$ 不大用 $p = sqrt(2 m e U)$；$U > 10^5 "V"$ 用相对论；宏观物体波动性可忽略],
  [38], [波函数 / 概率混淆], [$Psi$ 是概率幅；$|Psi|^2$ 是概率密度；求概率要积分；归一化 $A = sqrt(2/a)$],
  [39], [势阱 $n$ 从 0 / $E_n prop a$], [$n = 1,2,dots$；$E_n = n^2 h^2/(8 m a^2) prop 1/a^2$；节点数 $n-1$],
  [40], [能级宽度 / 谱线宽度混], [$Delta E ~ planck/(2 tau)$；$Delta nu = Delta E/h$；$Delta lambda = lambda^2 Delta nu/c$],
)

== 附录 D　考前速记卡与复习路线 <cards>

#text(size: 12pt, fill: navy, weight: "bold")[D.1 考前 30 分钟速记卡（只背这 12 条）]
#sheet([电磁 1], [右手螺旋定 $bold(B)$；毕氏定律三类结果：直导线 $mu_0 I/(2 pi a)$、圆弧 $mu_0 I phi/(4 pi R)$、圆电流轴 $mu_0 I R^2/[2(R^2+x^2)^(3/2)]$；无限长螺线管 $mu_0 n I$],
[电磁 2], [安培力 $I bold(L) times bold(B)$；磁矩 $bold(m)=N I S bold(n)$，$bold(M)=bold(m) times bold(B)$；洛伦兹力不做功，$R = m v/(q B)$、$T = 2 pi m/(q B)$],
[电磁 3], [介质：$H$ 只数 $I_c$，$B = mu_0 mu_r H$，$mu_r = 1+chi_m$；磁化电流 $j_s = M$],
[电磁 4], [$cal(E) = -dif Psi/dif t$；动生 $integral (bold(v) times bold(B)) dot dif bold(l)$；转棒 $1/2 B omega l^2$；感生 $E_B$ 由楞次；$cal(E)_L = -L dif I/dif t$；$W_m = 1/2 L I^2$，$w_m = B^2/(2 mu)$],
[电磁 5], [$I_D = dif Phi_D/dif t$；$integral.cont bold(H) dot dif bold(l) = sum (I_c + I_D)$；$rot bold(E) = -partial bold(B)/partial t$；$bold(S) = bold(E) times bold(H)$，$I = 1/2 E_0 H_0$],
[干涉], [$delta = sum n l$；双缝 $d x/D$、$Delta x = D lambda/d$；薄膜 $2 n_2 e cos r + delta'$；半波损失只反射且恰一次才加；劈尖 $l = lambda/(2 n_2 theta)$；牛顿环 $r_"暗"^2 = k R lambda$；迈克耳孙 $2 Delta d = N lambda$],
[衍射], [单缝暗 $a sin theta = k lambda$，中央宽 $2 f lambda/a$；圆孔 $theta_0 = 1.22 lambda/D$；光栅 $d sin theta = k lambda$，缺级 $k = (d/a)k'$，$k_max < d/lambda$],
[偏振], [自然光过偏振片 $I_0/2$；马吕斯 $I = I_0 cos^2 alpha$；布儒斯特 $tan i_b = n_2/n_1$，反射光垂直入射面；o ⊥ 主平面、e ∥ 主平面；方解石 $n_o > n_e$],
[相对论], [$gamma = 1/sqrt(1-v^2/c^2)$；洛伦兹变换；$L = L_0/gamma$；$tau = gamma tau_0$；$m = gamma m_0$；$E_k = (gamma-1)m_0 c^2$；$E = m c^2$；$E^2 = p^2 c^2 + m_0^2 c^4$；光子 $E = p c$],
[早期量子], [$E_B = sigma T^4$、$lambda_m T = b$；$h nu = A + e U_a$（$h c approx 1240 "eV" dot "nm"$）；$Delta lambda = lambda_c(1 - cos phi)$；$1/lambda = R_H(1/m^2 - 1/n^2)$；$E_n = -13.6/n^2 "eV"$],
[量子力学], [$lambda = h/p$；$Delta x Delta p_x >= planck/2$；$|Psi|^2$ 概率密度、归一化；$i planck partial Psi/partial t = hat(H) Psi$；势阱 $E_n = n^2 h^2/(8 m a^2)$，$psi_n = sqrt(2/a) sin(n pi x/a)$],
[考场], [先做会做的选择（每题 ≤1 分钟）；计算题先写公式再代数；方向、符号、单位单独检查一遍；结果数量级用 $h c = 1240 "eV" dot "nm"$、$mu_0/4 pi = 10^(-7)$ 快速验算],
)

#text(size: 12pt, fill: navy, weight: "bold")[D.2 复习路线（按可用时间选择）]
#table(columns: (0.9fr, 4.0fr), stroke: 0.45pt + rgb("#D6E0ED"), inset: 5pt,
  table.header([时间], [做什么]),
  [7 天 · 每天 2 小时], [Day 1 第 1–2 章（磁场 + 介质）：读章首 + 速记，做自测 1.1–2.5；Day 2 第 3–4 章（电磁感应 + 电磁波），做自测 3.1–4.5 + 模拟 A 二(2)、B 二(1)；Day 3 第 5 章（干涉）+ 习题精讲例 5.1–5.6；Day 4 第 6–7 章（衍射 + 偏振）+ 模拟 A 二(3)、B 二(2)；Day 5 第 8 章（相对论）+ 模拟 A 二(4)；Day 6 第 9–10 章（量子）+ 模拟 B 二(3)(4)；Day 7 限时做模拟 A/B 选择题 + 附录 A/C 速查],
  [3 天 · 每天 4 小时], [Day 1 电磁学 4 章（过速记 + 每章 5 道自测 + 课后公式默写）；Day 2 光学 3 章（重点：半波损失、光栅缺级、布儒斯特）；Day 3 近代物理 3 章 + 一套模拟卷限时 + 错题回查],
  [1 天 · 6 小时], [上午：附录 A 基本要求逐条勾选 + 附录 B 公式默写（错行回到对应章例题）；下午：模拟 A 卷限时 120 分钟 + 对照评分点自批；晚上：错题对应章节速记 + 模拟 B 选择题 + 附录 C 易错清单],
  [考前一夜 / 当天], [只看附录 D 速记卡 + 附录 C 易错清单；重做一遍各章速记里的「第一反应」；不碰新题难题，保证睡眠],
)

#note("如何使用《习题精讲》与《模拟考题与详解》")[
  《习题精讲》：每章先「闭卷自测答案」（做完章末 5 题再核对），再「课件代表例题」——所有例题给出#strong[题目]与完整#strong[解]，与课件例题号一一对应，可当步骤模板背。
  《模拟考题与详解》：先看「题型套路决策表」与「随堂练」，再做 A 卷（对应正文例 1、3、5、8 的重点）与 B 卷（对应例 2、4、6、9、10 的重点），最后按评分点自批。
]
