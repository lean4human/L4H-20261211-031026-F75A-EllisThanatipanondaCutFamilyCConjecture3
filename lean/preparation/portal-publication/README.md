# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ellis and Thanatipanonda’s conjecture on ultimate arithmetic periodicity in CUT Family C

## Original statement

    For every cut set $C$ in Family C, there are positive integers $P$, $s$, and $N$ such that
    $$
    G_C(n+P)=G_C(n)+s \qquad \text{for every integer } n\ge N.
    $$
    The period $P$, the increment $s$, and the starting index $N$ may depend on $C$.

## Source or original work

    Paul Ellis and Thotsaporn Aek Thanatipanonda, Discrete Applied Mathematics 322 (2022), 391–403. Section 7, Family C, Conjecture 3, on page 19 of the first arXiv version.

## Definitions and assumptions

    A Family C cut set is a set $C$ of positive integers with $\{1,2\}\subseteq C$, $3\notin C$, and $C\ne\{1,2\}$. The set may be finite or infinite.
    
    In normal-play CUT, a move selects one pile and splits it into $d+1$ nonempty piles of the same total size, for some $d\in C$. The player making the last legal move wins. For each positive integer $n$, let $G_C(n)$ be the Sprague–Grundy value of a single pile of size $n$. It is the least nonnegative integer absent from the option values. An option with pile sizes $h_0,\ldots,h_d$ has value $G_C(h_0)\oplus\cdots\oplus G_C(h_d)$, where $\oplus$ is bitwise XOR.
