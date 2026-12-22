# Sum of the probability transfers through two antipodal points on a ring at alpha equal to pi over 2

## Original statement

For every $N\ge0$, all $c_{-N},\dots,c_N\in\mathbb C$ and every angle $\varphi$, $T_{QM}(\varphi,\pi/2)+T_{QM}(\varphi+\pi,\pi/2)=2\sum_{m=-N}^{N}m|c_m|^2$.

## Source or original work

Shiloh Kiu, Tomasz Paterek and Arseni Goussev, arXiv 2612.00327 version 1, Section V, Eq. (44), proved in Appendix B.

## Definitions and assumptions

Here $T_{QM}(\varphi,\alpha)=\frac{\alpha}{\pi}\sum_{m,n=-N}^{N}(m+n)\,\overline{c_m}\,c_n\,\operatorname{sinc}\big(\alpha(m^2-n^2)\big)e^{-i(m-n)\varphi}$, with $\operatorname{sinc}x=\sin x/x$ and $\operatorname{sinc}0=1$, is the quantum probability transfer through the angle $\varphi$ of Eq. (17) for the state $\sum_{m=-N}^{N}c_m e^{im\theta}/\sqrt{2\pi}$. The identity needs no normalization; for a normalized state the right side is twice the mean angular momentum $\langle m\rangle$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Section V, Analytical upper bound for alpha equal to pi over 2

https://arxiv.org/pdf/2612.00327v1

Paper 6b2a1d95c055d8e48efa9926 / 3 / s5

SHA-256: d05cb43b987f6ec4118fc39b4f5fd1cffef8db06c9fb5d0ddc40bd4ac39bb332

Page 9, Section V, second paragraph, Eq. (44), sum of the transfers through two antipodal points

Consider two antipodal points on the circle, at angles $\varphi$ and $\varphi+\pi$. In Appendix B we show that the quantum probability transports through these two points satisfy $T_{QM}(\varphi,\pi/2)+T_{QM}(\varphi+\pi,\pi/2)=2\langle m\rangle$
