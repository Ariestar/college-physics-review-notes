// ============================================================
//  大学物理 B（下） 期末公式总复习 · 一页纸高密度版
//  编译：typst compile 公式总复习.typ 公式总复习.pdf
// ============================================================
#set document(
  title: "大学物理 B（下） 期末公式总复习（一页纸）",
  author: "wolllf (https://github.com/Ariestar)",
)
#set page(paper: "a4", margin: (x: 4.2mm, y: 3.4mm), numbering: none)
#set text(font: ("Times New Roman", "SimSun"), size: 8.15pt, lang: "zh", region: "cn")

#let sec(t, st: "") = block(
  width: 100%, above: 2.6pt, below: 1.4pt,
)[
  #set par(leading: 0.28em, spacing: 0.28em)
  #text(size: 8.75pt)[#t]
]

#let L(body) = block(width: 100%, above: 0.65pt, below: 0.65pt)[
  #set par(justify: false, leading: 0.32em, spacing: 0.32em, first-line-indent: 0em)
  #set text(size: 7.98pt)
  #body
]

#let lab(t) = t

#page[
  #grid(columns: (1fr, 1fr, 1fr), column-gutter: 4.2pt, [
    // ================= 第一栏 =================
    #sec("第 12 章　恒定电流与真空磁场")
    #L[
      #lab[电流与欧姆] $I=(dif q)/(dif t)$，$bold(j)=n q bold(v)_d$，$I=integral_S bold(j) dot dif bold(S)$，$I=j S$；$U=I R$，$bold(j)=sigma bold(E)$，$R=(rho l)/S=l/(sigma S)$，$sigma=1/rho$；$P=U I=I^2 R=U^2/R$，$Q=I^2 R t$，$p_J=bold(j) dot bold(E)=sigma E^2$；$cal(E)=integral ((bold(F)_"非静电")/q) dot dif bold(l)$。
    ]
    #L[
      #lab[守恒与旋转带电] $nabla dot bold(j)=-(partial rho_q)/(partial t)$（守恒），恒定 $nabla dot bold(j)=0$；旋转带电体 $I=Q/T=(Q omega)/(2 pi)$；均匀带电圆环 $Q=2 pi R lambda$，$I=lambda omega R$；旋转带电圆环磁矩 $m=1/2 Q omega R^2$，均匀带电圆盘 $m=1/4 Q omega R^2$。
    ]
    #L[
      #lab[毕奥–萨伐尔] $dif bold(B)=(mu_0)/(4 pi)(I dif bold(l) times hat(bold(r)))/r^2$，$dif B=(mu_0 I dif l sin theta)/(4 pi r^2)$，$bold(B)=integral dif bold(B)$；低速运动电荷 $bold(B)=(mu_0)/(4 pi)(q bold(v) times hat(bold(r)))/r^2$。电↔磁对照：点电荷 $E=q/(4 pi epsilon_0 r^2)$；电偶极子轴/中垂线 $E=(2p)/(4 pi epsilon_0 r^3)$、$p/(4 pi epsilon_0 r^3)$ ↔ 磁偶极子 $B=(2 mu_0 m)/(4 pi r^3)$、$(mu_0 m)/(4 pi r^3)$。
    ]
    #L[
      #lab[常见磁场] 无限长直导线 $(mu_0 I)/(2 pi r)$；半无限长（垂足端点）$(mu_0 I)/(4 pi r)$；有限长 $(mu_0 I)/(4 pi r)(sin theta_1+sin theta_2)$（角从垂线量）；圆电流圆心 $(mu_0 I)/(2 R)$；半圆 $(mu_0 I)/(4 R)$；圆弧 $(mu_0 I phi)/(4 pi R)$；圆电流轴线 $(mu_0 I R^2)/(2(R^2+x^2)^(3/2))$；正方形框中心（边长 $a$）$(2 sqrt(2) mu_0 I)/(pi a)$；长螺线管 $mu_0 n I$，端面 $1/2 mu_0 n I$；螺绕环 $(mu_0 N I)/(2 pi r)$；无限大电流面 $(mu_0 K)/2$；多匝乘 $N$。电侧对照：线电荷 $E=lambda/(2 pi epsilon_0 r)$；带电面 $E=sigma/(2 epsilon_0)$；柱内 $E=(rho r)/(2 epsilon_0)$；平行板 $E=sigma/epsilon_0$ ↔ 螺线管 $B=mu_0 n I$；对应 $E <-> B$，$1/epsilon_0 <-> mu_0$，$lambda <-> I$、$sigma <-> K$、$rho <-> j$。
    ]
    #L[
      #lab[高斯·安培（D <-> H）] $Phi_B=integral_S bold(B) dot dif bold(S)=B S cos theta$；电 $∯_S bold(D) dot dif bold(S)=Q_f$ ｜ 磁 $∯_S bold(B) dot dif bold(S)=0$；安培 $integral.cont_L bold(H) dot dif bold(l)=I_f$，$integral.cont_L bold(B) dot dif bold(l)=mu_0 I_"in"$。载流实心圆柱：$B=(mu_0 I r)/(2 pi R^2)=(mu_0 j r)/2$（$r<R$），$B=(mu_0 I)/(2 pi r)$（$r>=R$）；电侧 $E=(rho r)/(2 epsilon_0)$、$lambda/(2 pi epsilon_0 r)$；圆柱壳 $0$（$r<R$），$(mu_0 I)/(2 pi r)$（$r>R$）；偏心空腔补偿 $B_"腔内"=(mu_0 J d)/2$，$J=I/(pi(R^2-r^2))$，$d$ 轴距。
    ]
    #L[
      #lab[安培力·磁矩] 电偶极子 $bold(p)=q bold(l)$，$bold(tau)=bold(p) times bold(E)$，$U=-bold(p) dot bold(E)$ ↔ 磁：$dif bold(F)=I dif bold(l) times bold(B)$；直导线 $F=B I l sin theta$；弯曲导线 $bold(F)=I bold(L)_(A B) times bold(B)$；平行直导线单位长 $F/l=(mu_0 I_1 I_2)/(2 pi d)$；磁矩 $bold(m)=N I S bold(n)$，$bold(tau)=bold(m) times bold(B)$，$tau=N B I S sin theta$，$U=-bold(m) dot bold(B)$；恒流外场给定磁力功 $A=I Delta Phi_"外"$（多匝用磁通链）。
    ]
    #L[
      #lab[洛伦兹力与粒子] $bold(F)=q(bold(E)+bold(v) times bold(B))$；磁场力 $F=abs(q) v B sin theta$；电场加速 $abs(q) U=1/2 m v^2$；圆周 $R=(m v_(perp))/(abs(q) B)$，周期 $T=(2 pi m)/(abs(q) B)$，角速度 $omega=(abs(q) B)/m$；螺距 $h=v_(parallel) T$；速度选择器 $v=E/B$；比荷 $abs(q)/m=(2U)/(B^2 R^2)$；霍尔电压 $U_H=(I B)/(n abs(q) d)$，霍尔系数 $R_H=1/(n q)$。以上运动公式按非相对论；磁场力不做功。
    ]
    #L[
      口诀 直线有 $pi$、整圆无 $pi$、半截减半、圆弧按比例；磁场力始终不对单个运动电荷做功。
    ]

    #sec("第 13 章　磁介质")
    #L[
      #lab[对称量] $E <-> B$，$D <-> H$，$P <-> M$，$epsilon_0 <-> 1/mu_0$（介质 $epsilon <-> 1/mu$）；真空 $D=epsilon_0 E ↔ H=B/mu_0$；介质 $D=epsilon E ↔ H=B/mu$；电：$E=(D-P)/epsilon_0=D/epsilon$，$D=epsilon_0 E+P=epsilon E$，$P=D-epsilon_0 E=epsilon_0 chi_e E$ ｜ 磁：$B=mu_0(H+M)=mu H$，$H=B/mu_0-M$，$M=B/mu_0-H=chi_m H$；$epsilon_r=1+chi_e$，$mu_r=1+chi_m$，$epsilon=epsilon_0 epsilon_r$，$mu=mu_0 mu_r$。口诀：电除磁乘，电减磁加。
    ]
    #L[
      #lab[极化↔磁化] $bold(p)=q bold(l)$ ↔ $bold(m)=I bold(S)$；$bold(P)=(sum bold(p)_i)/(Delta V)$ ↔ $bold(M)=(sum bold(m)_i)/(Delta V)$；$sigma_b=bold(P) dot bold(n)=P cos theta$ ↔ $bold(j)_s=bold(M) times bold(n)$，$j_s=M sin theta$；$Q_b=sigma_b S$ ↔ $I_s=j_s l_(perp)$；$p_"总"=P V$ ↔ $m_"总"=M V$（均匀分布）。均匀轴向磁化圆柱 $M=j_s=I_s/l=m/(pi R^2 l)$；环向磁化圆筒每个柱面 $I_s=2 pi R j_s$（内外反向）；$j_s$ 面电流密度 A/m，乘垂直电流截线长度。
    ]
    #L[
      #lab[环流·分类] 静态 $integral.cont_L bold(H) dot dif bold(l)=I_f$，$integral.cont_L bold(M) dot dif bold(l)=I_s$，$integral.cont_L bold(B) dot dif bold(l)=mu_0(I_f+I_s)$；$M=(mu_r-1)H$。$H,B$：无限长直线 $I/(2 pi r)$，$(mu I)/(2 pi r)$；长螺线管 $n I$，$mu n I$；环形螺线管 $(N I)/(2 pi r)$，$(mu N I)/(2 pi r)$。抗磁 $chi_m<0,mu_r<1$；顺磁 $chi_m>0,mu_r>1$；铁磁很大且非线性（磁畴、磁滞回线、剩磁、矫顽力、磁饱和、居里温度）。
    ]

    #sec("第 14 章　电磁感应")
    #L[
      #lab[法拉第定律] $Psi=N Phi_B$，$cal(E)=-(dif Psi)/(dif t)$；匀磁场 $cal(E)=-(N(dif(B S cos theta)))/(dif t)$：磁场变 $-N S cos theta dot(B)$，面积变 $-N B cos theta dot(S)$，角度变 $N B S sin theta dot(theta)$，匀速转动 $N B S omega sin omega t$；$I=cal(E)/R$；净电荷 $abs(q)=(N abs(Delta Phi_B))/R$（$R$ 恒定、忽略自感或首末电流相同）。楞次定律：感应电流磁效应阻碍原磁通变化。
    ]
    #L[
      #lab[动生电动势] $cal(E)=integral_a^b (bold(v) times bold(B)) dot dif bold(l)$；平动（三者垂直）$B l v$；绕一端转动 $1/2 B omega l^2$；从 $r_1$ 到 $r_2$ $1/2 B omega(r_2^2-r_1^2)$；旋转圆盘中心到边缘 $1/2 B omega R^2$；非均匀磁场用积分；转棒平面垂直磁场。导轨综合：$cal(E)=B l v$，$I=(B l v)/R$，$F=(B^2 l^2 v)/R$，$P=(B^2 l^2 v^2)/R$，$v_"终"=(F R)/(B^2 l^2)$。
    ]
    #L[
      #lab[感生电场] $integral.cont_L bold(E) dot dif bold(l)=-(dif Phi_B)/(dif t)$；半径 $R$ 均匀变化磁场：$E=r/2 abs(dot(B))$（$r<R$），$E=(R^2)/(2r) abs(dot(B))$（$r>R$）；统一 $E dot 2 pi r=pi min(r,R)^2 abs(dot(B))$。
    ]
    #L[
      #lab[自感与互感] 自感 $Psi=L I$，$L=(N Phi)/I$，电动势 $-L dot(I)$；互感 $Psi_(21)=M I_1$，$M=(N_2 Phi_(21))/(I_1)$，电动势 $-M dot(I)_1$；长直螺线管 $L=(mu N^2 S)/l=mu n^2 V$；同轴长螺线管 $M=(mu N_1 N_2 S_"公共")/l$；$abs(M)=k sqrt(L_1 L_2)$；串联 $L=L_1+L_2+-2 abs(M)$；同轴电缆 $L=(mu l)/(2 pi) ln(R_2/R_1)$。注意互感 $M$（H）与磁化强度 $M$（A/m）不同。
    ]
    #L[
      #lab[电·磁场能量] 电：$Q=C U$，$C=(epsilon S)/d$，$W_e=1/2 C U^2=Q^2/(2C)$，$w_e=1/2 E D=1/2 epsilon E^2=D^2/(2 epsilon)$ ｜ 磁：$Psi=L I$，$L=(mu N^2 S)/l$，$W_m=1/2 L I^2=Psi^2/(2L)$，$w_m=1/2 B H=1/2 (1/mu)B^2=B^2/(2 mu)$；$W=integral_V w dif V$，$L=(2W_m)/I^2$；柱壳 $dif V=2 pi r l dif r$，球壳 $dif V=4 pi r^2 dif r$。
    ]
  ], [
    // ================= 第二栏 =================
    #sec("第 15 章　电磁场与电磁波")
    #L[
      #lab[位移电流] $bold(j)_d=(partial bold(D))/(partial t)$，$I_d=(dif Phi_D)/(dif t)$；均匀垂直电场 $I_d=epsilon S dot(E)$；圆形平行板电容器 $I_d=epsilon pi R^2 dot(E)$；充电时 $I_d=I_c=C dot(U)$；全电流 $I_"全"=I_c+I_d$，$nabla dot(bold(j)_c+(partial bold(D))/(partial t))=0$。区分全电流与磁介质磁化电流。
    ]
    #L[
      #lab[麦克斯韦方程组] 积分：电 $∯_S bold(D) dot dif bold(S)=Q_f$ ｜ 磁 $∯_S bold(B) dot dif bold(S)=0$；电 $integral.cont_L bold(E) dot dif bold(l)=-dot(Phi)_B$ ｜ 磁 $integral.cont_L bold(H) dot dif bold(l)=I_f+dot(Phi)_D$；微分：电 $nabla dot bold(D)=rho_f$，$nabla times bold(E)=-partial_t bold(B)$ ｜ 磁 $nabla dot bold(B)=0$，$nabla times bold(H)=bold(j)_f+partial_t bold(D)$。口诀：面 $D B$，线 $E H$；电有荷、磁无荷，磁变负、电变加。
    ]
    #L[
      #lab[圆对称感生场] 磁变生电：$E=r/2 abs(dot(B))$（$r<R$），$E=(R^2)/(2r) abs(dot(B))$（$r>R$）；电变生磁：$H=r/2 abs(dot(D))$（$r<R$），$H=(R^2)/(2r) abs(dot(D))$（$r>R$）。
    ]
    #L[
      #lab[电磁波] $u=1/sqrt(mu epsilon)$，$c=1/sqrt(mu_0 epsilon_0)$，$n=c/u=sqrt(epsilon_r mu_r)$；波动方程 $nabla^2 bold(E)=mu epsilon partial_t^2 bold(E)$，$bold(B)$ 同；平面行波 $E=E_0 cos(omega t-k x+phi)$，$B=B_0 cos(omega t-k x+phi)$；$u=lambda nu=omega/k$，$E=u B$，$E/H=sqrt(mu/epsilon)$；$bold(E) perp bold(B)$，$bold(E) times bold(H)$ 指向传播方向。
    ]
    #L[
      #lab[能流·光强·辐射压] 真空 $E=c B$；瞬时 $w_e=1/2 epsilon_0 E^2 ↔ w_m=B^2/(2 mu_0)=1/2 (1/mu_0) B^2$，$w_e=w_m$；平均 $1/4 (epsilon_0 E_0^2 ↔ B_0^2)/(4 mu_0)$；总 $w=epsilon_0 E^2=B^2/mu_0$，$overline(w)=1/2 epsilon_0 E_0^2$；坡印廷 $bold(S)=bold(E) times bold(H)$；光强 $I=c overline(w)=1/2 E_0 H_0=1/2 epsilon_0 c E_0^2=(c B_0^2)/(2 mu_0)$。真空正入射：全吸收光压 $p=I/c=1/2 epsilon_0 E_0^2=B_0^2/(2 mu_0)$，全反射 $p=(2I)/c$；平均动量密度 $overline(g)=I/c^2$；受力 $F=P/c$ 或 $(2P)/c$；各向同性点光源 $I=P/(4 pi r^2)$。
    ]

    #sec("第 17 章　光的干涉")
    #L[
      #lab[光程·叠加] $L=n l$，$Delta phi=(2 pi)/(lambda_0) delta$（$lambda_0$ 真空波长，等效光程差含反射相位修正）；$I=I_1+I_2+2sqrt(I_1 I_2)cos Delta phi$，$I_(max,min)=(sqrt(I_1)+-sqrt(I_2))^2$，等光强 $I=4I_0 cos^2((Delta phi)/2)$；加强 $delta=k lambda_0$，减弱 $delta=(k+1/2)lambda_0$。
    ]
    #L[
      #lab[杨氏双缝] $delta=d sin theta approx (d x)/D$；$Delta x=(D lambda)/d$；明 $x_k=+-(k D lambda)/d$，暗 $x_k=+-((k-1/2)D lambda)/d$；两侧第 $k$ 级明/暗距 $2k Delta x$、$(2k-1)Delta x$；整体浸液 $Delta x'=(Delta x)/n$。空气单缝盖厚 $e$ 透明片：$Delta L=(n-1)e$，$N=((n-1)e)/lambda_0$，$x_0=(D(n-1)e)/d$，中央明纹向片侧移、间距不变。以下 $lambda$ 用双缝所在介质内波长。
    ]
    #L[
      #lab[薄膜] $delta_0=2 n e cos r$，正入射 $2 n e$；光疏→光密反射有半波损失，光密→光疏无，两次抵消；透射与反射明暗互补。反射无相对半波损失：明 $2 n e cos r=k lambda_0$、暗 $(k+1/2)lambda_0$；有一次相对：明暗互换。增透膜 $e_"min"=lambda_0/(4n)$；理想单层增透 $n_2=sqrt(n_1 n_3)$。
    ]
    #L[
      #lab[劈尖·牛顿环] 按反射光一次相对半波损失、近正入射：劈尖 $e=x theta$，暗 $2 n e=k lambda_0$、明 $(k+1/2)lambda_0$，暗位 $x_k=(k lambda_0)/(2n theta)$；牛顿环 $e=r^2/(2R)$，暗/明同上，暗位 $r_k^2=(k R lambda_0)/n$，$D_k^2=(4k R lambda_0)/n$；劈尖 $Delta e=lambda_0/(2n)$，条纹间距 $l=lambda_0/(2n theta)$，细丝 $D_"细丝"=L theta$；测曲率半径 $R=(n(r_(k+m)^2-r_k^2))/(m lambda_0)=(n(D_(k+m)^2-D_k^2))/(4m lambda_0)$。
    ]
    #L[
      #lab[迈克耳孙] 动镜 $Delta d$：$N=(2Delta d)/lambda_0$；插玻璃片 $N=(2(n-1)e)/lambda_0$；气室 $N=(2L abs(Delta n))/lambda_0$。口诀：双缝插片单程，迈克耳孙插片双程。
    ]

    #sec("第 18 章　光的衍射")
    #L[
      #lab[单缝] $delta=a sin theta$；半波带 $N=(2a abs(sin theta))/lambda$；暗 $a sin theta=k lambda$（$k!=0$）；次明 $a abs(sin theta) approx (k+1/2)lambda$（$k=1,2,dots$）；小角度暗位 $x_k=(k f lambda)/a$，中央明纹宽 $W_0=(2f lambda)/a$，次明宽 $W=(f lambda)/a$，中央角宽 $Delta theta approx (2lambda)/a$；光强 $I=I_0((sin beta)/beta)^2$，$beta=(pi a sin theta)/lambda$。
    ]
    #L[
      #lab[圆孔·瑞利] $theta_"min" approx (1.22 lambda)/D$；爱里斑半径 $r=(1.22 f lambda)/D$，直径 $d=(2.44 f lambda)/D$；分辨本领 $Z=D/(1.22 lambda)$；最小分辨距离 $Delta y=L theta_"min"$；最小望远镜口径 $D_"min"=(1.22 lambda)/theta$。
    ]
    #L[
      #lab[光栅·缺级] $d=a+b="总长度"/"周期数"$；主极大 $d sin theta=k lambda$；单缝暗 $a sin theta=m lambda$；缺级 $k=(m d)/a$；第 $k$ 级缺级最小缝宽 $a_"min"=d/k$；最高可见级 $abs(k)<d/lambda$（不含 $90 degree$）；总谱线 $N_"谱线"=2k_"max"+1-N_"缺级"$；重合 $k_1 lambda_1=k_2 lambda_2$；焦平面 $x=f tan theta$；分辨本领 $lambda/(Delta lambda)=abs(k) N$；角分散率 $(dif theta)/(dif lambda)=k/(d cos theta)$；斜入射 $d(sin theta-sin i)=k lambda$。
    ]
    #L[
      三者区分 双缝 $d sin theta=k lambda$ → 明纹；单缝 $a sin theta=k lambda$（$k!=0$）→ 暗纹；光栅 $d sin theta=k lambda$ → 主极大，还需检查缺级。
    ]

    #sec("第 19 章　光的偏振")
    #L[
      #lab[马吕斯定律] 自然光过理想偏振片 $I=I_0/2$；线偏振 $I=I_0 cos^2 theta$；自然光过 $N$ 片 $I=I_0/2 product_(i=1)^(N-1) cos^2 theta_(i,i+1)$（取相邻夹角）；三片第一第三正交、中间与第一夹角 $alpha$：$I=I_0/8 sin^2 2alpha$，$I_"max"=I_0/8$（$alpha=45 degree$）。
    ]
    #L[
      #lab[偏振度] 自然光与线偏振混合：$P=(I_"max"-I_"min")/(I_"max"+I_"min")$；$I_"自然"=2I_"min"$，$I_"线偏振"=I_"max"-I_"min"$，$I_"总"=I_"max"+I_"min"$。
    ]
    #L[
      #lab[布儒斯特·双折射] $n_1 sin i=n_2 sin r$；$tan i_B=n_2/n_1$，$i_B+r=90 degree$；全反射临界 $sin C=n_2/n_1$（$n_1>n_2$）。自然光以布儒斯特角入射：反射光完全线偏振、振动垂直入射面；折射光通常部分偏振；反射光与折射光垂直。o 光：振动垂直主平面、折射率与方向无关；e 光：振动平行主平面、折射率通常与方向有关；沿光轴传播两者不发生双折射分离。
    ]
  ], [
    // ================= 第三栏 =================
    #sec("第 20 章　狭义相对论")
    #L[
      #lab[洛伦兹变换] $beta=u/c$，$gamma=1/sqrt(1-beta^2)$；$S'$ 相对 $S$ 以 $u$ 沿 $+x$ 运动：$x'=gamma(x-u t)$，$t'=gamma(t-(u x)/c^2)$，$y'=y$，$z'=z$；逆变换 $x=gamma(x'+u t')$，$t=gamma(t'+(u x')/c^2)$；两个事件直接换 $Delta x,Delta t$。时空间隔不变量（一维）：$c^2 Delta t^2-Delta x^2=c^2 Delta t'^2-Delta x'^2$。
    ]
    #L[
      #lab[时间·长度·速度] $Delta t=gamma Delta tau$（原时：两事件同地）；$L=L_0/gamma=L_0 sqrt(1-u^2/c^2)$（沿运动方向、同时测两端）；$v_x'=(v_x-u)/(1-(u v_x)/c^2)$，$v_x=(v_x'+u)/(1+(u v_x')/c^2)$，$v_y'=v_y/[gamma(1-(u v_x)/c^2)]$。常用 $gamma$：$v/c=0.5,0.6,0.8,sqrt(3)/2,1/sqrt(2)$ → $2/sqrt(3),5/4,5/3,2,sqrt(2)$。
    ]
    #L[
      #lab[能量·动量·碰撞] $E_0=m_0 c^2$，$E=gamma m_0 c^2$，$E_k=(gamma-1)m_0 c^2$，$p=gamma m_0 v=(E v)/c^2$，$E^2=p^2 c^2+m_0^2 c^4$，$p c=sqrt(E_k(E_k+2m_0 c^2))$，$v=c sqrt(1-E_0^2/E^2)$。碰撞：$sum bold(p)_"前"=sum bold(p)_"后"$，$sum E_"前"=sum E_"后"$；合成粒子 $M_0 c^2=sqrt(E_"总"^2-p_"总"^2 c^2)$；合成后静止 $M_0=(E_1+E_2)/c^2$。$E_k=m_0 c^2$ 时必须记住：$gamma=2$，$v=(sqrt(3)/2)c$，$p=sqrt(3)m_0 c$。
    ]

    #sec("第 21 章　早期量子论")
    #L[
      #lab[黑体辐射] 斯特藩–玻尔兹曼 $M=sigma T^4$，$P=sigma S T^4$，计环境 $P_"净"=sigma S(T^4-T_0^4)$；维恩位移 $lambda_m T=b$；$M_1/M_2=(T_1/T_2)^4$，$lambda_(m 1)/lambda_(m 2)=T_2/T_1$；普朗克量子化 $epsilon_n=n h nu$；温度用开尔文 $T=t+273.15$。
    ]
    #L[
      #lab[光子·光电效应] $E=h nu=(h c)/lambda$，$p=h/lambda=E/c$；每秒光子数 $N/t=P/(h nu)=(P lambda)/(h c)$；爱因斯坦方程 $h nu=W+E_(k max)=W+1/2 m_e v_"max"^2$；遏止电压 $e U_c=E_(k max)=h nu-W$；红限 $nu_0=W/h$，$lambda_0=(h c)/W$；$U_c=h/e nu-W/e$，图像斜率 $k=h/e$；速算 $E_(k max)("eV")=1240/lambda("nm")-W("eV")$。增大频率→最大初动能增大；增大光强（频率固定且超红限）→饱和光电流增大；频率低于红限→普通单光子光电效应不发生。
    ]
    #L[
      #lab[康普顿效应] $lambda_C=h/(m_e c)$；$Delta lambda=lambda'-lambda=lambda_C(1-cos theta)=2lambda_C sin^2(theta/2)$；散射角 $0,60,90,180 degree$ → $0,lambda_C/2,lambda_C,2lambda_C$；散射光子 $E'=E/[1+E/(m_e c^2)(1-cos theta)]$；反冲电子动能 $E_k=E-E'=h c(1/lambda-1/lambda')$；动量 $p_e^2=p^2+p'^2-2p p' cos theta$。
    ]
    #L[
      #lab[玻尔氢原子] 角动量 $m_e v r=n planck$；库仑力向心力 $(m_e v^2)/r=(e^2)/(4 pi epsilon_0 r^2)$；氢原子：$r_n=a_0 n^2$，$v_n=(2.19 times 10^6)/n "m/s"$，$E_k=13.6/n^2 "eV"$，$E_p=-27.2/n^2 "eV"$，$E_n=-13.6/n^2 "eV"$，$T_n prop n^3$；$E_p=-2E_k$，$E=-E_k$。类氢：$r_n=(a_0 n^2)/Z$，$E_n=-(13.6 Z^2)/n^2 "eV"$。跃迁 $h nu=abs(E_i-E_f)$；光谱 $1/lambda=R_H Z^2(1/n_f^2-1/n_i^2)$（$n_i>n_f$）；大量原子从 $n$ 向下最多 $N=(n(n-1))/2$ 条；莱曼 $n_f=1$、巴耳末 $n_f=2$、帕邢 $n_f=3$。能级差越大频率越大、波长越短。
    ]

    #sec("第 22 章　量子力学基础")
    #L[
      #lab[德布罗意物质波] $lambda=h/p$，$E=h nu=planck omega$，$p=planck k$；非相对论 $lambda=h/(m v)=h/sqrt(2m E_k)$；静止带电粒子经电压 $U$ 加速 $lambda=h/sqrt(2m abs(q) U)$；电子速算 $lambda("nm") approx 1.227/sqrt(U("V"))$；相对论 $lambda=(h c)/sqrt(E_k(E_k+2m_0 c^2))$；$E_k=m_0 c^2$ 时 $lambda=lambda_C/sqrt(3)$。光子：$p=E/c$、总能量 $p c$、静能 $0$；有质量粒子：$p=gamma m_0 v$、总能量 $sqrt(p^2c^2+m_0^2c^4)$。
    ]
    #L[
      #lab[不确定关系] $Delta x Delta p_x >= planck/2$；$Delta x Delta v_x >= planck/(2m)$（非相对论）；$Delta E Delta t >~ planck/2$。位置不确定度越小，动量不确定度下限越大。
    ]
    #L[
      #lab[波函数与概率] $rho(x,t)=abs(Psi(x,t))^2$；归一化 $integral_(-oo)^(+oo) abs(Psi)^2 dif x=1$；区间概率 $P(a,b)=integral_a^b abs(Psi)^2 dif x$；$⟨x⟩=integral x abs(Psi)^2 dif x$，$Delta x=sqrt(⟨x^2⟩-⟨x⟩^2)$；波函数要求单值、有限、连续、可归一化（普通束缚态）。
    ]
    #L[
      #lab[薛定谔方程] 含时 $(i planck (partial Psi))/(partial t)=-(planck^2)/(2m)(partial^2 Psi)/(partial x^2)+U Psi$；定态 $-(planck^2)/(2m)(dif^2 psi)/(dif x^2)+U psi=E psi$；等价 $(dif^2 psi)/(dif x^2)+(2m)/(planck^2)(E-U)psi=0$；定态波函数 $Psi(x,t)=psi(x)e^(-(i E t)/planck)$。
    ]
    #L[
      #lab[一维无限深势阱] $0<x<a$，$psi(0)=psi(a)=0$；$psi_n(x)=sqrt(2/a)sin((n pi x)/a)$；$E_n=(n^2 pi^2 planck^2)/(2m a^2)=(n^2 h^2)/(8m a^2)$，$n=1,2,3,dots$；$E_1=h^2/(8 m a^2)$，$E_n=n^2 E_1$，$k_n=(n pi)/a$，$lambda_n=(2a)/n$，阱内节点 $n-1$，概率峰 $n$，$⟨x⟩=a/2$；概率 $P=(2/a)integral_(x_1)^(x_2) sin^2((n pi x)/a)dif x=[x/a-(sin((2n pi x)/a))/(2n pi)]_(x_1)^(x_2)$；基态 $0~a/4$ 概率 $1/4-1/(2pi)$；跃迁 $h nu=(h^2)/(8 m a^2) abs(n_2^2-n_1^2)$。
    ]

    #block(width: 100%, above: 2.6pt, below: 1pt)[
      #set par(justify: false, leading: 0.34em, spacing: 0.34em, first-line-indent: 0em)
      #set text(size: 7.85pt)
      易错 12 条
      ①直导线磁场有 $pi$、圆电流中心无 $pi$；②$M$ 是单位体积磁矩、$j_s$ 是面电流密度 A/m；③电磁感应磁通角取面积法线与磁场夹角；④感生电场内部正比 $r$、外部反比 $r$；⑤双缝整数倍是明纹、单缝非零整数倍是暗纹；⑥薄膜干涉先判半波损失再判反射/透射；⑦光栅最高级次查 $90 degree$ 与缺级；⑧自然光过首片减半、后续用相邻夹角；⑨相对论碰撞守恒总能量与动量、静止质量之和可变；⑩氢原子能量 $prop -1/n^2$、无限深势阱能量 $prop n^2$；⑪波函数求概率先取模平方再积分；⑫光子 $E=p c$、有质量粒子 $E^2=p^2c^2+m_0^2c^4$。
    ]
  ])

]
