# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kahn–Saks Conjecture on balanced pairs in large-width posets

## Original statement

    Does \(\delta(P)\) converge to \(1/2\) uniformly as the width \(w(P)\) tends to infinity? More precisely, determine whether for every real \(\varepsilon>0\) there is an integer \(W\ge 2\) such that every finite poset \(P\) with \(w(P)\ge W\) satisfies
    \[
    \delta(P)>\frac{1}{2}-\varepsilon.
    \]

## Source or original work

    Max Aires and Jeff Kahn, Balancing Extensions in Posets of Large Width, arXiv:2509.11549v1 (15 September 2025). DOI 10.48550/arXiv.2509.11549. §1, Conjecture 1.2 and equation (2), p. 2. The following paragraph specifies uniform convergence over posets. The preceding paragraph attributes the conjecture to Kahn and Saks, reference [19]. See §§1–2, pp. 1–2 and 5–7, for the definitions and equivalent formulations.

## Definitions and assumptions

    Let \(P\) be a finite poset, and let \(w(P)\) be the maximum size of an antichain in \(P\), a set of pairwise incomparable elements. A linear extension is an order-preserving bijection from \(P\) to \(\{1,\ldots,|P|\}\). Write \(E(P)\) for the set of all such bijections. For distinct \(x,y\in P\), let
    \[
    p(x\prec y)=\frac{|\{f\in E(P): f(x)<f(y)\}|}{|E(P)|},
    \qquad
    \delta_{xy}=\min\{p(x\prec y),p(y\prec x)\}.
    \]
    For \(|P|\ge 2\), define \(\delta(P)=\max_{x,y\in P,\ x\ne y}\delta_{xy}\).
