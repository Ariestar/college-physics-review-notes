#import "template.typ": *

= 第六章 光的衍射（课件第 18 章） <begin6>
#import "review.typ": start, recap
#start("6", [光通过狭缝、圆孔或光栅后为何出现明暗条纹？光学仪器分辨极限由什么决定？],
  [惠更斯–菲涅耳原理 → 半波带法 → 单缝暗纹 $a sin theta = k lambda$ → 圆孔爱里斑 $theta_1 = 1.22 lambda/D$ → 瑞利判据 $theta_m = 1.22 lambda/D$ → 光栅：单缝衍射因子 × 多缝干涉因子 → 光栅方程 $d sin theta = k lambda$ → 缺级 $d/a = k/k'$],
  [光的干涉（相位差与光程差）、透镜焦距、圆与狭缝几何、小角近似 $sin theta approx tan theta approx theta$],
  [先判是「单缝 / 圆孔 / 光栅」哪类图样，再套对应公式；光栅题一定先算 $d$、再查缺级、再数级次],
  [单缝暗纹 $a sin theta = +-k lambda$；中央明纹宽 $2 f lambda/a$；爱里斑 $theta_1 = 1.22 lambda/D$；瑞利判据 $theta_m = 1.22 lambda/D$；光栅方程 $d sin theta = +-k lambda$；缺级 $k = (d/a) k'$],
  [单缝中央宽与暗纹间距；圆孔分辨最小角与相机 / 人眼；光栅方程求 $d, lambda, k_max$；缺级与谱线数；斜入射光栅],
  [惠更斯–菲涅耳原理；半波带法得单缝暗纹；光栅光强公式（单缝因子 × 多缝因子）；瑞利判据],
  [半波带法：$a sin theta = k lambda$ 时缝被分成偶数个半波带相消为暗；中央明纹宽度是其他明纹的 2 倍；光栅主极大由缝间干涉决定、强度受单缝衍射包络调制])

#exam("本章重点分级（对应第 23 章基本要求 1–6 条；B 类不考 X 射线衍射）")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [惠更斯–菲涅耳原理、两类衍射], [★], [选择：菲涅耳（有限远）与夫琅禾费（无限远，透镜实现）的区别],
    [单缝夫琅禾费衍射（半波带法）], [★★★], [暗纹 $a sin theta = +-k lambda$，明纹近似 $a sin theta = +-(2k+1)lambda/2$#linebreak() 中央明纹宽度 $2 f lambda/a$#linebreak() 波长变化、缝宽变化对条纹影响#linebreak() 白光：某级明纹与另一波长暗纹重合],
    [单缝光强分布], [★★], [$I = I_0 (sin u/u)^2$，$u = pi a sin theta/lambda$#linebreak() 次极大相对强度约 4.7%],
    [圆孔衍射、爱里斑、瑞利判据], [★★★], [$theta_1 = 1.22 lambda/D$、爱里斑直径 $2.44 f lambda/D$#linebreak() 最小分辨角 $theta_m = 1.22 lambda/D$，分辨本领 $1/theta_m$#linebreak() 望远镜 / 照相机 / 人眼计算],
    [光栅衍射与光栅方程], [★★★], [$d sin theta = +-k lambda$，$d = a+b$#linebreak() 缺级 $k = (d/a)k'$#linebreak() $k_max < d/lambda$ 与可见谱线条数#linebreak() 斜入射 $d(sin theta +- sin i) = k lambda$#linebreak() 谱线重合（双波长）],
    [光栅光谱], [★★], [白光入射：同级长波衍射角大#linebreak() 高级次光谱重叠],
    [X 射线衍射、布拉格公式], [★ #tag("B 不考")], [劳厄斑、$2 d sin theta = k lambda$（掠射角）],
  )
]

#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　衍射与干涉的分工：干涉关心「两束光程差」，衍射关心「一束光被孔径分割后各子波的相干叠加」。单缝 = 半波带数；光栅 = 每条缝先衍射（包络）、各缝再干涉（细亮线）。]

== 衍射现象与惠更斯–菲涅耳原理

#defn("光的衍射与两类衍射")[
  光遇到大小可与波长相比的障碍物或孔隙时，偏离直线传播、绕过障碍物并在屏上形成明暗分布的现象称光的衍射。只有障碍物或孔尺寸与波长数量级可比（$a$ 与 $lambda$ 同数量级）时衍射才显著。
  + #strong[菲涅耳衍射]：光源和（或）屏到障碍物的距离有限（近场衍射）；
  + #strong[夫琅禾费衍射]：光源与屏距障碍物均为无限远（远场衍射），实验上用两个透镜实现：点光源在 $L_1$ 焦平面 → 平行光；$L_2$ 把平行衍射光束会聚在焦平面。
]

#thm("惠更斯–菲涅耳原理")[
  波阵面上每一点都可视为发射子波的子波源；其后任一点 $P$ 的光振动是到达该点的#hl[所有子波的相干叠加]。面元 $dif S$ 在 $P$ 点引起的振动正比于 $(dif S)/r dot f(theta) cos(omega t + phi_0 - 2 pi r/lambda)$，其中 $theta$ 为 $dif S$ 的波面法线与 $r$ 的夹角，$f(theta)$ 为方向因子（随 $theta$ 增大而减小，$theta = 0$ 最大）。理论上可由此积分求任意孔径的衍射场，本章重点是#hl[用半波带法和子波叠加思想分析典型问题]。
]

== 单缝夫琅禾费衍射

#thm("半波带法与单缝暗纹条件")[
  缝宽 $a$ 的单缝，平行光垂直入射，衍射角 $theta$（衍射光与缝平面法线的夹角）方向两边缘子波的光程差 $Delta = a sin theta$。把单缝波阵面按每半波长宽度分成若干#hl[半波带]：相邻半波带对应点的子波光程差 $lambda/2$，两两相消。
  + 分成#strong[偶数]个半波带（$a sin theta = 2k dot lambda/2 = k lambda$）：全部两两抵消 → #hl[暗纹]，$k = +-1, +-2, dots$；
  + 分成#strong[奇数]个半波带（$a sin theta = (2k+1) lambda/2$）：剩下一个半波带的光未被抵消 → #hl[明纹（近似）]，$k = 1,2,dots$（中央明纹 $theta = 0$ 单独存在，$theta = 0$ 处 $a sin theta = 0$，各子波同相，$I_max = I_0$）。
  $ "暗纹： " a sin theta = +-k lambda; quad "明纹： " a sin theta = +-(2k+1) lambda/2 quad (k = 1,2,dots). $
  单缝衍射角分布只取决于比值 $lambda/a$：缝越窄（或波长越长），衍射越显著、各级衍射角越大。
]

#fml[单缝衍射条纹位置与宽度（屏上坐标 $x$ 自中央明纹中心量起，$theta$ 很小，$sin theta approx tan theta approx x/f$）：
  $ "暗纹位置： " x_k approx f (k lambda)/a quad (k = +-1,+-2,dots); $
  $ "中央明纹宽度： " d = x_1 - x_(-1) = (2 f lambda)/a quad ("角宽度 " Delta theta_0 approx 2 lambda/a); $
  $ "其他明纹宽度： " Delta x = (f lambda)/a quad ("为中央明纹的一半"). $
  光强分布（积分结果）：$I_theta = I_0 (sin u/u)^2$，$u = (pi a sin theta)/lambda$；$u = k pi$ 时为暗纹，中央明纹光强 $I_0$，第一级次极大光强约为 $0.047 I_0$。][缝宽 $a$、透镜焦距 $f$；$theta$ 很小近似；$sin theta approx x/f$；$u$ 用弧度]

#example("单缝衍射的中央明纹宽度与暗纹间距（课件例 1）")[
  #strong[题目]：波长 $lambda = 546 "nm"$ 的绿光垂直照射宽 $a = 0.437 "mm"$ 的单缝，缝后透镜焦距 $f = 40 "cm"$。求：(1) 中央明纹宽度 $d$；(2) 第 2 级暗纹到第 3 级暗纹的间距 $Delta x$。

  #strong[解]：(1) 由暗纹条件 $a sin theta_k = k lambda$，$theta$ 很小：
  $ d = 2 f tan theta_1 approx 2 f sin theta_1 = (2 f lambda)/a = (2 times 0.40 times 546 times 10^(-9))/(0.437 times 10^(-3)) = 1.0 times 10^(-3) "m" = 1.0 "mm". $
  (2) 第 $k$ 级暗纹 $x_k approx f k lambda/a$，故
  $ Delta x = x_3 - x_2 approx f (3 - 2) lambda/a = (f lambda)/a = d/2 = 0.50 "mm". $
  #strong[检查]：中央明纹是其他明纹宽度的 2 倍；$theta_1 approx 1.25 times 10^(-3)$ rad，小角近似成立。
]

#example("白光单缝衍射：某级明纹与另一波长暗纹重合（课件例 2）")[
  #strong[题目]：白光垂直照射同一单缝，在同一衍射角方向上，波长 $lambda' = 650 "nm"$ 光的第一级暗纹恰好与某一未知波长 $lambda$ 光的第一级明纹重合。求该未知波长 $lambda$。

  #strong[解]：同一衍射角 $theta$ 满足
  $ a sin theta = 1 dot lambda' quad ("650 nm 第一级暗纹"), quad a sin theta = (2 times 1 + 1) lambda/2 = 3 lambda/2 quad ("未知光第一级明纹"). $
  联立：$3 lambda/2 = 650 "nm" arrow.r lambda = 433 "nm"$（蓝紫光）。
  #strong[易错]：单缝“明纹”公式 $(2k+1)lambda/2$ 是半波带近似，不是严格极大位置（严格极大在 $tan u = u$ 处），作业与考试按课件近似式作答；第一级明纹 $k = 1$ 对应 $3 lambda/2$。
]

== 圆孔衍射与光学仪器分辨本领

#thm("圆孔衍射与爱里斑")[
  直径为 $D$ 的圆孔夫琅禾费衍射图样中央为亮斑（#strong[爱里斑]），周围为明暗相间同心圆环。第一级暗环的衍射角（爱里斑半角宽）：
  $ sin theta_1 = 1.22 lambda/D, quad theta_1 approx 1.22 lambda/D quad ("小角近似"). $
  爱里斑半径 $r_1 = f theta_1$，直径
  $ d = 2 f theta_1 = (2.44 f lambda)/D. $
  爱里斑角宽（$2 theta_1$）只取决于 $lambda/D$：$D$ 越大或 $lambda$ 越短，爱里斑越小。
]

#thm("瑞利判据与最小分辨角")[
  #strong[瑞利判据]：一个物点的爱里斑中心恰好落在另一物点爱里斑的第一级暗环上时，两物点恰能被分辨（此时两爱里斑中心角距离 $theta_0 = theta_1$）。光学仪器最小分辨角与分辨本领：
  $ theta_0 = 1.22 lambda/D, quad R = 1/theta_0 = D/(1.22 lambda). $
  提高分辨本领两条途径：#hl[增大通光孔径 $D$]、#hl[减小工作波长 $lambda$]。$R$ 越大分辨本领越高（最小分辨角越小）。对望远镜物镜 $D$、焦距 $f$ 时焦面上最小可分辨距离 $delta y = f theta_0$。
]

#example("照相机镜头的最小分辨角与分辨率（课件例）")[
  #strong[题目]：照相机镜头通光孔径 $D = 4.0 "cm"$，焦距 $f = 7.5 "cm"$，取 $lambda = 550 "nm"$（不考虑像差）。求：(1) 最小分辨角 $theta_0$；(2) 焦面上最小分辨距离 $delta y$；(3) 焦面上每毫米能分辨多少条线？

  #strong[解]：(1) $theta_0 = 1.22 lambda/D = (1.22 times 550 times 10^(-9))/(4.0 times 10^(-2)) = 1.68 times 10^(-5) "rad"$。
  (2) $delta y = f theta_0 = 7.5 times 10^(-2) times 1.68 times 10^(-5) = 1.26 times 10^(-6) "m" = 1.26 mu "m" = 1.26 times 10^(-3) "mm"$。
  (3) 每毫米线数 $n = 1/delta y = (1 "mm")/(1.26 times 10^(-3) "mm") approx 794 "mm"^(-1)$。
  #strong[讨论]：数码相机像素线度约 $4~7 mu "m"$，大于镜头的衍射分辨极限 $1.26 mu "m"$，所以一般拍照受限的是像素尺寸而非衍射；小孔成像受限则相反。
]

#example("人眼的最小分辨角与分辨距离（课件例）")[
  #strong[题目]：人眼瞳孔直径取 $D = 3.0 "mm"$，$lambda = 550 "nm"$。求：(1) 最小分辨角 $theta_0$（换算成角分）；(2) 明视距离 $25 "cm"$ 处的最小分辨距离 $delta y$；(3) $9 "m"$ 处的最小分辨距离。

  #strong[解]：(1) $theta_0 = 1.22 lambda/D = (1.22 times 550 times 10^(-9))/(3.0 times 10^(-3)) = 2.24 times 10^(-4) "rad"$；
  换成角分：$2.24 times 10^(-4) times (180/pi) times 60 approx 0.77' approx 0.8'$（即约 $0.013 degree$）。
  (2) $delta y = 250 "mm" times 2.24 times 10^(-4) = 0.056 "mm" approx 0.06 "mm"$。
  (3) $delta y = 9000 "mm" times 2.24 times 10^(-4) = 2.0 "mm"$。
  #strong[联系]：这正是肉眼看不到远处小物、但看清 $0.1 "mm"$ 量级细节的物理原因；瞳孔放大（$D$ 增大）可略提高分辨本领，但像差会限制实际效果。
]

== 光栅衍射

#defn("光栅与光栅常数")[
  由大量平行等距的透光狭缝组成的光学器件（透射光栅或反射光栅）。透光缝宽 $a$、不透明部分宽 $b$，相邻两缝对应点的距离称#hl[光栅常数] $d = a + b$，通常 $10^(-3)~10^(-2) "mm"$ 量级（每毫米数百至数千条刻线）。光栅衍射 = #hl[每条缝的单缝衍射（包络）] × #hl[各缝间子波的干涉（细亮线）]。
]

#thm("光栅衍射光强分布与光栅方程")[
  $N$ 条缝，衍射角 $theta$ 方向相邻两缝对应子波光程差 $d sin theta$、相位差 $phi = (2 pi d sin theta)/lambda$。光强
  $ I = I_0 [ (sin u)/u ]^2 [ (sin(N phi/2))/(N sin(phi/2)) ]^2, quad u = (pi a sin theta)/lambda. $
  第一因子是#strong[单缝衍射因子]（决定包络），第二因子是#strong[多缝干涉因子]（决定细亮线位置）。
  #strong[光栅方程（主极大条件）]：$phi = +-2k pi$，即
  $ d sin theta = +-k lambda quad (k = 0,1,2,dots). $
  $k$ 为光谱级次；$k = 0$ 为中央明纹（各波长重合，白光仍为白色）。相邻两主极大之间有 $N-1$ 个极小、$N-2$ 个次极大；$N$ 越大，明纹越细、越亮、越锐。
  最大级次（$sin theta <= 1$）：$k_max <= d/lambda$（取整数，且必须 $k < d/lambda$ 严格或满足 $sin theta < 1$）。
]

#thm("缺级现象、斜入射与光栅光谱")[
  + #strong[缺级]：单缝衍射暗纹条件 $a sin theta = k' lambda$（$k' = +-1,+-2,dots$）与光栅主极大 $d sin theta = k lambda$ 在同一 $theta$ 同时满足时，该主极大被单缝衍射包络压成零——缺级。缺级级次
    $ k = (d/a) k' = ((a+b)/a) k' quad (k' = +-1,+-2,dots). $
    例：$d/a = 3$ 时缺 $k = +-3, +-6, dots$。
  + #strong[斜入射]：平行光以入射角 $i$（与法线夹角）入射，总光程差 $delta = d(sin theta + sin i)$（入射光与衍射光在法线异侧取“+”，同侧取“$-$”，须按所取正方向一致）。光栅方程改为
    $ d(sin theta + sin i) = k lambda quad ("异侧"); quad d(sin theta - sin i) = k lambda quad ("同侧"). $
    斜入射时最高级次可大于正入射的 $d/lambda$（$sin i$ 提供额外光程差）。
  + #strong[光栅光谱]：复色光入射时，同一级 $k$ 中 $lambda$ 越大 $theta$ 越大（$sin theta = k lambda/d$）；高级次光谱变宽并与相邻级次重叠（$k lambda_"紫" < (k-1) lambda_"红"$ 时重叠）。
]

#example("光栅常数、波长与谱线间距（课件例 1）")[
  #strong[题目]：一光栅刻线密度为 6000 线 / cm，透镜焦距 $f = 2.0 "m"$。测得第一级谱线衍射角 $theta_1 = 20 degree$。求：(1) 光栅常数 $d$ 与光波长 $lambda$；(2) 第二级谱线到第一级谱线的距离 $Delta x$。

  #strong[解]：(1) 每厘米 6000 线 → $d = (1 "cm")/6000 = 1.667 times 10^(-3) "mm"$? 纠正量纲：$1 "cm" = 10 "mm"$，故 $d = 10 "mm"/6000 = 1.667 times 10^(-3) "mm" = 1.667 times 10^(-6) "m"$。
  由 $d sin theta_1 = 1 dot lambda$：$lambda = d sin 20 degree = 1.667 times 10^(-6) times 0.342 = 570 "nm"$（黄绿光）。
  (2) $sin theta_2 = 2 lambda/d = 2 sin 20 degree = 0.684 arrow.r theta_2 = 43.2 degree$；
  $ Delta x = f(tan theta_2 - tan theta_1) = 2.0 times (0.940 - 0.364) approx 1.15 "m"$。
  #strong[检查]：$k_max < d/lambda = 1.667 times 10^(-6)/(570 times 10^(-9)) = 2.92$，最多看到 $k = 0, +-1, +-2$ 共 5 条谱线。
]

#example("缺级与最多可见谱线数（课件例 2）")[
  #strong[题目]：波长 $lambda = 600 "nm"$ 的单色光垂直照射光栅，第二级谱线衍射角 $theta_2 = 28 degree$，且第三级谱缺级。求：(1) 光栅常数 $d$；(2) 透光缝 $a$ 的可能最小宽度；(3) 在此条件下最多能看到多少条谱线？

  #strong[解]：(1) $d sin theta_2 = 2 lambda arrow.r d = (2 lambda)/(sin 28 degree) = (2 times 600 times 10^(-6} "mm")/(0.469) = 2.56 times 10^(-3) "mm" = 2.56 mu "m"$。
  (2) 缺级 $d/a = k/k'$；$k = 3$ 缺级，$k' = 1$ 时 $d/a = 3$（$a = d/3 = 0.853 mu "m"$），$k' = 2$ 时 $d/a = 3/2$（$a = 1.71 mu "m"$）。$a$ 最小对应 $d/a$ 最大，故
  $ a_"min" = d/3 = 0.853 mu "m" quad (0.85 times 10^(-3) "mm"). $
  (3) $k_max < d/lambda = 2.56 mu "m"/0.600 mu "m" = 4.27$，取 $k_max = 4$。可见级次 $k = 0, +-1, +-2, +-3, +-4$，其中 $+-3$ 缺级，剩下 $0, +-1, +-2, +-4$ 共 #hl[7 条谱线]。
  #strong[易错]：$k_max$ 要严格取小于 $d/lambda$ 的最大整数（$sin theta <= 1$），且缺级级次是 $d/a$ 的整数倍。
]

#example("双波长谱线首次重合（课件例 4）")[
  #strong[题目]：氢灯发出 $lambda_1 = 410 "nm"$ 与 $lambda_2 = 656 "nm"$ 的光，垂直照射光栅，两光的某级谱线在衍射角 $theta = 30 degree$ 处首次重合。求光栅常数 $d$ 及两谱线的级次。

  #strong[解]：重合条件 $d sin theta = k_1 lambda_1 = k_2 lambda_2$，即 $k_1/k_2 = lambda_2/lambda_1 = 656/410 = 8/5$。首次重合取最小正整数 $k_1 = 8$，$k_2 = 5$：
  $ d sin 30 degree = 8 times 410 "nm" = 3280 "nm" arrow.r d = 6560 "nm" = 6.56 mu "m". $
  即 410 nm 的第 8 级与 656 nm 的第 5 级在 $30 degree$ 首次重合。
  #strong[方法]：双波长重合 → 写 $k_1 lambda_1 = k_2 lambda_2$ → 求最小整数比；再用 $d sin theta = k lambda$ 求 $d$。
]

#example("斜入射光栅的最高级次（课件例 3 类型）")[
  #strong[题目]：每厘米 5000 条刻线的光栅，波长 $lambda = 700 "nm"$ 的单色平行光以入射角 $i = 30 degree$ 斜入射到光栅上。求在衍射光与入射光位于光栅法线异侧时，最多能观察到第几级谱线（取整数）。

  #strong[解]：$d = 10 "mm"/5000 = 2.0 times 10^(-3) "mm" = 2.0 mu "m"$。取异侧衍射（$delta = d(sin theta + sin i) = k lambda$），$theta$ 最大取 $90 degree$：
  $ k_max <= (d(sin 90 degree + sin 30 degree))/lambda = (2.0 mu "m" times 1.5)/(0.700 mu "m") = 4.29 arrow.r k_max = 4. $
  同侧衍射 $d(sin theta - sin i) = k lambda$，$k_max <= d(1 - sin 30 degree)/lambda = 1.43$，$k_max = 1$。按题图方向取异侧时最高可见第 4 级。
  #strong[注意]：斜入射时公式的“$+$ / $-$”取决于入射光与衍射光在法线同侧还是异侧，先画图定符号，再用 $k_max < d(sin theta_max +- sin i)/lambda$。
]

#defn("X 射线衍射与布拉格公式（B 不考）")[
  X 射线波长 $0.005~10 "nm"$，与晶体原子间距同量级，晶体可作三维光栅。1912 年劳厄用晶体衍射证实 X 射线的波动性（劳厄斑）。布拉格父子给出：X 射线以掠射角 $theta$（与晶面的夹角）入射到间距 $d$ 的晶面上，相邻晶面反射光的光程差 $2 d sin theta$，相长条件
  $ 2 d sin theta = k lambda quad (k = 1,2,dots). $
  用途：已知晶体结构测 X 射线波长（X 射线光谱）；已知波长测晶面间距（晶体结构分析）。例：NaCl 主晶面间距 $2.82 times 10^(-10) "m"$，第一级强反射掠射角 $15 degree$ → $lambda = 2 d sin 15 degree = 1.46 times 10^(-10) "m"$；第二级 $theta_2 = arcsin(2 lambda/(2d)) = arcsin(0.5177) = 31.18 degree$。
]

#recap("6", [光的衍射], [自测 6.1–6.5；例 6.1–6.6], [先认图样：单缝看半波带、圆孔看爱里斑、光栅看 $d sin theta = k lambda$ 并查缺级],
[单缝暗纹 $a sin theta = k lambda$；中央宽 $2 f lambda/a$；次明纹宽 $f lambda/a$；爱里斑 $theta_1 = 1.22 lambda/D$、直径 $2.44 f lambda/D$；分辨角 $theta_0 = 1.22 lambda/D$；光栅 $d sin theta = k lambda$，$d = a+b$；缺级 $k = (d/a) k'$；$k_max < d/lambda$；斜入射 $d(sin theta +- sin i) = k lambda$],
[单缝明纹用 $(2k+1)lambda/2$ 是近似；中央明纹宽是其他明纹 2 倍；光栅题先换成米 / 毫米；缺级与最大级次同时考虑；屏上距离 $x = f tan theta approx f sin theta$ 仅小角成立],
[半波带法：偶数半波带 → 暗，$a sin theta = k lambda$；单缝光强 $I = I_0(sin u/u)^2$；光栅光强 = 单缝因子 × 多缝因子；$N$ 缝主极大条件 $d sin theta = k lambda$；瑞利判据 $theta_0 = 1.22 lambda/D$；布拉格公式 $2 d sin theta = k lambda$],
[① $a sin theta = k lambda$ 是暗纹不是明纹；② 单缝中央明纹宽度是两侧第一暗纹间距 $2 f lambda/a$；③ 光栅方程中 $d = a+b$ 不是 $a$；④ 缺级级次 $k = (d/a)k'$，$k'$ 可取 1 而不一定等于 1；⑤ 分辨本领与 $theta_0$ 互为倒数，$theta_0$ 越小分辨越高；⑥ 爱里斑用 $1.22$ 系数，单缝没有],
([单缝衍射 $a sin theta = k lambda$ 中 $k$ 的物理意义？], [单缝中央明纹宽度如何随 $a$ 与 $lambda$ 变化？], [圆孔直径 $D$ 增大，爱里斑与最小分辨角如何变化？], [光栅 $d = 2.0 mu "m"$，$lambda = 500 "nm"$，$a = 0.5 mu "m"$，哪些级次缺级？], [光栅最多可见级次如何判断？]),
[① 单缝处恰好分成 $2k$ 个半波带，相邻半波带两两相消，$theta$ 方向为暗纹。#linebreak()
② 宽度 $2 f lambda/a$：$a$ 越小、$lambda$ 越长，中央明纹越宽。#linebreak()
③ $theta_1 = 1.22 lambda/D$ 与 $theta_0$ 均随 $D$ 增大而减小，爱里斑变小、分辨本领提高。#linebreak()
④ $d/a = 4$，缺级 $k = 4, 8, dots$（即 $+-4$ 级起）。#linebreak()
⑤ 由 $k < d/lambda$ 取最大整数，再扣除缺级级次，注意正负级对称及 $k=0$ 中央明纹。]
) <end6>
