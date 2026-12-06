---
id: res/h6-moment-obstruction
title: "h=6 omits a quintic reality input and the arbitrary-weight binomial bound"
kind: result
status: obstruction
tags: [h6, moment-transport, quintic-reality, resolvent-obstruction]
characteristic: 0
rel:
  - [part_of, q/universal-ia]
  - [uses, res/h5-omitted-slot-bound]
support: text
created: 2026-12-06
updated: 2026-12-06
---

# Exact moment identities and two remaining obstructions

The collision identity gives $e_6(D_d)=e_6(D_z)+q^6\binom N6$, with equality to an exact Hasse gap
handled separately. The sequential shifted-moment equations are
$$p_j(D_z)=(-1)^jq^j(m_j-M)\quad(j=1,\ldots,5),$$
and after five initial zero equations the required sixth relation is
$$m_6=M+6E,\qquad E=\binom N6.$$
The normalized quintic has $f(0)=-6E/b$, $f(1)=-6E/M$ and
$$u_iX_i(X_i-1)f'(X_i)=6E>0.$$

A genuinely quadratic imaginary factor $\ell(t)$ now occurs, so a real node can satisfy
$\ell(r)=\ell'(r)=0$ without $\ell=0$; the earlier linear-factor closure stops here. A common
nonreal pair of $f,\bar f$ can also produce repeated roots of $f\bar f$. These possible forms are
not claimed solutions of all original equations, but they prevent unconditional conjugate closure.

Under the explicit assumption $f=\bar f$, five real nodes are impossible by negative weighted
variance. Three ordered real nodes force $r_1<0<r_2<1<r_3$, whose product is negative and
contradicts $f(0)<0$. Thus the only remaining type is one real node $r>1$ plus two conjugate pairs.
The exact sixth-root quintic has one real node at $2$ and two nonreal conjugate pairs, realizes
$m_6=M+6E$ at equality $E=1$, and is only a local complex moment control.

**Open obligations:** prove or refute quintic reality on all positive-weight configurations; and,
even if reality is assumed, prove or refute $E\le\binom M6$ for the arbitrary integer-weight pair
power-sum equations. This report proves neither and therefore is not an h=6 A-route exclusion or a
counterexample to universal IA.
