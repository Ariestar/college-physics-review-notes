// ============================================================
//  大学物理 B（下） 期末公式对照速记版（表格版）
//  编译：typst compile 公式总复习-表格版.typ 公式总复习-表格版.pdf
// ============================================================
#set document(
  title: "大学物理 B（下） 期末公式对照速记版",
  author: "wolllf (https://github.com/Ariestar)",
)
#set page(paper: "a4", margin: (x: 7mm, y: 6mm), numbering: none)
#set text(font: ("Times New Roman", "SimSun"), size: 8.0pt, lang: "zh", region: "cn")
#set par(justify: false, leading: 0.37em, spacing: 0.38em, first-line-indent: 0em)
#set table(inset: (x: 3.5pt, y: 1.8pt), stroke: 0.35pt + black)

#let br = linebreak()
#let T(..cells) = table(
  columns: (2.5cm, 8.55cm, 8.55cm),
  table.header(..cells.pos().slice(0, 3)),
  ..cells.pos().slice(3),
)
#let sec(t) = block(sticky: true, width: 100%, above: 6pt, below: 2.5pt)[
  #set par(leading: 0.28em, spacing: 0.28em)
  #text(size: 9.8pt)[#t]
]
#let part(t) = block(sticky: true, width: 100%, above: 8pt, below: 3pt)[
  #align(center)[#text(size: 11.4pt)[#t]]
]
#let note(body) = block(width: 100%, above: 1.6pt, below: 1pt)[
  #set par(justify: false, leading: 0.36em, spacing: 0.36em)
  #set text(size: 8.0pt)
  #body
]

#align(center)[#text(size: 12.6pt)[武汉大学《大学物理 B（下）》期末公式对照速记版]]
#v(1pt)
#align(center)[#text(size: 7.6pt)[相似公式对照 · 相反规律对照 · 同一物理过程对照]]
#v(1pt)
#align(center)[#text(size: 7.6pt)[固定对应：$E <-> B$，$D <-> H$，$P <-> M$，$epsilon_0 <-> 1/mu_0$（介质 $epsilon <-> 1/mu$）]]
#v(2pt)

#part("第一部分　电磁学（第 12～15 章）")

// ---------- 1 ----------
#sec("1. 电场与磁场基本物理量")
#T(
  [物理意义], [电], [磁],
  [自由场源], [电荷 $Q$], [电流 $I$],
  [辅助场], [$D$], [$H$],
  [实际场], [$E$], [$B$],
  [介质响应], [$P$], [$M$],
  [微观偶极矩], [$p$], [$m$],
  [束缚源], [$Q_b$], [$I_s$],
  [表面密度], [$sigma_b$], [$j_s$],
  [真空常数], [$epsilon_0$], [$1/mu_0$],
  [相对参数], [$epsilon_r$], [$mu_r$],
  [响应系数], [$chi_e$], [$chi_m$],
  [储能元件], [$C$], [$L$],
)

// ---------- 2 ----------
#sec("2. 电介质与磁介质")
#T(
  [物理意义], [电], [磁],
  [真空场], [$E=D/epsilon_0$], [$B=mu_0 H$],
  [介质场], [$E=D/epsilon$], [$B=mu H$],
  [基本定义], [$E=(D-P)/epsilon_0$], [$B=mu_0(H+M)$],
  [反求辅助场], [$D=epsilon_0 E+P$], [$H=B/mu_0-M$],
  [反求介质响应], [$P=D-epsilon_0 E$], [$M=B/mu_0-H$],
  [线性响应], [$P=epsilon_0 chi_e E$], [$M=chi_m H$],
  [相对参数], [$epsilon_r=1+chi_e$], [$mu_r=1+chi_m$],
  [绝对参数], [$epsilon=epsilon_0 epsilon_r$], [$mu=mu_0 mu_r$],
  [快速求响应], [$P=(epsilon_r-1)/epsilon_r D$], [$M=(mu_r-1)H$],
  [计算路线], [$Q_f -> D -> E -> P$（$E=D/epsilon$）], [$I_f -> H -> B -> M$（$B=mu H$）],
)
#note[口诀：电除磁乘，电减磁加；计算路线：$Q_f -> D -> E -> P$，$I_f -> H -> B -> M$。]

// ---------- 3 ----------
#sec("3. 偶极矩、极化与磁化")
#T(
  [物理意义], [电], [磁],
  [微观偶极矩], [$p=q l$], [$m=I S$],
  [多个偶极矩], [$sum bold(p)_i$], [$sum bold(m)_i$],
  [宏观响应], [$bold(P)=(sum bold(p)_i)/(Delta V)$], [$bold(M)=(sum bold(m)_i)/(Delta V)$],
  [均匀时总偶极矩], [$p_"总"=P V$], [$m_"总"=M V$],
  [表面密度], [$sigma_b=bold(P) dot bold(n)$], [$bold(j)_s=bold(M) times bold(n)$],
  [表面密度大小], [$P cos theta$（带符号）], [$M sin theta$],
  [体密度], [$rho_b=-nabla dot bold(P)$], [$bold(j)_b=nabla times bold(M)$],
  [均匀表面总量], [$Q_b=sigma_b S$], [$I_s=j_s l_(perp)$],
  [力矩], [$p E sin theta$], [$m B sin theta$],
  [势能], [$-p E cos theta$], [$-m B cos theta$],
)
#note[口诀：小写偶极矩，大写除体积。电点磁叉，电乘面积，磁乘长度。]

#v(0.4pt)
#T(
  [单位对照], [电], [磁],
  [偶极矩], [$p: "C" dot "m"$], [$m: "A" dot "m"^2$],
  [宏观响应], [$P: "C/m"^2$], [$M: "A/m"$],
  [辅助场], [$D: "C/m"^2$], [$H: "A/m"$],
  [表面密度], [$sigma_b: "C/m"^2$], [$j_s: "A/m"$],
  [表面总量], [$Q_b: "C"$], [$I_s: "A"$],
)

#v(0.4pt)
#T(
  [两种磁化方向], [轴向磁化圆柱], [环向磁化圆筒],
  [$M$ 方向], [轴向], [环向],
  [$j_s$ 方向], [环向], [轴向],
  [侧面密度大小], [$M$], [$M$],
  [截线长度], [$l$], [$2 pi R$],
  [电流大小], [$I_s=M l$], [$I_s=2 pi R M$],
)
#note[均匀轴向磁化圆柱：$M=j_s=I_s/l=m_"总"/(pi R^2 l)$。]

// ---------- 4 ----------
#sec("4. 麦克斯韦方程组")

#note[4.1 积分形式]
#T(
  [形式], [电], [磁],
  [面积分], [$∯_S bold(D) dot dif bold(S)=Q_f$], [$∯_S bold(B) dot dif bold(S)=0$],
  [线积分], [$integral.cont_L bold(E) dot dif bold(l)=-dot(Phi)_B$], [$integral.cont_L bold(H) dot dif bold(l)=I_f+dot(Phi)_D$],
)

#v(0.4pt)
#note[4.2 微分形式]
#T(
  [形式], [电], [磁],
  [散度], [$nabla dot bold(D)=rho_f$], [$nabla dot bold(B)=0$],
  [旋度], [$nabla times bold(E)=-(partial bold(B))/(partial t)$], [$nabla times bold(H)=bold(j)_f+(partial bold(D))/(partial t)$],
)

#v(0.4pt)
#note[4.3 静态场简化]
#T(
  [形式], [电], [磁],
  [自由源], [$∯_S bold(D) dot dif bold(S)=Q_f$], [$integral.cont_L bold(H) dot dif bold(l)=I_f$],
  [束缚源], [$-∯_S bold(P) dot dif bold(S)=Q_b$], [$integral.cont_L bold(M) dot dif bold(l)=I_s$],
  [全部源], [$∯_S epsilon_0 bold(E) dot dif bold(S)=Q$], [$integral.cont_L (bold(B)/mu_0) dot dif bold(l)=I$],
)

#v(0.4pt)
#note[4.4 边界条件（无自由面电荷和自由面电流时）]
#T(
  [边界条件], [电], [磁],
  [法向连续], [$D_(1n)=D_(2n)$], [$B_(1n)=B_(2n)$],
  [切向连续], [$E_(1t)=E_(2t)$], [$H_(1t)=H_(2t)$],
)
#note[口诀：面 $D B$，线 $E H$。面管法向，线管切向。电有荷，磁无荷。磁变负，电变加。]

// ---------- 5 ----------
#sec("5. 常见电场与磁场模型")

#note[5.1 优先求辅助场]
#T(
  [几何模型], [电 $D$], [磁 $H$],
  [无限长直线], [$lambda/(2 pi r)$], [$I/(2 pi r)$],
  [无限大平面], [$sigma/2$], [$K/2$],
  [两个相反平面之间], [$sigma$], [$K$],
  [均匀圆柱内部], [$(rho r)/2$], [$(j r)/2$],
  [均匀圆柱外部], [$(rho R^2)/(2r)$], [$(j R^2)/(2r)$],
  [平行板 / 长螺线管], [$Q/S$], [$(N I)/l$],
)
#note[然后直接代：$E=D/epsilon$，$B=mu H$。]

#v(0.4pt)
#note[5.2 真空中的实际场]
#T(
  [模型], [电场 $E$], [磁场 $B$],
  [基本微元], [$(dif q)/(4 pi epsilon_0 r^2)$], [$(mu_0 I dif l sin theta)/(4 pi r^2)$],
  [无限长直线], [$lambda/(2 pi epsilon_0 r)$], [$(mu_0 I)/(2 pi r)$],
  [无限大平面], [$sigma/(2 epsilon_0)$], [$(mu_0 K)/2$],
  [均匀实心圆柱内部], [$(rho r)/(2 epsilon_0)$], [$(mu_0 I r)/(2 pi R^2)$],
  [圆环轴线], [$(q x)/(4 pi epsilon_0(R^2+x^2)^(3/2))$], [$(mu_0 I R^2)/(2(R^2+x^2)^(3/2))$],
  [圆环中心], [$0$], [$(mu_0 I)/(2 R)$],
  [平行板 / 螺线管], [$sigma/epsilon_0$], [$mu_0 n I$],
)

#v(0.4pt)
#note[5.3 特殊磁场公式对照]
#T(
  [模型], [完整], [一半],
  [直导线], [$(mu_0 I)/(2 pi r)$], [$(mu_0 I)/(4 pi r)$],
  [圆电流], [$(mu_0 I)/(2 R)$], [$(mu_0 I)/(4 R)$],
  [长螺线管], [$mu_0 n I$], [端面 $(mu_0 n I)/2$],
)
#v(0.4pt)
#T(
  [其他模型], [公式], [条件 / 说明],
  [有限长直导线], [$B=(mu_0 I)/(4 pi r)(sin theta_1+sin theta_2)$], [角从垂线量，垂足在两端之间],
  [任意圆弧圆心], [$B=(mu_0 I)/(2 R) dot phi/(2 pi)$], [$phi$ 为圆心角],
  [正方形中心], [$B=(2 sqrt(2) mu_0 I)/(pi a)$], [$a$ 为边长],
  [环形螺线管], [$B=(mu N I)/(2 pi r)$], [密绕，半径 $r$],
  [偏心空腔内部], [$B=(mu_0 J d)/2$], [$J=I/(pi(R^2-r^2))$，$d$ 为两轴距离],
)
#note[口诀：直线有 $pi$，整圆无 $pi$，半截减半，圆弧按比例。]

// ---------- 6 ----------
#sec("6. 电流、受力与运动")

#note[6.1 电流与电阻]
#T(
  [物理量], [宏观形式], [微观形式],
  [电流], [$I=(dif q)/(dif t)$], [$bold(j)=n q bold(v)_d$],
  [欧姆定律], [$U=I R$], [$bold(j)=sigma bold(E)$],
  [电阻], [$R=(rho l)/S$], [$rho=1/sigma$],
  [焦耳热功率], [$P=I^2 R$], [$p_V=bold(j) dot bold(E)$],
  [电流计算], [$I=j S$], [$I=n q v_d S$],
)
#note[$nabla dot bold(j)=-(partial rho_q)/(partial t)$；旋转带电体 $I=Q/T=(Q omega)/(2 pi)$。]

#v(0.4pt)
#note[6.2 点乘与叉乘]
#T(
  [物理量], [点乘 $cos theta$], [叉乘 $sin theta$],
  [磁通与安培力], [$Phi_B=B S cos theta$], [$F=B I l sin theta$],
  [电偶极子], [$U=-p E cos theta$], [$tau=p E sin theta$],
  [磁偶极子], [$U=-m B cos theta$], [$tau=m B sin theta$],
  [电荷], [$P=q bold(E) dot bold(v)$], [$bold(F)_B=q bold(v) times bold(B)$],
)
#note[匀强磁场任意弯曲导线：$bold(F)=I bold(L)_(A B) times bold(B)$；平行电流单位长：$F/l=(mu_0 I_1 I_2)/(2 pi d)$，同向相吸、反向相斥。]

#v(0.4pt)
#note[6.3 带电粒子运动]
#T(
  [项目], [电场加速], [磁场偏转],
  [受力], [$F=q E$], [$bold(F)=q bold(v) times bold(B)$，大小 $abs(q) v B sin theta$],
  [核心方程], [$q E=m a$，$q U=1/2 m v^2$], [$abs(q) v_(perp) B=(m v_(perp)^2)/R$],
  [能否做功], [可以], [不做功],
  [运动规律], [速率可以变化], [速率不变],
)
#note[$v=sqrt((2 abs(q) U)/m)$，$R=(m v_(perp))/(abs(q) B)$，$T=(2 pi m)/(abs(q) B)$，$omega=(abs(q) B)/m$，$h=v_(parallel) T$；以上按非相对论。]

#v(0.4pt)
#T(
  [综合模型], [公式], [条件 / 说明],
  [速度选择器], [$v=E/B$], [电场力与磁场力平衡],
  [比荷], [$abs(q)/m=(2U)/(B^2 R^2)$], [加速后进入匀强磁场],
  [霍尔电压], [$U_H=(I B)/(n abs(q) d)$], [$d$ 为厚度],
  [霍尔系数], [$R_H=1/(n q)$], [带符号],
)

// ---------- 7 ----------
#sec("7. 动生电动势与感生电动势")
#T(
  [项目], [动生电动势], [感生电动势],
  [原因], [导体运动], [磁场变化],
  [来源], [磁场力引起电荷分离], [感生电场],
  [基本公式], [$integral (bold(v) times bold(B)) dot dif bold(l)$], [$integral.cont bold(E)_"ind" dot dif bold(l)$],
  [典型大小], [$B l v$], [$N S abs((dif B)/(dif t))$],
)
#note[统一公式：$cal(E)=-(N (dif(B S cos theta)))/(dif t)$。]

#v(0.4pt)
#note[7.1 三种变化方式]
#T(
  [变化量], [几何关系], [电动势],
  [$B$ 变化], [$Phi=B S$], [$-N S dot(B)$],
  [面积变化，平动], [$S=l x$], [$B l v$（大小）],
  [面积变化，转棒], [$S=1/2 l^2 theta$], [$1/2 B omega l^2$（大小）],
  [角度变化], [$theta=omega t$], [$N B S omega sin omega t$],
)
#note[转棒一般公式：$abs(cal(E))=1/2 B omega(r_2^2-r_1^2)$。]

#v(0.4pt)
#note[7.2 滑动导体棒]
#T(
  [步骤], [基本公式], [展开结果],
  [磁通量], [$Phi=B S$], [$B l x$],
  [电动势], [$abs(cal(E))=abs(dot(Phi))$], [$B l v$],
  [电流], [$cal(E)/R$], [$(B l v)/R$],
  [安培力], [$B I l$], [$(B^2 l^2 v)/R$],
  [功率], [$F v$], [$(B^2 l^2 v^2)/R$],
  [终极速度], [$F_"外"=F_A$], [$(F_"外" R)/(B^2 l^2)$],
)
#note[通过的净电荷量大小：$abs(q)=(N abs(Delta Phi_B))/R$，要求电阻恒定、自感可忽略或首末电流相同。]

// ---------- 8 ----------
#sec("8. 感生电场与位移电流")
#T(
  [项目], [磁变生电], [电变生磁],
  [变化的量], [$B$], [$D$],
  [产生的量], [$E$], [$H$],
  [环路定理], [$integral.cont bold(E) dot dif bold(l)=-dot(Phi)_B$], [$integral.cont bold(H) dot dif bold(l)=dot(Phi)_D$],
  [内部 $r<R$], [$E=r/2 abs(dot(B))$], [$H=r/2 abs(dot(D))$],
  [外部 $r>R$], [$E=R^2/(2r) abs(dot(B))$], [$H=R^2/(2r) abs(dot(D))$],
)
#note[右列假设无传导电流穿过所选曲面，内外公式对应圆形区域内均匀变化的场。统一计算：$"场强" times 2 pi r = "通量变化率的大小"$，$S_"有效"=pi min(r,R)^2$。]
#note[位移电流：$bold(j)_d=(partial bold(D))/(partial t)$，$I_d=(dif Phi_D)/(dif t)$，$I_d=(epsilon S (dif E))/(dif t)$（均匀垂直电场），$I_d=(C (dif U))/(dif t)$（固定电容）。]

// ---------- 9 ----------
#sec("9. 电容与电感")
#T(
  [物理意义], [电容], [电感],
  [基本关系], [$Q=C U$], [$Psi=L I$],
  [定义], [$C=Q/U$], [$L=(N Phi)/I$],
  [结构], [$C=(epsilon S)/d$], [$L=(mu N^2 S)/l$],
  [动态关系], [$I=(C (dif U))/(dif t)$], [$cal(E)=-(L (dif I))/(dif t)$],
  [储能], [$1/2 C U^2$], [$1/2 L I^2$],
  [储能], [$Q^2/(2C)$], [$Psi^2/(2L)$],
  [储能], [$1/2 Q U$], [$1/2 Psi I$],
  [不能突变], [电压], [电流],
  [时间常数], [$R C$], [$L/R$],
)
#v(0.4pt)
#T(
  [项目], [自感], [互感],
  [定义], [$L=(N Phi)/I$], [$M=(N_2 Phi_(21))/I_1$],
  [典型螺线管], [$(mu N^2 S)/l$], [$(mu N_1 N_2 S_"公共")/l$],
  [电动势], [$-L dot(I)$], [$-M dot(I)_1$],
)
#note[$abs(M)=k sqrt(L_1 L_2)$，$L_"串联"=L_1+L_2+-2 abs(M)$，同轴电缆 $L=(mu l)/(2 pi) ln(R_2/R_1)$，LC 振荡 $omega=1/sqrt(L C)$、$T=2 pi sqrt(L C)$。]

// ---------- 10 ----------
#sec("10. 电场能量与磁场能量")
#T(
  [项目], [电], [磁],
  [基本形式], [$w_e=1/2 E D$], [$w_m=1/2 B H$],
  [参数在分子], [$1/2 epsilon E^2$], [$1/2 mu H^2$],
  [参数在分母], [$D^2/(2 epsilon)$], [$B^2/(2 mu)$],
  [总能量], [$integral w_e dif V$], [$integral w_m dif V$],
  [均匀场], [$w_e V$], [$w_m V$],
  [反求参数], [$C=(2 W_e)/U^2$], [$L=(2 W_m)/I^2$],
)
#note[口诀：能量一半乘积，电 $E D$，磁 $B H$。]

// ---------- 11 ----------
#sec("11. 电磁波")
#note[11.1 真空与均匀无损介质]
#T(
  [项目], [真空], [均匀无损介质],
  [波速], [$c=1/sqrt(mu_0 epsilon_0)$], [$u=1/sqrt(mu epsilon)$],
  [场强关系], [$E=c B$], [$E=u B$],
  [波阻抗], [$E/H approx 377 Omega$], [$E/H=sqrt(mu/epsilon)$],
  [折射率], [$1$], [$n=c/u=sqrt(epsilon_r mu_r)$],
  [频率波长], [$c=lambda_0 nu$], [$u=lambda nu$],
)

#v(0.4pt)
#note[11.2 真空平面行波]
#T(
  [项目], [电场形式], [磁场形式],
  [瞬时能量密度], [$1/2 epsilon_0 E^2$], [$B^2/(2 mu_0)=1/2 (1/mu_0) B^2$],
  [平均分能量密度], [$1/4 epsilon_0 E_0^2$], [$B_0^2/(4 mu_0)$],
  [平均总能量密度], [$1/2 epsilon_0 E_0^2$], [$B_0^2/(2 mu_0)$],
  [平均光强], [$1/2 epsilon_0 c E_0^2$], [$(c B_0^2)/(2 mu_0)$],
)
#note[坡印廷矢量 $bold(S)=bold(E) times bold(H)$，$I=c overline(w)=1/2 E_0 H_0$；波动方程 $nabla^2 bold(E)=1/u^2 partial_t^2 bold(E)$，$nabla^2 bold(B)=1/u^2 partial_t^2 bold(B)$。]

#v(0.4pt)
#note[11.3 吸收与反射（真空正入射）]
#T(
  [项目], [完全吸收], [完全反射],
  [光压], [$I/c$], [$(2I)/c$],
  [作用力], [$P/c$], [$(2P)/c$],
  [单光子传递动量], [$h/lambda$], [$(2h)/lambda$],
)
#note[平均动量密度 $overline(g)=I/c^2$。]

// ---------- 12 ----------
#sec("12. 干涉加强与减弱")
#note[光程 $L=n l$，$Delta phi=(2 pi delta)/lambda_0$。]
#T(
  [项目], [加强], [减弱],
  [相位差], [$2k pi$], [$(2k+1)pi$],
  [等效光程差], [$k lambda_0$], [$(k+1/2)lambda_0$],
  [光强], [$(sqrt(I_1)+sqrt(I_2))^2$], [$(sqrt(I_1)-sqrt(I_2))^2$],
  [等光强], [$4I_0$], [$0$],
)
#note[总光强 $I=I_1+I_2+2sqrt(I_1 I_2)cos Delta phi$，等光强 $I=4I_0 cos^2((Delta phi)/2)$。]

// ---------- 13 ----------
#sec("13. 双缝、单缝、光栅")
#T(
  [项目], [杨氏双缝], [单缝衍射],
  [参数], [缝间距 $d$], [缝宽 $a$],
  [光程差], [$d sin theta$], [$a sin theta$],
  [整数倍波长], [明纹], [暗纹，$k!=0$],
  [半整数倍波长], [暗纹], [近似次明纹],
  [基本间距], [$(D lambda)/d$], [$(f lambda)/a$],
  [中央宽度], [$(D lambda)/d$], [$(2 f lambda)/a$],
)

#v(0.4pt)
#note[13.1 双缝干涉]
#T(
  [项目], [明纹], [暗纹],
  [条件], [$d sin theta=k lambda$], [$d sin theta=(k-1/2)lambda$],
  [第 $k$ 条位置大小], [$(k(D lambda))/d$], [$((k-1/2)(D lambda))/d$],
  [两侧第 $k$ 条距离], [$(2k(D lambda))/d$], [$((2k-1)(D lambda))/d$],
)
#note[$Delta x=(D lambda)/d$。]

#v(0.4pt)
#note[13.2 单缝衍射]
#T(
  [项目], [暗纹], [次明纹（近似）],
  [条件], [$a sin theta=k lambda$], [$a sin theta approx (k+1/2)lambda$],
  [半波带数], [$2k$], [$2k+1$],
)
#note[$N_"半波带"=(2a abs(sin theta))/lambda$，$W_0=(2 f lambda)/a$，$W=(f lambda)/a$；精确光强 $I=I_0((sin beta)/beta)^2$，$beta=(pi a sin theta)/lambda$。]

#v(0.4pt)
#note[13.3 光栅衍射]
#T(
  [条件], [光栅主极大], [单缝暗纹],
  [公式], [$d sin theta=k lambda$], [$a sin theta=m lambda$],
  [关系], [$d=a+b$], [两条件同时成立就缺级],
)
#note[$k_"缺级"=(m d)/a$，$a_"min"=d/k_"缺级"$。]

#v(0.4pt)
#T(
  [问题], [公式], [说明],
  [最大级次，不取 $90 degree$], [$abs(k)<d/lambda$], [取满足条件的整数],
  [谱线总数], [$2k_"max"+1-N_"缺级"$], [$k_"max"$ 为最高级],
  [谱线重合], [$k_1 lambda_1=k_2 lambda_2$], [不同波长同级重叠],
  [屏幕位置], [$x=f tan theta$], [焦平面],
  [分辨本领], [$lambda/(Delta lambda)=abs(k) N$], [$N$ 为总缝数],
  [角分散率], [$(dif theta)/(dif lambda)=k/(d cos theta)$], [角色散],
  [斜入射], [$d(sin theta-sin i)=k lambda$], [有符号传播角],
)

// ---------- 14 ----------
#sec("14. 薄膜干涉与半波损失")
#note[$delta_"传播"=2 n e cos r$，垂直入射 $delta_"传播"=2 n e$。]
#T(
  [反射界面], [相位改变], [等效附加光程],
  [光疏到光密], [$pi$], [$lambda_0/2$],
  [光密到光疏], [$0$], [$0$],
)
#note[适用于普通透明介质近正入射。记 $L=2 n e cos r$：]
#T(
  [半波损失情况], [明纹], [暗纹],
  [$0$ 次或 $2$ 次], [$L=k lambda_0$], [$L=(k+1/2)lambda_0$],
  [$1$ 次], [$L=(k+1/2)lambda_0$], [$L=k lambda_0$],
)
#note[一次半波损失，明暗互换；透射与反射再互换。常见增透膜 $e_"min"=lambda_0/(4n)$，理想零反射条件 $n_2=sqrt(n_1 n_3)$。]

// ---------- 15 ----------
#sec("15. 劈尖与牛顿环")
#note[针对一次相对半波损失的近正入射反射光。]
#T(
  [项目], [劈尖], [牛顿环],
  [几何关系], [$e=x theta$], [$e=r^2/(2R)$],
  [暗纹], [$2 n e=k lambda_0$], [$2 n e=k lambda_0$],
  [明纹], [$2 n e=(k+1/2)lambda_0$], [同左],
  [暗纹位置], [$x_k=(k lambda_0)/(2n theta)$], [$r_k^2=(k R lambda_0)/n$],
  [等间距量], [$x$], [$r^2$],
  [条纹特点], [等间距直线], [外密内疏圆环],
)
#note[劈尖 $l=lambda_0/(2n theta)$，$Delta e=lambda_0/(2n)$，$D_"细丝"=L theta$；牛顿环 $r_k^2=(k R lambda_0)/n$，$D_k^2=(4k R lambda_0)/n$，$R=(n(D_(k+m)^2-D_k^2))/(4m lambda_0)$。]

// ---------- 16 ----------
#sec("16. 插入薄片与条纹移动")
#T(
  [项目], [杨氏双缝], [迈克耳孙],
  [经过次数], [一次], [两次],
  [附加光程], [$(n-1)e$], [$2(n-1)e$],
  [移动条数], [$((n-1)e)/lambda_0$], [$(2(n-1)e)/lambda_0$],
)
#note[双缝 $x_0=(D(n-1)e)/d$，向覆盖薄片的一侧移动；迈克耳孙动镜 $N=(2 Delta d)/lambda_0$，气室 $N=(2L abs(Delta n))/lambda_0$。]

// ---------- 17 ----------
#sec("17. 单缝衍射与圆孔衍射")
#T(
  [项目], [单缝], [圆孔],
  [参数], [缝宽 $a$], [孔径 $D$],
  [第一暗纹角度（小角度）], [$lambda/a$], [$(1.22 lambda)/D$],
  [中央半宽或半径], [$(f lambda)/a$], [$(1.22 (f lambda))/D$],
  [中央全宽或直径], [$(2 f lambda)/a$], [$(2.44 (f lambda))/D$],
)
#note[瑞利判据 $theta_"min"=(1.22 lambda)/D$，$Delta y_"min"=L theta_"min"$，$D_"min"=(1.22 lambda)/theta$。]

// ---------- 18 ----------
#sec("18. 光的偏振")
#note[18.1 自然光与线偏振光]
#T(
  [项目], [自然光], [线偏振光],
  [通过偏振片], [$I_0/2$], [$I_0 cos^2 theta$],
  [旋转检偏片], [光强不变], [周期变化],
  [偏振度], [$0$], [$1$],
)
#note[多块偏振片 $I=I_0/2 product_i cos^2 theta_i$（自然光入射，取相邻两片夹角）；三块偏振片首尾正交 $I=(I_0/8)sin^2 2alpha$，$I_"max"=I_0/8$。]

#v(0.4pt)
#note[18.2 混合光]
#T(
  [项目], [公式], [说明],
  [总光强], [$I_"max"+I_"min"$], [旋转检偏片测得],
  [自然光成分], [$2I_"min"$], [自然光对半通过],
  [线偏振成分], [$I_"max"-I_"min"$], [马吕斯定律],
  [偏振度], [$(I_"max"-I_"min")/(I_"max"+I_"min")$], [介于 $0$ 与 $1$],
)

#v(0.4pt)
#note[18.3 布儒斯特角与临界角]
#T(
  [项目], [布儒斯特角], [全反射临界角],
  [公式], [$tan i_B=n_2/n_1$], [$sin C=n_2/n_1$],
  [条件], [普通透明介质], [$n_1>n_2$],
  [特殊关系], [$i_B+r=90 degree$], [$r=90 degree$],
)
#note[折射定律 $n_1 sin i=n_2 sin r$。]
#T(
  [双折射], [o 光], [e 光],
  [振动方向], [垂直主平面], [平行主平面],
  [折射率], [与方向无关], [一般与方向有关],
)
#note[正晶体 $n_e>n_o$，负晶体 $n_e<n_o$。]

// ---------- 第三部分 ----------
#part("第三部分　狭义相对论（第 20 章）")

// ---------- 19 ----------
#sec("19. 正变换与逆变换")
#note[$beta=u/c$，$gamma=1/sqrt(1-beta^2)$；设 $S'$ 相对 $S$ 沿正方向运动。]
#T(
  [物理量], [正变换], [逆变换],
  [位置], [$x'=gamma(x-u t)$], [$x=gamma(x'+u t')$],
  [时间], [$t'=gamma(t-(u x)/c^2)$], [$t=gamma(t'+(u x')/c^2)$],
  [速度], [$v'=(v-u)/(1-(u v)/c^2)$], [$v=(v'+u)/(1+(u v')/c^2)$],
)
#note[口诀：正变换减，逆变换加。时空间隔 $c^2 Delta t^2-Delta x^2=c^2 Delta t'^2-Delta x'^2$。]

// ---------- 20 ----------
#sec("20. 时间膨胀与长度收缩")
#T(
  [项目], [时间], [长度],
  [固有量], [原时 $Delta tau$], [原长 $L_0$],
  [变化], [变长], [变短],
  [公式], [$Delta t=gamma Delta tau$], [$L=L_0/gamma$],
  [条件], [原时系中同地点], [测量系中同时测两端],
)
#note[时间乘 $gamma$，长度除 $gamma$。]
#T(
  [$v/c$], [$sqrt(1-v^2/c^2)$], [$gamma$],
  [$0.6$], [$0.8$], [$1.25$],
  [$0.8$], [$0.6$], [$5/3$],
  [$1/sqrt(2)$], [$1/sqrt(2)$], [$sqrt(2)$],
  [$sqrt(3)/2$], [$0.5$], [$2$],
)

// ---------- 21 ----------
#sec("21. 经典力学与相对论动力学")
#T(
  [项目], [经典], [相对论],
  [动量], [$m v$], [$gamma m_0 v$],
  [动能], [$1/2 m v^2$], [$(gamma-1)m_0 c^2$],
  [静能], [—], [$m_0 c^2$],
  [总能量], [—], [$gamma m_0 c^2$],
  [动量与动能], [$sqrt(2m E_k)$], [$sqrt(E_k(E_k+2m_0 c^2))/c$],
)
#note[三条核心关系：$E=E_k+E_0$，$E^2=p^2c^2+E_0^2$，$v=(p c^2)/E$。]
#note[相对论碰撞：$sum bold(p)_"前"=sum bold(p)_"后"$，$sum E_"前"=sum E_"后"$；合成后静止 $M_0=(E_1+E_2)/c^2$。]
#note[动能等于静能时：$E=2m_0 c^2$，$gamma=2$，$v=(sqrt(3)/2)c$，$p=sqrt(3)m_0 c$，$lambda=lambda_C/sqrt(3)$。]

// ---------- 第四部分 ----------
#part("第四部分　近代物理（第 21～22 章）")

// ---------- 22 ----------
#sec("22. 黑体辐射两大定律")
#T(
  [项目], [斯特藩定律], [维恩定律],
  [研究对象], [总辐射能力], [峰值波长],
  [公式], [$M=sigma T^4$], [$lambda_m T=b$],
  [温度升高], [辐射增强], [波长缩短],
  [比值], [$M_1/M_2=(T_1/T_2)^4$], [$lambda_1/lambda_2=T_2/T_1$],
)
#note[$P=sigma S T^4$，$P_"净"=sigma S(T^4-T_0^4)$，普朗克能量量子化 $epsilon_n=n h nu$。]

// ---------- 23 ----------
#sec("23. 光子与实物粒子")
#T(
  [项目], [光子], [有质量粒子],
  [静止质量], [$0$], [$m_0$],
  [速度], [$c$（真空）], [$v<c$],
  [波长], [$h/p$], [$h/p$],
  [动量], [$E/c$], [$gamma m_0 v$],
  [总能量], [$p c$], [$sqrt(p^2c^2+m_0^2c^4)$],
  [波动关系], [$E=h nu$], [$E=h nu$],
)
#note[统一关系 $E=h nu=planck omega$，$p=h/lambda=planck k$；光子 $E=(h c)/lambda$，$E("eV")=1240/lambda("nm")$；单位时间光子数 $N/t=P/(h nu)=(P lambda)/(h c)$。]

// ---------- 24 ----------
#sec("24. 光电效应与康普顿效应")
#T(
  [项目], [光电效应], [康普顿效应],
  [过程], [吸收光子], [散射光子],
  [光子结果], [消失], [波长改变],
  [电子获得], [最大动能 $h nu-W$], [反冲动能 $h nu-h nu'$],
  [核心公式], [$h nu=W+E_(k max)$], [$Delta lambda=lambda_C(1-cos theta)$],
)
#note[光电效应：$h nu=W+1/2 m v_"max"^2$，$e U_c=h nu-W$，$nu_0=W/h$，$lambda_0=(h c)/W$，$U_c=h/e nu-W/e$。]
#T(
  [改变条件], [主要影响], [补充],
  [增大频率], [最大初动能增大], [遏止电压增大],
  [增大光强（频率固定且超红限）], [饱和光电流增大], [遏止电压不变],
  [频率低于红限], [普通单光子光电效应不发生], [—],
)
#note[康普顿效应：$lambda_C=h/(m_e c)$，$lambda'-lambda=lambda_C(1-cos theta)$，$E'=E/[1+E/(m_e c^2)(1-cos theta)]$，$E_k=h c(1/lambda-1/lambda')$。]
#T(
  [散射角], [波长增量], [说明],
  [$0 degree$], [$0$], [无偏移],
  [$60 degree$], [$lambda_C/2$], [—],
  [$90 degree$], [$lambda_C$], [—],
  [$180 degree$], [$2 lambda_C$], [最大偏移，反向散射],
)

// ---------- 25 ----------
#sec("25. 玻尔氢原子与无限深势阱")
#T(
  [项目], [氢原子], [一维无限深势阱],
  [量子数], [$n=1,2,dots$], [$n=1,2,dots$],
  [基态能量], [$-13.6 "eV"$], [$h^2/(8m a^2)$],
  [第 $n$ 能级], [$-13.6/n^2 "eV"$], [$(n^2 h^2)/(8m a^2)$],
  [能量规律], [$-1/n^2$], [$n^2$],
  [相邻能级差], [越来越小], [越来越大],
  [动量大小], [$prop 1/n$], [$prop n$],
  [物质波波长], [$prop n$], [$prop 1/n$],
  [跃迁], [$h nu=abs(Delta E)$], [$h nu=abs(Delta E)$],
)

#v(0.4pt)
#note[25.1 氢原子]
#note[$m_e v r=n planck$，$(m_e v^2)/r=e^2/(4 pi epsilon_0 r^2)$。]
#T(
  [物理量], [公式], [说明],
  [半径], [$r_n=a_0 n^2$], [基态 $a_0$],
  [速度], [$v_n=v_1/n$], [—],
  [周期], [$T_n=T_1 n^3$], [—],
  [动能], [$13.6/n^2 "eV"$], [$E_p=-2E_k$],
  [势能], [$-27.2/n^2 "eV"$], [$E=-E_k$],
  [总能量], [$-13.6/n^2 "eV"$], [—],
)
#note[类氢离子 $r_n=(a_0 n^2)/Z$，$E_n=-(13.6 Z^2)/n^2 "eV"$；光谱 $1/lambda=R_H Z^2(1/n_f^2-1/n_i^2)$（$n_i>n_f$）；大量原子从第 $n$ 能级向下跃迁最多 $N=(n(n-1))/2$ 条。]
#T(
  [光谱], [终态], [区域],
  [莱曼系], [$1$], [紫外],
  [巴耳末系], [$2$], [可见及近紫外],
  [帕邢系], [$3$], [红外],
)

// ---------- 26 ----------
#sec("26. 德布罗意波长")
#T(
  [已知量], [非相对论], [相对论],
  [速度], [$lambda=h/(m v)$], [$lambda=h/(gamma m_0 v)$],
  [动能], [$lambda=h/sqrt(2m E_k)$], [$lambda=(h c)/sqrt(E_k(E_k+2m_0 c^2))$],
  [加速电压], [$lambda=h/sqrt(2m abs(q) U)$], [$lambda=(h c)/sqrt(abs(q) U (abs(q) U+2m_0 c^2))$],
)
#note[电子低速快速计算 $lambda("nm")=1.227/sqrt(U("V"))$；$lambda_C=h/(m_e c)$，$lambda_"dB"=h/p$。]

// ---------- 27 ----------
#sec("27. 不确定关系与波函数")
#T(
  [物理量], [公式], [说明],
  [位置与动量], [$Delta x Delta p_x >= planck/2$], [海森堡不确定关系],
  [位置与速度（低速）], [$Delta x Delta v_x >= planck/(2m)$], [非相对论],
  [能量与时间估算], [$Delta E Delta t >~ planck/2$], [常用估算],
  [概率密度], [$rho=abs(Psi)^2$], [Born 统计解释],
  [归一化], [$integral_(-oo)^(+oo) abs(Psi)^2 dif x=1$], [全空间概率为 $1$],
  [区间概率], [$P(a,b)=integral_a^b abs(Psi)^2 dif x$], [—],
  [位置平均值], [$⟨x⟩=integral x abs(Psi)^2 dif x$], [—],
  [标准差], [$Delta x=sqrt(⟨x^2⟩-⟨x⟩^2)$], [—],
)

// ---------- 28 ----------
#sec("28. 薛定谔方程与一维无限深势阱")
#note[含时方程 $(i planck (partial Psi))/(partial t)=-(planck^2)/(2m)(partial^2 Psi)/(partial x^2)+U Psi$；定态方程 $(dif^2 psi)/(dif x^2)+(2m)/(planck^2)(E-U)psi=0$；定态波函数 $Psi(x,t)=psi(x)e^(-(i E t)/planck)$。]
#T(
  [物理量], [公式], [说明],
  [边界条件], [$psi(0)=psi(a)=0$], [阱外 $psi=0$],
  [波函数], [$psi_n=sqrt(2/a) sin((n pi x)/a)$], [$0<x<a$],
  [概率密度], [$2/a sin^2((n pi x)/a)$], [—],
  [波长], [$lambda_n=(2a)/n$], [—],
  [波数], [$k_n=(n pi)/a$], [—],
  [能量], [$E_n=(n^2 h^2)/(8m a^2)$], [$n=1,2,dots$],
  [阱内节点数], [$n-1$], [—],
  [概率峰数], [$n$], [—],
  [平均位置], [$a/2$], [对称性],
)
#note[概率万能积分公式：$P(x_1,x_2)=[x/a-1/(2n pi) sin((2n pi x)/a)]_(x_1)^(x_2)$。]
#T(
  [区域], [概率], [说明],
  [$0~a/2$], [$1/2$], [对称],
  [$0~a/4$], [$1/4-1/(2pi)$], [基态常见结果],
  [$a/4~(3a)/4$], [$1/2+1/pi$], [—],
  [$0~a$], [$1$], [归一化],
)

// ---------- 最后 ----------
#part("最后：考场最容易混淆的 21 组公式")
#note[遮住右侧，检查自己能不能复述出来。]
#T(
  [考点], [情况一], [情况二],
  [介质], [$E=D/epsilon$], [$B=mu H$],
  [响应], [$P=D-epsilon_0 E$], [$M=B/mu_0-H$],
  [偶极矩], [$p=q l$], [$m=I S$],
  [表面密度], [$bold(P) dot bold(n)$], [$bold(M) times bold(n)$],
  [总量], [$Q_b=sigma_b S$], [$I_s=j_s l_(perp)$],
  [直线与圆], [$(mu_0 I)/(2 pi r)$], [$(mu_0 I)/(2R)$],
  [圆柱内外], [内部 $prop r$], [外部 $prop 1/r$],
  [平动与转动], [$B l v$], [$1/2 B omega l^2$],
  [储能], [$1/2 C U^2$], [$1/2 L I^2$],
  [能量密度], [$(E D)/2$], [$(B H)/2$],
  [光压], [吸收 $I/c$], [反射 $(2I)/c$],
  [插入薄片], [双缝 $(n-1)e$], [迈克耳孙 $2(n-1)e$],
  [整数倍波长], [双缝明纹], [单缝暗纹],
  [衍射中央宽度], [单缝 $(2 f lambda)/a$], [圆孔 $(2.44 f lambda)/D$],
  [等厚干涉], [劈尖 $x prop k$], [牛顿环 $r^2 prop k$],
  [偏振], [自然光减半], [线偏振乘 $cos^2 theta$],
  [特殊角], [起偏角用 $tan$], [临界角用 $sin$],
  [相对论], [时间乘 $gamma$], [长度除 $gamma$],
  [光与物质], [光子 $E=p c$], [粒子 $E^2=p^2c^2+E_0^2$],
  [波长], [康普顿 $h/(m c)$], [德布罗意 $h/p$],
  [量子能级], [氢原子 $-1/n^2$], [势阱 $n^2$],
)

#v(2pt)
#sec("最后十五句口诀")
+ 电除磁乘，电减磁加。
+ 面 $D B$，线 $E H$，磁变负，电变加。
+ 小写偶极矩，大写除体积，电点磁叉。
+ 直线有 $pi$，整圆无 $pi$，半截减半。
+ 均匀圆柱内正比，外反比。
+ 磁通用余弦，磁力用正弦。
+ 平动扫矩形，转动扫扇形。
+ 储能半乘积，电 $E D$，磁 $B H$。
+ 光强能量乘光速，光压光强除光速。
+ 双缝整数明，单缝整数暗，光栅还要查缺级。
+ 半波损失奇数次，明暗条件互换。
+ 劈尖厚度一次方，牛顿半径平方。
+ 时间乘，长度除，碰撞守恒总能量和动量。
+ 氢原子负反平方，势阱正平方。
+ 概率模平方再积分，归一化全空间等于一。

