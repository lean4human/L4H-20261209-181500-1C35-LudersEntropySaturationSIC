# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    DeBrota–Stacey Conjecture 1 on Lüders entropy saturation and symmetric informationally complete measurements

## Original statement

    Let $d$ be a positive integer and let $E=(E_i)_{i=1}^{d^2}$ be a minimal informationally complete (MIC) measurement on $\mathbb C^d$. Its Lüders channel is
    $$
    \mathcal E_E(X)=\sum_{i=1}^{d^2}\sqrt{E_i}\,X\,\sqrt{E_i}.
    $$
    Let $\mu$ be normalized Haar measure on $\mathrm U(d)$, take $P_0=|0\rangle\langle 0|$, and write $S(\rho)=-\operatorname{tr}(\rho\log\rho)$ for von Neumann entropy. DeBrota and Stacey conjecture that if
    $$
    \int_{\mathrm U(d)} S\bigl(\mathcal E_E(UP_0U^\dagger)\bigr)\,d\mu(U)
    =\log(d+1)-\frac{2}{d+1}\log 2,
    $$
    then a symmetric informationally complete (SIC) measurement exists on $\mathbb C^d$.

## Source or original work

    John B. DeBrota and Blake C. Stacey, “Lüders Channels and the Existence of Symmetric Informationally Complete Measurements”, Phys. Rev. A 100, 062327 (2019), doi:10.1103/PhysRevA.100.062327, arXiv:1907.10999v2 (2020). arXiv:1907.10999v2, §III “Entropic Optimality”, Conjecture 1 and Theorem 2 (PDF and printed p. 5). The conjecture asks for the necessity direction of attainment of the Haar-averaged entropy bound in Eq. (38).

## Definitions and assumptions

    The $d^2$ effects of a MIC are positive semidefinite, are linearly independent over $\mathbb C$, and sum to the identity. Each $\sqrt{E_i}$ is the positive semidefinite square root of $E_i$. The matrices $UP_0U^\dagger$ are the rank-one orthogonal projectors with the induced Haar distribution on pure states. The logarithm is natural and we use $0\log 0=0$ in the entropy.
    
    A SIC is a rank-one equiangular MIC. In such a MIC $F=(F_i)_{i=1}^{d^2}$, every effect is a positive multiple of a rank-one orthogonal projector, and $\operatorname{tr}(F_iF_j)$ is constant on the diagonal and constant off the diagonal.

## Source attribution

Authors: John B. DeBrota, Blake C. Stacey

Location: arXiv:1907.10999v2, §III “Entropic Optimality”, Conjecture 1 and Theorem 2 (PDF and printed p. 5). The conjecture asks for the necessity direction of attainment of the Haar-averaged entropy bound in Eq. (38).

DeBrota and Stacey posed Conjecture 1 and proved the bound and the sufficiency direction in Theorem 2. The arXiv v2 Postscript sketches the unbiased two-dimensional case. The referenced TrureTuring declaration proves the full necessity implication.

Previous manuscript commit: `9709c8b1b9722eb4e7b1bd8daab293d71f9377ac`

## 中文题面

设 $d$ 为正整数，$E=(E_i)_{i=1}^{d^2}$ 是 $\mathbb C^d$ 上的一个最小信息完备测量（MIC）。其吕德斯信道为
$$
\mathcal E_E(X)=\sum_{i=1}^{d^2}\sqrt{E_i}\,X\,\sqrt{E_i}.
$$
设 $\mu$ 为酉群 $\mathrm U(d)$ 上的归一化 Haar 测度，取 $P_0=|0\rangle\langle 0|$，并记冯诺依曼熵为 $S(\rho)=-\operatorname{tr}(\rho\log\rho)$。DeBrota 与 Stacey 猜想，若
$$
\int_{\mathrm U(d)} S\bigl(\mathcal E_E(UP_0U^\dagger)\bigr)\,d\mu(U)
=\log(d+1)-\frac{2}{d+1}\log 2,
$$
则 $\mathbb C^d$ 上存在一个对称信息完备测量（SIC）。
