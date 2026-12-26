// ============================================================
//  大学物理 B（下） 期末公式总复习 · 表格对照版
//  编译：typst compile 公式总复习-表格版.typ 公式总复习-表格版.pdf
// ============================================================
#set document(
  title: "大学物理 B（下） 期末公式总复习（表格对照版）",
  author: "wolllf (https://github.com/Ariestar)",
)
#set page(paper: "a4", margin: (x: 11mm, y: 10mm), numbering: none)
#set text(font: ("Times New Roman", "SimSun"), size: 8.6pt, lang: "zh", region: "cn")
#set par(justify: false, leading: 0.48em, spacing: 0.52em, first-line-indent: 0em)
#set table(inset: (x: 4pt, y: 2.8pt), stroke: 0.35pt + black)

#let br = linebreak()
#let L(body) = block(width: 100%, above: 4pt, below: 2pt)[
  #set par(justify: false, leading: 0.45em, spacing: 0.45em, first-line-indent: 0em)
  #set text(size: 8.6pt)
  #body
]
#let chap(t) = block(sticky: true, width: 100%, above: 13pt, below: 5pt)[
  #set par(leading: 0.3em, spacing: 0.3em)
  #text(size: 11.2pt)[#t]
]
#let t2(..cells) = table(
  columns: (3.0cm, 15.7cm),
  table.header(..cells.pos().slice(0, 2)),
  ..cells.pos().slice(2),
)
#let t3(..cells) = table(
  columns: (2.5cm, 8.1cm, 8.1cm),
  table.header(..cells.pos().slice(0, 3)),
  ..cells.pos().slice(3),
)

#align(center)[#text(size: 13.2pt)[大学物理 B（下）· 期末公式总复习（表格对照版）]]
#v(2pt)
#align(center)[#text(size: 8pt)[对称写法：$E <-> B$，$D <-> H$，$P <-> M$，$epsilon_0 <-> 1/mu_0$（介质 $epsilon <-> 1/mu$）]]
#v(4pt)

// ============================================================
//  第 12 章
// ============================================================
#chap("第 12 章　恒定电流与真空磁场")

#t2(
  [项目], [公式],
  [电流与电流密度], [$I=(dif q)/(dif t)$，$bold(j)=n q bold(v)_d$#br $I=integral_S bold(j) dot dif bold(S)$，均匀 $I=j S$],
  [欧姆定律与功率], [$U=I R$，$bold(j)=sigma bold(E)$，$R=rho l/S=l/(sigma S)$，$sigma=1/rho$#br $P=U I=I^2 R=U^2/R$，$Q=I^2 R t$，$p_J=bold(j) dot bold(E)=sigma E^2$],
  [电动势与守恒], [$cal(E)=integral (bold(F)_"非静电")/q dot dif bold(l)$#br $nabla dot bold(j)=-(partial rho_q)/(partial t)$（守恒），恒定 $nabla dot bold(j)=0$],
  [旋转带电体], [$I=Q/T=Q omega/(2 pi)$#br 均匀带电圆环 $Q=2 pi R lambda$，$I=lambda omega R$#br 旋转圆环 $m=1/2 Q omega R^2$，均匀圆盘 $m=1/4 Q omega R^2$],
)

#v(3pt)
#t3(
  [项目], [电（$E,D,P$）], [磁（$B,H,M$）],
  [基本场源], [点电荷 $E=q/(4 pi epsilon_0 r^2)$#br 电偶极子轴 $E=(2p)/(4 pi epsilon_0 r^3)$，中垂线 $E=p/(4 pi epsilon_0 r^3)$], [毕奥–萨伐尔 $dif B=(mu_0)/(4 pi)(I dif bold(l) times hat(bold(r)))/r^2$#br $dif B=(mu_0 I dif l sin theta)/(4 pi r^2)$，$B=integral dif B$#br 运动电荷 $B=(mu_0)/(4 pi)(q bold(v) times hat(bold(r)))/r^2$#br 磁偶极子轴 $B=(2 mu_0 m)/(4 pi r^3)$，中垂线 $B=(mu_0 m)/(4 pi r^3)$],
  [直线], [无限长线电荷 $E=lambda/(2 pi epsilon_0 r)$#br 半无限长（端点垂线）$E=lambda/(4 pi epsilon_0 r)$], [无限长直导线 $B=(mu_0 I)/(2 pi r)$#br 半无限长（垂足在端点）$B=(mu_0 I)/(4 pi r)$#br 有限长 $B=(mu_0 I)/(4 pi r)(sin theta_1+sin theta_2)$（角从垂线量）],
  [平面], [无限大带电面 $E=sigma/(2 epsilon_0)$#br 两等量异号带电板之间 $E=sigma/epsilon_0$], [无限大电流面 $B=(mu_0 K)/2$#br 两反向电流片之间 $B=mu_0 K$],
  [圆柱], [带电圆柱面：外 $E=lambda/(2 pi epsilon_0 r)$，内 $0$#br 实心带电圆柱（$rho$）：内 $E=(rho r)/(2 epsilon_0)$，外 $lambda/(2 pi epsilon_0 r)$], [载流圆柱面：外 $B=(mu_0 I)/(2 pi r)$，内 $0$#br 实心载流圆柱（$j$）：内 $B=(mu_0 I r)/(2 pi R^2)=mu_0 j r/2$，外 $(mu_0 I)/(2 pi r)$#br 偏心空腔补偿：$B_"腔内"=(mu_0 J d)/2$，$J=I/(pi(R^2-r^2))$，$d$ 轴距],
  [圆环与偶极子], [均匀带电圆环轴线 $E=(q x)/(4 pi epsilon_0(R^2+x^2)^(3/2))$#br 环心 $E=0$], [圆电流圆心 $B=(mu_0 I)/(2 R)$，半圆 $(mu_0 I)/(4 R)$，圆弧 $(mu_0 I phi)/(4 pi R)$#br 轴线 $B=(mu_0 I R^2)/(2(R^2+x^2)^(3/2))$#br 正方形框中心（边长 $a$）$B=(2 sqrt(2) mu_0 I)/(pi a)$#br 多匝线圈乘 $N$],
  [匀强场装置], [平行板电容器 $E=sigma/epsilon_0=U/d$], [长直螺线管 $B=mu_0 n I$，端面 $1/2 mu_0 n I$#br 螺绕环 $B=(mu_0 N I)/(2 pi r)$],
  [通量与环流], [电位移 $D=epsilon_0 E$#br 高斯定理 $∯_S bold(D) dot dif bold(S)=Q_f$，$nabla dot bold(D)=rho_f$], [磁场强度 $H=B/mu_0$#br 磁高斯定理 $∯_S bold(B) dot dif bold(S)=0$，$nabla dot bold(B)=0$#br 安培环路 $integral.cont_L bold(H) dot dif bold(l)=I_f$，$integral.cont_L bold(B) dot dif bold(l)=mu_0 I_"in"$],
  [力与力矩], [电场力 $F=q E$#br 电偶极子 $p=q l$，$tau=p times E$，$U=-p dot E$], [磁场力 $F=|q|v B sin theta$#br 安培力 $dif bold(F)=I dif bold(l) times bold(B)$，直导线 $F=B I l sin theta$，弯曲导线 $bold(F)=I bold(L)_(A B) times bold(B)$#br 平行直导线 $F/l=(mu_0 I_1 I_2)/(2 pi d)$#br 磁矩 $m=N I S$，$tau=m times B$，$U=-m dot B$，恒流功 $A=I Delta Phi_"外"$],
  [带电粒子运动], [电场加速 $|q|U=1/2 m v^2$#br 速度选择器 $v=E/B$#br 洛伦兹力 $bold(F)=q(bold(E)+bold(v) times bold(B))$], [圆周运动 $R=(m v_(perp))/(|q|B)$，$T=(2 pi m)/(|q|B)$，$omega=(|q|B)/m$，螺距 $h=v_(parallel) T$#br 比荷 $|q|/m=2U/(B^2 R^2)$#br 霍尔 $U_H=(I B)/(n|q|d)$，$R_H=1/(n q)$],
)
#L[
  口诀：直线有 $pi$、整圆无 $pi$、半截减半、圆弧按比例；磁场力始终不对单个运动电荷做功；以上运动公式按非相对论。
]

// ============================================================
//  第 13 章
// ============================================================
#chap("第 13 章　磁介质")

#t3(
  [项目], [电], [磁],
  [对称量], [$E$ 实际场#br $D$ 辅助场#br $P$ 介质响应#br 源 $Q_f$#br 常数 $epsilon_0$（介质 $epsilon$）], [$B$ 实际场#br $H$ 辅助场#br $M$ 介质响应#br 源 $I_f$#br 常数 $1/mu_0$（介质 $1/mu$）],
  [本构关系], [真空 $D=epsilon_0 E$#br 介质 $D=epsilon E$#br $E=(D-P)/epsilon_0=D/epsilon$], [真空 $H=B/mu_0$#br 介质 $H=B/mu$#br $B=mu_0(H+M)=mu H$],
  [介质响应], [$D=epsilon_0 E+P$，$P=D-epsilon_0 E=epsilon_0 chi_e E$#br $epsilon_r=1+chi_e$，$epsilon=epsilon_0 epsilon_r$], [$H=B/mu_0-M$，$M=B/mu_0-H=chi_m H$#br $mu_r=1+chi_m$，$mu=mu_0 mu_r$],
  [极化与磁化], [$bold(p)=q bold(l)$，$bold(P)=(sum bold(p)_i)/(Delta V)$#br $sigma_b=bold(P) dot bold(n)=P cos theta$#br $Q_b=sigma_b S$，$p_"总"=P V$], [$bold(m)=I bold(S)$，$bold(M)=(sum bold(m)_i)/(Delta V)$#br $bold(j)_s=bold(M) times bold(n)$，$j_s=M sin theta$#br $I_s=j_s l_(perp)$，$m_"总"=M V$],
  [磁化电流], [均匀极化时体束缚电荷为 $0$，面束缚电荷 $sigma_b=P cos theta$], [均匀轴向磁化圆柱 $M=j_s=I_s/l=m/(pi R^2 l)$#br 环向磁化圆筒每个柱面 $I_s=2 pi R j_s$（内外反向）#br $j_s$ 面电流密度 A/m，乘垂直电流截线长度],
)

#v(3pt)
#t2(
  [项目], [公式],
  [介质环路定理], [$integral.cont_L bold(H) dot dif bold(l)=I_f$，$integral.cont_L bold(M) dot dif bold(l)=I_s$，$integral.cont_L bold(B) dot dif bold(l)=mu_0(I_f+I_s)$#br $M=(mu_r-1)H$],
  [$H,B$ 常见模型], [无限长直线 $H=I/(2 pi r)$，$B=mu I/(2 pi r)$#br 长直螺线管 $H=n I$，$B=mu n I$#br 环形螺线管 $H=(N I)/(2 pi r)$，$B=(mu N I)/(2 pi r)$],
  [磁介质分类], [抗磁质 $chi_m<0$，$mu_r<1$#br 顺磁质 $chi_m>0$，$mu_r>1$#br 铁磁质：$chi_m$ 很大且非线性，具有磁畴、磁滞回线、剩磁、矫顽力、磁饱和、居里温度],
  [口诀], [电除磁乘，电减磁加。],
)

// ============================================================
//  第 14 章
// ============================================================
#chap("第 14 章　电磁感应")

#t2(
  [项目], [公式],
  [法拉第定律], [$Psi=N Phi_B$，$cal(E)=-(dif Psi)/(dif t)$#br 匀磁场 $cal(E)=-N(dif(B S cos theta))/(dif t)$#br 磁场变 $-N S cos theta dot(B)$，面积变 $-N B cos theta dot(S)$#br 角度变 $N B S sin theta dot(theta)$，匀速转动 $N B S omega sin omega t$],
  [感应电流与电荷], [$I=cal(E)/R$#br $|q|=(N|Delta Phi_B|)/R$（$R$ 恒定、忽略自感或首末电流相同）#br 楞次定律：感应电流磁效应阻碍原磁通变化],
  [动生电动势], [$cal(E)=integral_a^b (bold(v) times bold(B)) dot dif bold(l)$#br 平动（三者垂直）$B l v$#br 绕一端转动 $1/2 B omega l^2$，从 $r_1$ 到 $r_2$ 为 $1/2 B omega(r_2^2-r_1^2)$#br 旋转圆盘中心到边缘 $1/2 B omega R^2$，非均匀磁场用积分#br 转棒平面垂直磁场],
  [导轨综合], [$cal(E)=B l v$，$I=(B l v)/R$，$F=(B^2 l^2 v)/R$#br $P=(B^2 l^2 v^2)/R$，$v_"终"=(F R)/(B^2 l^2)$],
  [感生电场], [$integral.cont_L bold(E) dot dif bold(l)=-(dif Phi_B)/(dif t)$#br 半径 $R$ 均匀变化磁场：$E=r/2|dot(B)|$（$r<R$），$E=(R^2)/(2r)|dot(B)|$（$r>R$）#br 统一 $E dot 2 pi r=pi min(r,R)^2 |dot(B)|$],
  [自感与互感], [自感 $Psi=L I$，$L=(N Phi)/I$，电动势 $-L dot(I)$#br 互感 $Psi_(21)=M I_1$，$M=(N_2 Phi_(21))/(I_1)$，电动势 $-M dot(I)_1$#br 长直螺线管 $L=(mu N^2 S)/l=mu n^2 V$#br 同轴长螺线管 $M=(mu N_1 N_2 S_"公共")/l$#br $|M|=k sqrt(L_1 L_2)$，串联 $L=L_1+L_2+-2|M|$#br 同轴电缆 $L=(mu l)/(2 pi) ln(R_2/R_1)$],
  [单位提醒], [$M$ 互感系数单位 H，磁化强度 $M$ 单位 A/m。],
)

#v(3pt)
#t3(
  [项目], [电], [磁],
  [场能基本定义], [$Q=C U$，$C=(epsilon S)/d$#br $W_e=1/2 C U^2=Q^2/(2C)$], [$Psi=L I$，$L=(mu N^2 S)/l$#br $W_m=1/2 L I^2=Psi^2/(2L)$],
  [能量密度], [$w_e=1/2 E D=1/2 epsilon E^2=D^2/(2 epsilon)$#br 真空 $1/2 epsilon_0 E^2$], [$w_m=1/2 B H=1/2(1/mu)B^2=B^2/(2 mu)$#br 真空 $1/2(1/mu_0)B^2=B^2/(2 mu_0)$],
  [总能量与电感], [$W=integral_V w dif V$#br $C$ 结构公式见上], [$W=integral_V w dif V$#br $L=2W_m/I^2$],
  [体积微元], [柱壳 $dif V=2 pi r l dif r$#br 球壳 $dif V=4 pi r^2 dif r$], [柱壳 $dif V=2 pi r l dif r$#br 球壳 $dif V=4 pi r^2 dif r$],
)

// ============================================================
//  第 15 章
// ============================================================
#chap("第 15 章　电磁场与电磁波")

#t3(
  [形式], [电], [磁],
  [积分], [$∯_S bold(D) dot dif bold(S)=Q_f$#br $integral.cont_L bold(E) dot dif bold(l)=-dot(Phi)_B$], [$∯_S bold(B) dot dif bold(S)=0$#br $integral.cont_L bold(H) dot dif bold(l)=I_f+dot(Phi)_D$],
  [微分], [$nabla dot bold(D)=rho_f$#br $nabla times bold(E)=-partial_t bold(B)$], [$nabla dot bold(B)=0$#br $nabla times bold(H)=bold(j)_f+partial_t bold(D)$],
  [口诀], [面 $D B$，线 $E H$#br 电有荷、磁无荷#br 磁变负、电变加], [对称写法 $E<->B$，$D<->H$，$epsilon_0<->1/mu_0$],
)

#v(3pt)
#t2(
  [项目], [公式],
  [位移电流], [$bold(j)_d=(partial bold(D))/(partial t)$，$I_d=(dif Phi_D)/(dif t)$#br 均匀垂直电场 $I_d=epsilon S dot(E)$，圆形平行板电容器 $I_d=epsilon pi R^2 dot(E)$#br 充电时 $I_d=I_c=C dot(U)$#br 全电流 $I_"全"=I_c+I_d$，$nabla dot(bold(j)_c+(partial bold(D))/(partial t))=0$],
  [圆对称感生场], [磁变生电：$E=r/2|dot(B)|$（$r<R$），$E=(R^2)/(2r)|dot(B)|$（$r>R$）#br 电变生磁：$H=r/2|dot(D)|$（$r<R$），$H=(R^2)/(2r)|dot(D)|$（$r>R$）],
  [电磁波], [$u=1/sqrt(mu epsilon)$，$c=1/sqrt(mu_0 epsilon_0)$，$n=c/u=sqrt(epsilon_r mu_r)$#br 波动方程 $nabla^2 bold(E)=mu epsilon partial_t^2 bold(E)$，$bold(B)$ 同#br 平面行波 $E=E_0 cos(omega t-k x+phi)$，$B=B_0 cos(omega t-k x+phi)$#br $u=lambda nu=omega/k$，$E=u B$，$E/H=sqrt(mu/epsilon)$#br $bold(E) perp bold(B)$，$bold(E) times bold(H)$ 指向传播方向],
)

#v(3pt)
#t3(
  [项目], [电], [磁],
  [瞬时能量密度], [$w_e=1/2 epsilon_0 E^2$#br $w_e=w_m$], [$w_m=B^2/(2 mu_0)=1/2(1/mu_0)B^2$],
  [平均能量密度], [$1/4 epsilon_0 E_0^2$], [$B_0^2/(4 mu_0)$],
  [总能量密度], [$w=epsilon_0 E^2$#br $overline(w)=1/2 epsilon_0 E_0^2$], [$w=B^2/mu_0$#br $overline(w)=1/2(1/mu_0)B_0^2$],
  [能流与光强], [坡印廷 $bold(S)=bold(E) times bold(H)$#br $I=c overline(w)=1/2 E_0 H_0=1/2 epsilon_0 c E_0^2$], [$I=c overline(w)=(c B_0^2)/(2 mu_0)=1/2 c(1/mu_0)B_0^2$#br $E=c B$（真空平面波）],
  [辐射压], [全吸收 $p=I/c=1/2 epsilon_0 E_0^2$#br 全反射 $p=2I/c$#br 平均动量密度 $overline(g)=I/c^2$], [全吸收 $p=I/c=B_0^2/(2 mu_0)$#br 全反射 $p=2I/c$#br 受力 $F=P/c$ 或 $2P/c$#br 各向同性点光源 $I=P/(4 pi r^2)$],
)

// ============================================================
//  第 17 章
// ============================================================
#chap("第 17 章　光的干涉")

#t2(
  [项目], [公式],
  [光程与叠加], [$L=n l$，$Delta phi=(2 pi)/(lambda_0) delta$（$lambda_0$ 真空波长，等效光程差含反射相位修正）#br $I=I_1+I_2+2sqrt(I_1 I_2)cos Delta phi$，$I_(max,min)=(sqrt(I_1)+-sqrt(I_2))^2$#br 等光强 $I=4I_0 cos^2(Delta phi/2)$#br 加强 $delta=k lambda_0$，减弱 $delta=(k+1/2)lambda_0$],
  [杨氏双缝], [$delta=d sin theta approx d x/D$，$Delta x=D lambda/d$#br 明 $x_k=+-k D lambda/d$，暗 $x_k=+-(k-1/2)D lambda/d$#br 两侧第 $k$ 级明距 $2k Delta x$、暗距 $(2k-1)Delta x$#br 整体浸液 $Delta x'=Delta x/n$#br 空气单缝盖厚 $e$ 透明片：$Delta L=(n-1)e$，$N=(n-1)e/lambda_0$，$x_0=D(n-1)e/d$，中央明纹向片侧移、间距不变],
  [薄膜], [$delta_0=2 n e cos r$，正入射 $2 n e$#br 光疏→光密反射有半波损失，光密→光疏无，两次抵消#br 透射与反射明暗互补#br 反射无相对半波损失：明 $2 n e cos r=k lambda_0$，暗 $(k+1/2)lambda_0$#br 有一次相对：明暗互换#br 增透膜 $e_"min"=lambda_0/(4n)$，理想单层 $n_2=sqrt(n_1 n_3)$],
  [劈尖与牛顿环], [按反射光一次相对半波损失、近正入射#br 劈尖 $e=x theta$，暗 $2 n e=k lambda_0$、明 $(k+1/2)lambda_0$，暗位 $x_k=k lambda_0/(2n theta)$#br 牛顿环 $e=r^2/(2R)$，暗/明同上，暗位 $r_k^2=k R lambda_0/n$，$D_k^2=4k R lambda_0/n$#br 劈尖 $Delta e=lambda_0/(2n)$，条纹间距 $l=lambda_0/(2n theta)$，细丝 $D_"细丝"=L theta$#br 测曲率半径 $R=n(r_(k+m)^2-r_k^2)/(m lambda_0)=n(D_(k+m)^2-D_k^2)/(4m lambda_0)$],
  [迈克耳孙], [动镜 $Delta d$：$N=2Delta d/lambda_0$#br 插玻璃片 $N=2(n-1)e/lambda_0$#br 气室 $N=2L|Delta n|/lambda_0$#br 口诀：双缝插片单程，迈克耳孙插片双程],
)

// ============================================================
//  第 18 章
// ============================================================
#chap("第 18 章　光的衍射")

#t2(
  [项目], [公式],
  [单缝], [$delta=a sin theta$，半波带 $N=2a|sin theta|/lambda$#br 暗 $a sin theta=k lambda$（$k!=0$）#br 次明 $a|sin theta| approx (k+1/2)lambda$（$k=1,2,dots$）#br 小角度暗位 $x_k=k f lambda/a$#br 中央明纹宽 $W_0=2f lambda/a$，次明宽 $W=f lambda/a$，中央角宽 $Delta theta approx 2lambda/a$#br 光强 $I=I_0((sin beta)/beta)^2$，$beta=pi a sin theta/lambda$],
  [圆孔与瑞利], [$theta_"min" approx 1.22 lambda/D$#br 爱里斑半径 $r=1.22 f lambda/D$，直径 $d=2.44 f lambda/D$#br 分辨本领 $Z=D/(1.22 lambda)$#br 最小分辨距离 $Delta y=L theta_"min"$#br 最小望远镜口径 $D_"min"=1.22 lambda/theta$],
  [光栅与缺级], [$d=a+b="总长度"/"周期数"$，主极大 $d sin theta=k lambda$#br 单缝暗 $a sin theta=m lambda$#br 缺级 $k=m d/a$，第 $k$ 级缺级最小缝宽 $a_"min"=d/k$#br 最高可见级 $|k|<d/lambda$（不含 $90 degree$）#br 总谱线 $N_"谱线"=2k_"max"+1-N_"缺级"$#br 重合 $k_1 lambda_1=k_2 lambda_2$#br 焦平面 $x=f tan theta$#br 分辨本领 $lambda/(Delta lambda)=|k|N$，角分散率 $(dif theta)/(dif lambda)=k/(d cos theta)$#br 斜入射 $d(sin theta-sin i)=k lambda$],
  [三者区分], [双缝 $d sin theta=k lambda$ → 明纹#br 单缝 $a sin theta=k lambda$（$k!=0$）→ 暗纹#br 光栅 $d sin theta=k lambda$ → 主极大，还需检查缺级],
)

// ============================================================
//  第 19 章
// ============================================================
#chap("第 19 章　光的偏振")

#t2(
  [项目], [公式],
  [马吕斯定律], [自然光过理想偏振片 $I=I_0/2$#br 线偏振 $I=I_0 cos^2 theta$#br 自然光过 $N$ 片 $I=I_0/2 product_(i=1)^(N-1) cos^2 theta_(i,i+1)$（取相邻夹角）#br 三片第一第三正交、中间与第一夹角 $alpha$：$I=I_0/8 sin^2 2alpha$，$I_"max"=I_0/8$（$alpha=45 degree$）],
  [偏振度], [自然光与线偏振混合：$P=(I_"max"-I_"min")/(I_"max"+I_"min")$#br $I_"自然"=2I_"min"$，$I_"线偏振"=I_"max"-I_"min"$，$I_"总"=I_"max"+I_"min"$],
  [布儒斯特与双折射], [$n_1 sin i=n_2 sin r$，$tan i_B=n_2/n_1$，$i_B+r=90 degree$#br 全反射临界 $sin C=n_2/n_1$（$n_1>n_2$）#br 自然光以布儒斯特角入射：反射光完全线偏振、振动垂直入射面，折射光通常部分偏振，反射光与折射光垂直#br o 光：振动垂直主平面，折射率与方向无关#br e 光：振动平行主平面，折射率通常与方向有关#br 沿光轴传播两者不发生双折射分离],
)

// ============================================================
//  第 20 章
// ============================================================
#chap("第 20 章　狭义相对论")

#t2(
  [项目], [公式],
  [洛伦兹变换], [$beta=u/c$，$gamma=1/sqrt(1-beta^2)$#br $S'$ 相对 $S$ 以 $u$ 沿 $+x$ 运动：$x'=gamma(x-u t)$，$t'=gamma(t-u x/c^2)$，$y'=y$，$z'=z$#br 逆变换 $x=gamma(x'+u t')$，$t=gamma(t'+u x'/c^2)$#br 两个事件直接换 $Delta x,Delta t$#br 时空间隔不变量（一维）：$c^2 Delta t^2-Delta x^2=c^2 Delta t'^2-Delta x'^2$],
  [时间与长度], [$Delta t=gamma Delta tau$（原时：两事件同地）#br $L=L_0/gamma=L_0 sqrt(1-u^2/c^2)$（沿运动方向、同时测两端）],
  [速度变换], [$v_x'=(v_x-u)/(1-u v_x/c^2)$，$v_x=(v_x'+u)/(1+u v_x'/c^2)$#br $v_y'=v_y/[gamma(1-u v_x/c^2)]$#br 常用 $gamma$：$v/c=0.5,0.6,0.8,sqrt(3)/2,1/sqrt(2)$ → $2/sqrt(3),5/4,5/3,2,sqrt(2)$],
  [能量与动量], [$E_0=m_0 c^2$，$E=gamma m_0 c^2$，$E_k=(gamma-1)m_0 c^2$#br $p=gamma m_0 v=E v/c^2$，$E^2=p^2 c^2+m_0^2 c^4$#br $p c=sqrt(E_k(E_k+2m_0 c^2))$，$v=c sqrt(1-E_0^2/E^2)$],
  [相对论碰撞], [$sum bold(p)_"前"=sum bold(p)_"后"$，$sum E_"前"=sum E_"后"$#br 合成粒子 $M_0 c^2=sqrt(E_"总"^2-p_"总"^2 c^2)$#br 合成后静止 $M_0=(E_1+E_2)/c^2$#br $E_k=m_0 c^2$ 时：$gamma=2$，$v=(sqrt(3)/2)c$，$p=sqrt(3)m_0 c$],
)

// ============================================================
//  第 21 章
// ============================================================
#chap("第 21 章　早期量子论")

#t2(
  [项目], [公式],
  [黑体辐射], [斯特藩–玻尔兹曼 $M=sigma T^4$，$P=sigma S T^4$，计环境 $P_"净"=sigma S(T^4-T_0^4)$#br 维恩位移 $lambda_m T=b$#br $M_1/M_2=(T_1/T_2)^4$，$lambda_(m 1)/lambda_(m 2)=T_2/T_1$#br 普朗克量子化 $epsilon_n=n h nu$#br 温度用开尔文 $T=t+273.15$],
  [光子与光电效应], [$E=h nu=h c/lambda$，$p=h/lambda=E/c$#br 每秒光子数 $N/t=P/(h nu)=P lambda/(h c)$#br 爱因斯坦方程 $h nu=W+E_(k max)=W+1/2 m_e v_"max"^2$#br 遏止电压 $e U_c=E_(k max)=h nu-W$#br 红限 $nu_0=W/h$，$lambda_0=h c/W$#br $U_c=h/e nu-W/e$，图像斜率 $k=h/e$#br 速算 $E_(k max)("eV")=1240/lambda("nm")-W("eV")$#br 增大频率→最大初动能增大，增大光强（频率固定且超红限）→饱和光电流增大，频率低于红限→普通单光子光电效应不发生],
  [康普顿效应], [$lambda_C=h/(m_e c)$#br $Delta lambda=lambda'-lambda=lambda_C(1-cos theta)=2lambda_C sin^2(theta/2)$#br 散射角 $0,60,90,180 degree$ → $0,lambda_C/2,lambda_C,2lambda_C$#br 散射光子 $E'=E/[1+E/(m_e c^2)(1-cos theta)]$#br 反冲电子动能 $E_k=E-E'=h c(1/lambda-1/lambda')$#br 动量 $p_e^2=p^2+p'^2-2p p' cos theta$],
  [玻尔氢原子], [角动量 $m_e v r=n planck$，库仑力向心力 $(m_e v^2)/r=(e^2)/(4 pi epsilon_0 r^2)$#br 氢原子 $r_n=a_0 n^2$，$v_n=(2.19 times 10^6)/n "m/s"$#br $E_k=13.6/n^2 "eV"$，$E_p=-27.2/n^2 "eV"$，$E_n=-13.6/n^2 "eV"$，$T_n prop n^3$#br $E_p=-2E_k$，$E=-E_k$#br 类氢 $r_n=a_0 n^2/Z$，$E_n=-13.6 Z^2/n^2 "eV"$#br 跃迁 $h nu=|E_i-E_f|$#br 光谱 $1/lambda=R_H Z^2(1/n_f^2-1/n_i^2)$（$n_i>n_f$）#br 大量原子从 $n$ 向下最多 $N=n(n-1)/2$ 条#br 莱曼 $n_f=1$、巴耳末 $n_f=2$、帕邢 $n_f=3$#br 能级差越大频率越大、波长越短],
)

// ============================================================
//  第 22 章
// ============================================================
#chap("第 22 章　量子力学基础")

#t2(
  [项目], [公式],
  [德布罗意物质波], [$lambda=h/p$，$E=h nu=planck omega$，$p=planck k$#br 非相对论 $lambda=h/(m v)=h/sqrt(2m E_k)$#br 静止带电粒子经电压 $U$ 加速 $lambda=h/sqrt(2m|q|U)$#br 电子速算 $lambda("nm") approx 1.227/sqrt(U("V"))$#br 相对论 $lambda=(h c)/sqrt(E_k(E_k+2m_0 c^2))$#br $E_k=m_0 c^2$ 时 $lambda=lambda_C/sqrt(3)$#br 光子 $p=E/c$、总能量 $p c$、静能 $0$#br 有质量粒子 $p=gamma m_0 v$、总能量 $sqrt(p^2c^2+m_0^2c^4)$],
  [不确定关系], [$Delta x Delta p_x >= planck/2$#br $Delta x Delta v_x >= planck/(2m)$（非相对论）#br $Delta E Delta t >~ planck/2$#br 位置不确定度越小，动量不确定度下限越大],
  [波函数与概率], [$rho(x,t)=|Psi(x,t)|^2$#br 归一化 $integral_(-oo)^(+oo)|Psi|^2 dif x=1$#br 区间概率 $P(a,b)=integral_a^b |Psi|^2 dif x$#br $⟨x⟩=integral x|Psi|^2 dif x$，$Delta x=sqrt(⟨x^2⟩-⟨x⟩^2)$#br 波函数要求单值、有限、连续、可归一化（普通束缚态）],
  [薛定谔方程], [含时 $i planck (partial Psi)/(partial t)=-(planck^2)/(2m)(partial^2 Psi)/(partial x^2)+U Psi$#br 定态 $-(planck^2)/(2m)(dif^2 psi)/(dif x^2)+U psi=E psi$#br 等价 $(dif^2 psi)/(dif x^2)+(2m)/(planck^2)(E-U)psi=0$#br 定态波函数 $Psi(x,t)=psi(x)e^(-i E t/planck)$],
  [一维无限深势阱], [$0<x<a$，$psi(0)=psi(a)=0$#br $psi_n(x)=sqrt(2/a)sin((n pi x)/a)$#br $E_n=(n^2 pi^2 planck^2)/(2m a^2)=(n^2 h^2)/(8m a^2)$，$n=1,2,3,dots$#br $E_1=h^2/(8 m a^2)$，$E_n=n^2 E_1$，$k_n=n pi/a$，$lambda_n=2a/n$#br 阱内节点 $n-1$，概率峰 $n$，$⟨x⟩=a/2$#br 概率 $P=(2/a)integral_(x_1)^(x_2) sin^2((n pi x)/a)dif x=[x/a-(sin(2n pi x/a))/(2n pi)]_(x_1)^(x_2)$#br 基态 $0~a/4$ 概率 $1/4-1/(2pi)$#br 跃迁 $h nu=(h^2)/(8 m a^2)|n_2^2-n_1^2|$],
)

// ============================================================
//  易错
// ============================================================
#chap("易错 12 条")

#t2(
  [条目], [内容],
  [易错提醒], [①直导线磁场有 $pi$、圆电流中心无 $pi$#br ②$M$ 是单位体积磁矩、$j_s$ 是面电流密度 A/m#br ③电磁感应磁通角取面积法线与磁场夹角#br ④感生电场内部正比 $r$、外部反比 $r$#br ⑤双缝整数倍是明纹、单缝非零整数倍是暗纹#br ⑥薄膜干涉先判半波损失再判反射/透射#br ⑦光栅最高级次查 $90 degree$ 与缺级#br ⑧自然光过首片减半、后续用相邻夹角#br ⑨相对论碰撞守恒总能量与动量、静止质量之和可变#br ⑩氢原子能量 $prop -1/n^2$、无限深势阱能量 $prop n^2$#br ⑪波函数求概率先取模平方再积分#br ⑫光子 $E=p c$、有质量粒子 $E^2=p^2c^2+m_0^2c^4$],
)

