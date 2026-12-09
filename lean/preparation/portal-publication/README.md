# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can nonperiodic cube fleets reverse winners infinitely often without eventual periodicity?

## Original statement

    Work in dimension three with base point \(0\). A fleet is a set \(F\subseteq\mathbb Z^3\) of cube origins for which the translates \(t+\{0,1\}^3\), \(t\in F\), partition \(\mathbb Z^3\). The fleet is nonperiodic if its only translation preserving \(F\) is the zero translation.
    
    For every positive integer side length \(a\), the score of \(F\) at shift \(\varepsilon\in E_3=\{0,1\}^3\) is
    \[
    N_a(F,\varepsilon)=\#\{t\in F: [0,1]^3+t\subseteq [0,a]^3+\varepsilon\}.
    \]
    For two fleets \(F,G\), choose their shifts \(\varepsilon,\delta\) independently and uniformly from \(E_3\). Over the 64 ordered pairs of shifts, let \(\Delta_a(F,G)\) be the number with \(N_a(F,\varepsilon)>N_a(G,\delta)\) minus the number with \(N_a(F,\varepsilon)<N_a(G,\delta)\). Set \(O_a(F,G)=\operatorname{sgn}(\Delta_a(F,G))\), so \(1\) and \(-1\) indicate a strict win for \(F\) and \(G\), respectively, and \(0\) indicates equal win probabilities.
    
    Do there exist two fixed nonperiodic fleets \(F,G\) such that each is the strict winner at arbitrarily large side lengths and the sequence \((O_a(F,G))_{a\ge1}\) is not eventually periodic? Equivalently, for every integer cutoff \(B\ge1\), both strict wins occur among side lengths at least \(B\), and for every positive integer \(P\) and every such \(B\) there is a side length \(c\ge B\) with \(O_{c+P}(F,G)\ne O_c(F,G)\).

## Source or original work

    Andrzej P. Kisielewicz, Local fluctuations, majorization, and nontransitivity in cube tilings of ℤᵈ, arXiv:2611.09844v1 (2026). §8, Problem 4, final paragraph, beginning “For nonperiodic fleets, the polynomial argument is no longer available” (printed p. 29). The window convention is given in §7.2 (printed p. 26).

## Definitions and assumptions

    All side lengths are positive integers, and the fleets and the base point stay fixed as the side length varies. A cube is counted precisely when its origin satisfies \(\varepsilon_i\le t_i<\varepsilon_i+a\) for every coordinate \(i\). Each equal-score comparison is a draw. Strict reversals are counted between opposite nonzero outcomes after omitting zero outcomes.
