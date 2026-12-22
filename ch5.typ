#import "template.typ": *

= 第五章 光的干涉（课件第 17 章） <begin5>
#import "review.typ": start, recap
#start("5", [两束光在空间相遇，何处亮、何处暗？薄膜、劈尖、牛顿环的条纹怎样数？],
  [相干条件 → 光程 $L = n l$ 与光程差 $delta$ → 相位差 $Delta phi = 2 pi delta/lambda$ → 分波阵面（杨氏双缝）与分振幅（薄膜、劈尖、牛顿环、迈克耳孙）→ 半波损失 → 条纹间距与移动],
  [波的叠加、光速与折射率 $v = c/n$、几何光路、三角函数近似 $tan theta approx sin theta approx theta$],
  [先统一到光程差 $delta$，再查有没有半波损失，最后套明暗条件；动镜 / 增厚类题先写 $Delta delta$ 再数 $N$],
  [相干条件；$delta = d x/D$；$Delta x = D lambda/d$；薄膜 $delta = 2 n_2 e cos r + delta'$（法入射 $2 n_2 e + delta'$）；劈尖 $l = lambda/(2 n_2 theta)$；牛顿环 $r_"暗"^2 = k R lambda$；迈克耳孙 $2 Delta d = N lambda$],
  [杨氏双缝；薄膜 / 油膜；劈尖测 $theta$ 或 $n$；牛顿环测 $R$；迈克耳孙数条纹；盖薄膜后中央条纹位移],
  [光程与相位差关系 $Delta phi = 2 pi delta/lambda$；透镜无附加光程差；半波损失的判断；杨氏双缝条纹公式],
  [半波损失只在反射时发生，反射光与入射光“多走” $lambda/2$；等倾条纹是圆环、等厚条纹是直线 / 同心圆；白光干涉彩色条纹的原因])

#exam("本章重点分级（对应第 23 章基本要求 1–7 条；B 类不考时空相干性）")[
  #table(
    columns: (1.5fr, 0.6fr, 2.5fr),
    align: (left, center, left),
    stroke: 0.4pt + rgb("#C9D3E0"),
    fill: (_, y) => if y == 0 { rgb("#E8EEF6") },
    table.header([知识点], [等级], [常见考法]),
    [相干条件、光强公式、分波阵面 / 分振幅], [★★], [选择：两独立光源不相干的原因#linebreak() $I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi$],
    [光程、光程差、相位差、透镜], [★★★], [$delta = sum n_i l_i - sum n_j l_j$#linebreak() 盖薄膜后条纹移动 / 中央明纹移动#linebreak() 理想透镜无附加光程差],
    [杨氏双缝], [★★★], [$delta = d x/D$，明暗纹位置与条纹间距#linebreak() 浸入介质后 $lambda' = lambda/n$#linebreak() 洛埃镜半波损失],
    [薄膜干涉（等倾、半波损失）], [★★★], [平行膜反射 / 透射光程差 + 半波损失判断#linebreak() 油膜 / 增透膜 / 增反膜#linebreak() 等倾条纹吐级、吞级],
    [劈尖、牛顿环（等厚）], [★★★], [劈尖条纹间距 $l = lambda/(2 n_2 theta)$、测细丝直径 / 角度#linebreak() 充油后 $n$ 变化#linebreak() 牛顿环暗环 / 明环半径、测曲率半径 $R$],
    [迈克耳孙干涉仪], [★★★], [动镜移动 $Delta d = N lambda/2$#linebreak() 插入介质片条纹移动#linebreak() 等倾 / 等厚光路],
    [多光束干涉（衔接光栅）], [★★], [N 个相干点源：主极大、极小、次极大数目#linebreak() $I = I_0 [sin(N phi/2)/(N sin(phi/2))]^2$],
    [空间相干性与时间相干性], [★ #tag("B 不考")], [可见度 $V$；光源宽度 $b < lambda R/d$#linebreak() 相干长度 $L_max = lambda^2/Delta lambda$],
  )
]

#block(sticky: true, below: 4pt)[#text(fill: teal, weight: "bold")[先看]　干涉题只做三件事：① 把两束光的光程写成 $delta$；② 数清楚两反射面各有几个半波损失（只差一个才加 $lambda/2$，差两个不加）；③ 代明纹 $delta = k lambda$ 或暗纹 $delta = (2k+1)lambda/2$。]

== 光的相干性、叠加与获得相干光的方法

#defn("光波、光矢量与光强")[
  光是电磁波，能引起人眼视觉和感光作用的是电场强度 $bold(E)$，称#strong[光矢量]，其振动称光振动。光强（平均能流密度）$I prop E_0^2$；同一介质中常直接用相对光强 $I = E_0^2$。可见光波长 $400~760 "nm"$，常用单色光：He–Ne 激光 $632.8 "nm"$，钠灯 $589.3 "nm"$，汞灯 $546.1 "nm"$，氢灯 $656.3 "nm"$（$H_alpha$）。
]

#defn("光干涉的必要条件与相干光")[
  两束光在空间叠加产生稳定干涉，必须满足#hl[相干条件]：
  + #strong[频率相同]（同单色光）；
  + #strong[振动方向相同]（有平行分量，通常指光矢量在同一方向振动）；
  + #strong[相位差恒定]（不随时间随机变化）。
  满足相干条件的光称为相干光。普通光源中原子自发辐射是间断的（每次约 $10^(-10)~10^(-8) "s"$）、初相位随机的波列，两个独立光源（或同一光源不同部位）发出的光相位差瞬息万变 → #key[不相干]；而#hl[同一原子同一次跃迁发出的波列分成两束再叠加]时初相差恒定 → 相干。
]

#defn("获得相干光的两类方法")[
  + #strong[分波阵面法]：从同一波阵面上取出两部分作为子波源。例：杨氏双缝、洛埃镜、菲涅耳双面镜、菲涅耳双棱镜。
  + #strong[分振幅法]：入射光在薄膜（或分束镜）上部分反射、部分透射，把同一束光的振幅分成两份再叠加。例：薄膜干涉、劈尖、牛顿环、迈克耳孙干涉仪。
]

#thm("两束相干光叠加的光强分布")[
  两束频率相同、振动方向相同、相位差恒定的光在 $P$ 点叠加，合振幅 $E_0 = sqrt(E_1^2 + E_2^2 + 2 E_1 E_2 cos Delta phi)$，
  $ I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi. $
  当 $I_1 = I_2 = I_0$：$I = 4 I_0 cos^2((Delta phi)/2)$，
  $ Delta phi = +-2k pi quad (k = 0,1,2, dots) arrow.r I_max = 4 I_0 = (sqrt(I_1) + sqrt(I_2))^2 quad ("干涉加强 / 明纹中心"); $
  $ Delta phi = +-(2k+1) pi arrow.r I_min = 0 = (sqrt(I_1) - sqrt(I_2))^2 quad ("干涉减弱 / 暗纹中心"). $
  相位差与光程差：$Delta phi = (2 pi)/(lambda) delta$（$lambda$ 为真空波长）。于是明暗条件写成
  $ delta = +- k lambda quad ("明纹"); quad delta = +-(2k+1) lambda/2 quad ("暗纹"). $
]

== 光程、光程差与透镜

#defn("光程与光程差")[
  光在折射率 $n$ 的介质中传播几何路程 $l$，速度 $v = c/n$，波长 $lambda_n = lambda/n$，相位变化
  $ Delta phi = (2 pi)/(lambda_n) l = (2 pi)/(lambda) (n l). $
  定义#strong[光程] $L = n l$——光在介质中走 $l$ 在相位上等效于真空中走 $n l$。光程差
  $ delta = sum_i n_i l_i - sum_j n_j l_j, quad Delta phi = (2 pi)/(lambda_0) delta. $
  引入光程后，一律用#hl[真空波长] $lambda_0$ 计算相位差。插入厚 $h$、折射率 $n$ 的薄片使该光路光程增加 $(n - 1) h$。
]

#insight("理想薄透镜不产生附加光程差")[
  平行光经透镜会聚到焦平面上的一点，该点总为亮点；物点经透镜成像的像点也总是亮点。这说明从同一波阵面（或同一物点）到会聚点的各条光线光程相等，光程差为 0。因此使用透镜会聚时，透镜只改变光路方向，不附加光程差。
]

#example("杨氏双缝一缝盖薄膜后中央明纹移动（课件例 1）")[
  #strong[题目]：杨氏双缝实验中，$S_0$ 在双缝中垂线上。在 $S_1$ 后覆盖折射率 $n = 1.58$、厚度 $h = 6.64 times 10^(-4) "cm"$ 的透明薄膜后，屏上原中央明纹处变为第 7 级明纹中心。求入射光波长 $lambda$，并说明条纹间距是否变化、新中央明纹在何处。

  #strong[解]：原中央明纹处此时两路光程差（空气中 $S_0$ 到双缝等光程）：
  $ delta = -(n - 1) h = -7 lambda arrow.r lambda = (n - 1) h/7 = (0.58 times 6.64 times 10^(-6))/(7) = 5.50 times 10^(-7) "m" = 550 "nm". $
  条纹间距 $Delta x = D lambda/d$ 只由 $lambda, D, d$ 决定，#hl[不变]；新中央明纹（$delta = 0$）移到原来第 7 级明纹的位置的反方向一侧（向上或向下移 $7 Delta x$，取决于薄膜盖在哪一缝）：盖 $S_1$ 缝时该缝光程增大，零级条纹向 $S_1$ 一侧移动。
]

== 分波阵面干涉

#thm("杨氏双缝干涉")[
  双缝间距 $d$，缝到屏距离 $D$（$D >> d$），屏上坐标 $x$ 自中央 $O$ 量起。两缝到 $P$ 的几何路程差（空气中光程差）
  $ delta = r_2 - r_1 approx d sin theta approx (d x)/D. $
  明纹中心 $x = +- k (D lambda)/d$；暗纹中心 $x = +-(2k+1)(D lambda)/(2 d)$，$k = 0,1,2,dots$。条纹#hl[等间距]、明暗相间、以中央明纹为中心对称分布：
  $ Delta x = (D lambda)/d. $
  光强分布 $I = 4 I_0 cos^2((pi d x)/(lambda D))$。浸入折射率 $n$ 的介质中，$lambda' = lambda/n$，条纹间距缩小为 $Delta x/n$。
]

#example("杨氏双缝的条纹间距与级次（课件例的标准型）")[
  #strong[题目]：用 $lambda = 589 "nm"$ 的钠光做杨氏双缝实验，双缝间距 $d = 0.50 "mm"$，屏距 $D = 1.0 "m"$。求：(1) 条纹间距；(2) 第 3 级明纹到中央的距离；(3) 第 2 级暗纹位置；(4) 若将装置浸入水中（$n = 1.33$），条纹间距变为多少？

  #strong[解]：(1) $Delta x = D lambda/d = (1.0 times 589 times 10^(-9))/(0.50 times 10^(-3)) = 1.18 times 10^(-3) "m" = 1.18 "mm"$。
  (2) $x_3 = 3 Delta x = 3.53 "mm"$。
  (3) 暗纹 $x = (2k+1) Delta x/2$，第 2 级暗纹 $k=1$（$k=0$ 为第 1 级）：$x = 3 Delta x/2 = 1.76 "mm"$。
  (4) $Delta x' = Delta x/n = 1.18/1.33 = 0.884 "mm"$。
  #strong[检查]：中央明纹 $x=0$；明纹数 $k = x d/(D lambda)$ 为整数；间距与 $lambda$ 成正比、与 $d$ 成反比。
]

#defn("洛埃镜、菲涅耳双面镜与双棱镜")[
  + #strong[洛埃镜]：点（线）光源 $S$ 与平面镜 $M$ 使反射光与直射光叠加，等效于实光源 $S$ 与虚光源 $S'$（间距 $d = 2 h$，$h$ 为源到镜面距离）。反射发生在光密（镜面）上，有#hl[半波损失] $lambda/2$：
    $ delta = (d x)/D + lambda/2. $
    明纹 $x = +-(2k-1) D lambda/(2d)$（$k=1,2,dots$）；暗纹 $x = +-k D lambda/d$（$k=0,1,dots$）；#key[镜端（$x=0$）总为暗纹]，条纹间距仍为 $D lambda/d$，但只有半边视场。
  + #strong[菲涅耳双面镜]：两平面镜夹角很小（小角 $alpha$），光源 $S$ 经两镜成两个虚光源 $S_1, S_2$，间距 $d = 2 r sin alpha approx 2 r alpha$（$r$ 为源到交线距离），条纹间距 $Delta x = D lambda/d$（$D$ 为虚光源到屏距离）。
  + #strong[菲涅耳双棱镜]：两块小顶角 $A$ 的棱镜底对底拼合，折射使光偏折 $approx (n-1)A$，形成两虚光源间距 $d = 2 a (n-1) A$（$a$ 为源到棱镜距离），屏距 $D = a + b$（$b$ 棱镜到屏），$Delta x = (a+b) lambda/[2 a (n-1) A]$。三种装置都是#hl[分波阵面]，条纹间距公式统一为 $D lambda/d$，关键是把 $d$ 和 $D$ 化成等效双缝模型。
]

== 分振幅干涉（一）：薄膜干涉、等倾干涉

#thm("平行平面薄膜反射光的光程差")[
  厚度 $e$、折射率 $n_2$ 的平行膜置于折射率 $n_1$（上）与 $n_3$（下）之间，入射角 $i$，折射角 $r$。反射光 1（上表面）与 2（下表面）的#strong[传播光程差] $2 n_2 e cos r$；再考虑反射时的#strong[半波损失] $delta'$：
  $ delta = 2 n_2 e cos r + delta', quad delta' = lambda/2 quad ("两反射中恰有一次由光疏射向光密"), quad delta' = 0 quad ("两次都有或都没有半波损失"). $
  垂直入射（$i = r = 0$）：$delta = 2 n_2 e + delta'$。明纹 $delta = k lambda$；暗纹 $delta = (2k+1)lambda/2$。
  #hl[半波损失规则]：光从光疏介质射向光密介质（$n_"入射" < n_"反射面"$）并在界面反射时，反射光相位突变 $pi$，等效光程差增加 $lambda/2$；#key[折射光没有半波损失]；透射光干涉的附加光程差与反射光互补（同一薄膜若反射有 $lambda/2$ 附加，透射就没有）。
]

#example("空气–油膜–玻璃：反射与透射的相长 / 相消（课件例）")[
  #strong[题目]：白光垂直照射 $n_1 = 1.0$ 空气 / $n_2 = 1.4$ 油膜（厚 $e = 250 "nm"$）/ $n_3 = 1.5$ 玻璃 结构。求：(1) 哪些波长的可见光在反射中相长干涉？(2) 哪些波长的可见光在透射中相长干涉？(3) 欲使反射光中 $lambda = 550 "nm"$ 的光相消，油膜至少多厚？

  #strong[解]：(1) 上表面（空气→油，$1.0<1.4$）有半波损失；下表面（油→玻璃，$1.4<1.5$）也有半波损失，两次抵消，$delta' = 0$。反射相长：
  $ 2 n_2 e = k lambda arrow.r lambda = (2 times 1.4 times 250 "nm")/k = (700 "nm")/k. $
  $k=1$ 得 $lambda = 700 "nm"$（可见光红光边缘）；$k>=2$ 为 $350 "nm"$ 等紫外。故反射相长的可见光为 #hl[$lambda = 700 "nm"$]。
  (2) 透射光与反射互补：透射相长即反射相消，$2 n_2 e = (k+1/2)lambda$：
  $ lambda = (700 "nm")/(k + 1/2): quad k=0 arrow.r 1400 "nm" ("红外"), quad k=1 arrow.r 467 "nm" ("可见蓝光"), quad k=2 arrow.r 280 "nm" ("紫外"). $
  透射相长的可见光为 $lambda approx 467 "nm"$。
  (3) 反射相消：$2 n_2 e = (k+1/2)lambda arrow.r e = ((2k+1)lambda)/(4 n_2)$，取 $k=0$ 最小：
  $ e_"min" = (550)/(4 times 1.4) = 98.2 "nm". $
]

#defn("等倾干涉、增透膜与增反膜")[
  + #strong[等倾干涉]：厚度均匀的平行膜，光程差 $delta = 2 n_2 e cos r + delta'$ 只随入射角（倾角）$i$ 变化；同一倾角的光形成同一级条纹 → 用扩展光源时在透镜焦平面上形成#hl[同心圆环]，中心（$i=0$）级次最高。膜厚 $e$ 增大时，同级条纹向外扩展，中心不断“吐出”新条纹；$e$ 减小时条纹向中心“吞进”。每吐 / 吞 $N$ 条，厚度变化
    $ Delta e = N lambda/(2 n_2) quad ("垂直附近，附加光程差变化 " 2 n_2 Delta e = N lambda). $
  + #strong[增透（防反射）膜]：在玻璃（$n_3$）上镀膜 $n_2$（$n_1 < n_2 < n_3$），两反射都有半波损失，$delta' = 0$；反射相消条件 $2 n_2 e = (2k+1)lambda/2$，最小厚度 $e = lambda/(4 n_2)$；若 $n_2 = sqrt(n_1 n_3)$ 且 $e = lambda/(4 n_2)$，两反射振幅相等、反相抵消，反射率可降到接近 0。
  + #strong[增反膜]：镀 $n_2 > n_3$（如玻璃上镀高折射率材料），上表面有半波损失、下表面无，$delta' = lambda/2$；反射相长 $2 n_2 e + lambda/2 = k lambda$，最小 $e n_2 = lambda/4$（$k=1$）。多层高低折射率交替堆叠（如 $n$ 疏密交替的 ZnS / MgF₂）可把反射率提高到 99%。
]

#example("多层增反射介质膜的最小光学厚度（课件例）")[
  #strong[题目]：在玻璃（$n_4 = 1.50$）上交替镀三层膜：ZnS（$n_1 = 2.23$）、MgF₂（$n_2 = 1.38$）、ZnS（$n_3 = 2.23$），空气 $n_0 = 1.00$。为使波长 $lambda$ 的反射光各层界面反射均相长，求各层最小光学厚度 $e_i n_i$。

  #strong[解]：各层折射率疏密交替，每一层上、下界面反射条件不同（一个从光疏到光密有半波损失，一个无），故每层反射光程差 $delta_i = 2 n_i e_i + lambda/2$。相长条件 $delta_i = k lambda$，取 $k = 1$：
  $ 2 n_i e_i + lambda/2 = lambda arrow.r e_i n_i = lambda/4. $
  即各膜层最小#strong[光学厚度]（几何厚度与折射率之积）均为 $lambda/4$，对应几何厚度 $e_i = lambda/(4 n_i)$。
]

== 分振幅干涉（二）：等厚干涉——劈尖与牛顿环

#thm("劈尖干涉与条纹间距")[
  劈尖（两玻璃板间夹角 $theta$ 很小，中间介质折射率 $n_2$）垂直入射时，光程差
  $ delta = 2 n_2 e + delta'. $
  空气劈尖（$n_1 = n_3 = 1.5$ 玻璃，$n_2 = 1$ 空气）：上界面玻璃→空气无半波损失，下界面空气→玻璃有，$delta' = lambda/2$。故
  $ delta = 2 n_2 e + lambda/2: quad "暗纹" 2 n_2 e = k lambda arrow.r e_k = (k lambda)/(2 n_2) quad (k = 0,1,2,dots); $
  $ "明纹" 2 n_2 e = (2k-1) lambda/2 arrow.r e_k = ((2k-1)lambda)/(4 n_2) quad (k = 1,2,dots). $
  #hl[棱边 $e=0$ 处为暗纹（$k=0$）]。相邻两暗（或明）纹的膜厚差 $Delta e = lambda/(2 n_2)$；条纹间距（沿劈尖斜面）
  $ l = (Delta e)/(sin theta) approx (lambda)/(2 n_2 theta) quad (theta "很小，rad"). $
  所以 #hl[条纹是平行于棱边的等间距直条纹]，$theta$ 越大条纹越密；充入折射率 $n_2$ 的液体，间距变为空气时的 $1/n_2$。
]

#example("劈尖测细丝直径 / 小角度与充油测折射率（课件例）")[
  #strong[题目]：两块玻璃板一端接触、另一端垫细丝形成空气劈尖（$n_2 = 1$），用 $lambda = 633 "nm"$ 光垂直照射，测得相邻暗纹间距 $Delta l = 3.0 "mm"$。求：(1) 劈尖角 $theta$；(2) 若劈尖内充满油后测得 $Delta l' = 2.1 "mm"$，求油折射率 $n_2'$；(3) 若玻璃板长 $L = 5.0 "cm"$，细丝直径 $D$ 为多少？

  #strong[解]：(1) 由 $Delta l sin theta = lambda/(2 n_2)$，$theta$ 很小：
  $ theta approx sin theta = (lambda)/(2 n_2 Delta l) = (633 times 10^(-9))/(2 times 1 times 3.0 times 10^(-3)) = 1.055 times 10^(-4) "rad". $
  (2) 充油前后 $Delta l sin theta = lambda/(2 n_2)$ 中 $lambda$、$theta$ 不变，故 $n_2' = n_2 (Delta l)/(Delta l') = 1 times 3.0/2.1 = 1.43$。
  (3) 细丝直径 $D = L sin theta approx L theta = 5.0 times 10^(-2) times 1.055 times 10^(-4) = 5.3 times 10^(-6) "m" = 5.3 mu "m"$。
  #strong[检查]：空气劈尖 $theta$ 为 $10^(-4)$ rad 量级；$D$ 与 $L theta$ 一致。
]

#example("不均匀膜厚测 A 处膜厚（课件例）")[
  #strong[题目]：硅片（$n_3 = 2.35$）上生长一层楔形薄膜（$n_2 = 1.76$），上方为空气（$n_1 = 1.00$）。用 $lambda = 589 "nm"$ 光垂直照射，从棱边（膜厚 0）向厚处数，看到第 5 级暗纹（$k = 5$）恰好位于 A 处（棱边处为 $k=0$ 暗纹）。求 A 处膜厚 $e_A$。

  #strong[解]：上界面空气→膜（$1.00 < 1.76$）有半波损失，下界面膜→硅（$1.76 < 2.35$）也有，两次抵消，$delta' = 0$。暗纹条件
  $ delta = 2 n_2 e = (2k+1) lambda/2 arrow.r e = ((2k+1)lambda)/(4 n_2). $
  A 处 $k = 5$：$e_A = (11 lambda)/(4 n_2) = (11 times 589 "nm")/(4 times 1.76) = 920 "nm"$。
  #strong[易错]：本题两次反射都有半波损失，$delta' = 0$；若误加 $lambda/2$ 会得出 $e_A = (k lambda)/(2 n_2)$ 的错误结果。
]

#thm("牛顿环")[
  曲率半径 $R$ 的平凸透镜放在平板玻璃上，接触点周围形成厚度随半径变化的#hl[空气薄膜]，$r << R$ 时
  $ e approx r^2/(2 R). $
  空气膜（$n_2 = 1$，上界面玻璃→空气无损失、下界面空气→玻璃有损失，$delta' = lambda/2$）：
  $ delta = 2 e + lambda/2 = r^2/R + lambda/2. $
  #hl[暗环]：$delta = (2k+1)lambda/2 arrow.r r_"暗" = sqrt(k R lambda), quad k = 0,1,2,dots$（中心 $k=0$ 为暗斑）；
  #hl[明环]：$delta = k lambda arrow.r r_"明" = sqrt((2k-1) R lambda/2), quad k = 1,2,dots$。
  条纹是#strong[同心圆环]，内疏外密（$r prop sqrt(k)$）；暗环半径平方 $r_"暗"^2$ 与级次 $k$ 成正比，$r_"暗"^2$ 随 $k$ 线性增长。膜内充液体（$n$）：$r_"暗"^2 = k R lambda/n$。
]

#example("牛顿环测透镜曲率半径 R（课件例）")[
  #strong[题目]：牛顿环实验中用 $lambda = 589 "nm"$ 钠光，测得第 $k$ 级暗环半径 $r_k = 4.00 "mm"$，第 $k+5$ 级暗环半径 $r_(k+5) = 6.00 "mm"$。求 $k$ 与透镜曲率半径 $R$。

  #strong[解]：暗环 $r_k^2 = k R lambda$。两式相减消去 $k$：
  $ r_(k+5)^2 - r_k^2 = 5 R lambda arrow.r R = (r_(k+5)^2 - r_k^2)/(5 lambda) = ((6.00^2 - 4.00^2) times 10^(-6))/(5 times 589 times 10^(-9)) = (20.0 times 10^(-6))/(2.945 times 10^(-6)) approx 6.79 "m". $
  再由 $k = r_k^2/(R lambda) = (16.0 times 10^(-6))/(6.79 times 589 times 10^(-9)) approx 4.0$，取 $k = 4$。
  #strong[方法意义]：直接看圆心 $k=0$ 难以精确对准，用 $r_(k+m)^2 - r_k^2 = m R lambda$ 可消去接触点误差。
]

== 迈克耳孙干涉仪

#thm("迈克耳孙干涉仪的原理与条纹移动")[
  结构：光源 $S$、分束板（半透半反）、补偿板（与分束板同厚同材料，使两臂玻璃光程相同）、固定镜 $M_2$、可动镜 $M_1$。$M_1$ 经分束板成的虚像 $M_1'$ 与 $M_2$ 之间构成#hl[厚度可调的空气膜]：
  + $M_1'$ 与 $M_2$ 严格平行 → 等效平行膜，等倾干涉同心圆环；
  + $M_1'$ 与 $M_2$ 有小夹角 → 等效空气劈尖，等厚干涉直条纹。
  动镜平移 $Delta d$，等效空气膜厚度变化 $Delta d$，两臂光程差变化 $2 Delta d$。条纹移过 $N$ 条：
  $ 2 Delta d = N lambda arrow.r Delta d = N lambda/2. $
  据此可测光波长、微小长度；在光路中插入厚 $h$、折射率 $n$ 的透明片，光程差变化 $2(n-1)h = N lambda$。迈克耳孙–莫雷实验用该仪器寻找“以太”，得到零结果，成为狭义相对论的重要实验基础；现代 LIGO 用大型迈克耳孙干涉仪探测引力波。
]

#example("迈克耳孙干涉仪动镜移动与插入薄片")[
  #strong[题目]：用 He–Ne 激光 $lambda = 632.8 "nm"$ 照射迈克耳孙干涉仪。求：(1) 动镜 $M_1$ 移动 $Delta d = 0.100 "mm"$ 时，视场中移过多少条条纹？(2) 若视场移过 100 条条纹，动镜移动多少？(3) 若在某一臂插入 $n = 1.50$、厚 $h = 10.0 mu "m"$ 的玻璃片，条纹移过多少条？

  #strong[解]：(1) $N = 2 Delta d/lambda = (2 times 0.100 times 10^(-3))/(632.8 times 10^(-9)) approx 316$ 条。
  (2) $Delta d = N lambda/2 = 100 times 632.8 times 10^(-9)/2 = 3.16 times 10^(-5) "m" = 31.6 mu "m"$。
  (3) 光程差变化 $2(n-1)h$（光往返两次穿过薄片）：$N = 2(n-1)h/lambda = (2 times 0.50 times 10.0 times 10^(-6))/(632.8 times 10^(-9)) approx 15.8$ 条（常取整 16 条，取决于半波损失与初始位置）。
  #strong[易错]：干涉仪中光往返，任何光程变化都要乘 2；插入薄片是 $2(n-1)h$ 而不是 $(n-1)h$。
]

== 多光束干涉与相干性（衔接光栅）

#thm("N 个相干点光源的干涉（多缝干涉的数学骨架）")[
  $N$ 个间距 $d$、初相相同的相干点光源，相邻两光相位差 $phi = (2 pi d sin theta)/lambda$。各光在 $P$ 点振幅均为 $a$，旋转矢量合成得
  $ A = a (sin(N phi/2))/(sin(phi/2)), quad I = I_0 [ (sin(N phi/2))/(N sin(phi/2)) ]^2 quad (I_0 = N^2 a^2). $
  + #strong[主极大]：$phi = +-2k pi$，$I_max = N^2 a^2$，即 $d sin theta = +-k lambda$；
  + #strong[极小]：$N phi/2 = +-m pi$ 且 $m$ 不是 $N$ 的整数倍，即 $d sin theta = +-(m/N) lambda$；
  + 相邻两主极大之间有 $N-1$ 个极小、$N-2$ 个次极大；$N$ 越大，主极大越细越亮，次极大越弱。
  这一结果就是下一章#hl[光栅方程与光栅衍射光强分布]的干涉因子部分。
]

#defn("干涉条纹的可见度、空间与时间相干性（B 不考）")[
  可见度（对比度）$V = (I_max - I_min)/(I_max + I_min)$，$V = 1$ 最清晰，$V = 0$ 条纹消失。
  + #strong[空间相干性]：缝光源有一定宽度 $b$，各点独立发光形成相互错开的条纹组，非相干叠加使 $V$ 下降。双缝间距 $d$、光源到双缝距离 $R$，可见度不为零的条件 $b < lambda R/d$；$b$ 越小、$d$ 越小，空间相干性越好。
  + #strong[时间相干性]：谱线有宽度 $Delta lambda$，不同波长条纹错开。最大干涉级次 $k_m = lambda/(Delta lambda)$，相干长度 $L_max = lambda^2/(Delta lambda) = c tau$（相干时间 $tau = L_max/c$）；光程差超过 $L_max$ 条纹消失。单色性越好（$Delta lambda$ 越小），相干长度越长。
]

#recap("5", [光的干涉], [自测 5.1–5.5；例 5.1–5.6], [先写光程差 $delta$；再查半波损失个数；最后明 $k lambda$、暗 $(2k+1)lambda/2$],
[杨氏：$delta = d x/D$、$Delta x = D lambda/d$；薄膜：$delta = 2 n_2 e cos r + delta'$，正入射 $2 n_2 e + delta'$；劈尖：$l = lambda/(2 n_2 theta)$、$Delta e = lambda/(2 n_2)$；牛顿环：$r_"暗" = sqrt(k R lambda)$、$r_"明" = sqrt((2k-1)R lambda/2)$；迈克耳孙：$2 Delta d = N lambda$；增透膜 $e = lambda/(4 n_2)$（最低反射率时 $n_2 = sqrt(n_1 n_3)$）],
[半波损失：上下界面恰有一个由光疏到光密才加；油膜例两边都有损失不加；空气劈尖只下界面有损失要加；牛顿环空气膜只下界面有损失要加；盖薄膜 $(n-1)h$；迈克耳孙往返乘 2],
[$Delta phi = 2 pi delta/lambda$；$I = I_1 + I_2 + 2 sqrt(I_1 I_2) cos Delta phi$；杨氏双缝 $delta = d x/D$；透镜等光程；半波损失条件],
[① 半波损失只发生在反射（折射没有）；② 等倾条纹中心级次最高，增厚时“吐”条纹；③ 劈尖棱边暗纹 $k=0$，牛顿环中心暗斑 $k=0$；④ 牛顿环明环是 $(2k-1)$ 不是 $(2k+1)$ 从 $k=1$ 开始；⑤ 迈克耳孙动镜 $Delta d = N lambda/2$ 而不是 $N lambda$],
([相干三条件是什么？普通两个灯泡为什么不相干？], [杨氏双缝 $d = 0.2 "mm"$，$D = 1 "m"$，$lambda = 600 "nm"$，条纹间距？], [空气劈尖中 $e=0$ 处是明还是暗？为什么？], [牛顿环第 4 级暗环半径与第 1 级暗环半径之比？], [迈克耳孙动镜移动 $lambda/2$ 条纹移几条？插入厚 $h$ 折射率 $n$ 的片光程差变化多少？]),
[① 频率相同、振动方向相同、相位差恒定；独立光源相位差随机变化。#linebreak()
② $Delta x = D lambda/d = 1 times 600 times 10^(-9)/(0.2 times 10^(-3)) = 3.0 "mm"$。#linebreak()
③ 暗纹；因下界面反射有半波损失，$e=0$ 时 $delta = lambda/2$（$k=0$ 暗纹）。#linebreak()
④ $r_4/r_1 = sqrt(4/1) = 2$。#linebreak()
⑤ $Delta d = N lambda/2$，移动 $lambda/2$ 移 1 条；插片光程差变化 $2(n-1)h$。]
) <end5>
