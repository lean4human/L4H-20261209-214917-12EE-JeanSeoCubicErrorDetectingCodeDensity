# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jean–Seo Conjecture 1 on Error-Detecting Identifying Code Density in Finite Cubic Graphs

## Original statement

    Determine whether every error-detecting identifying code $S$ in a nonempty finite cubic graph $G$ satisfies
    $$
    \frac{|S|}{|V(G)|} \ge \frac{3}{4}.
    $$
    Equivalently, if $G$ admits such a code, is its minimum code density $\operatorname{DET{:}IC\%}(G)$ at least $3/4$?

## Source or original work

    Devin C. Jean and Suk J. Seo, Optimal Error-detection system for Identifying Codes, arXiv:2208.06052v1, 11 August 2022. §4.2.2, Conjecture 1, printed and PDF p. 9. Definitions 1 and 3, Theorem 2.1, and the density convention are on pp. 2–3.

## Definitions and assumptions

    The graph $G$ is simple and undirected, with degree $3$ at every vertex. For a vertex $v$, let $N(v)$ be its open neighborhood and put $N_S[v]=(N(v)\cup\{v\})\cap S$ for $S\subseteq V(G)$. Theorem 2.1 characterizes an error-detecting identifying code by these two conditions.
    
    1. Every vertex $v$ satisfies $|N_S[v]|\ge 2$.
    2. For every pair of distinct vertices $u,v$, at least one of the inequalities $|N_S[u]\setminus N_S[v]|\ge 2$ and $|N_S[v]\setminus N_S[u]|\ge 2$ holds.
