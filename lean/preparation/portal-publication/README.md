# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Graph conductance in the interval (5/7, 3/4) (Bassan–Simon–Skerman–Spiro, Question 1.7)

## Original statement

    For each nonempty proper subset $S\subsetneq V(G)$, write $\overline S=V(G)\setminus S$ and let $e_G(S,\overline S)$ be the number of edges with one endpoint in each side. Set $\operatorname{vol}_G(S)=\sum_{v\in S}\deg_G(v)$. The cut conductance and the graph conductance are defined by
    
    $$
    h_G(S)=\frac{e_G(S,\overline S)}
                       {\min\{\operatorname{vol}_G(S),\operatorname{vol}_G(\overline S)\}},
    \qquad h_G=\min_{\varnothing\ne S\subsetneq V(G)} h_G(S).
    $$
    
    Is it true that every finite simple graph $G$ with at least two vertices and no isolated vertices satisfies $h_G\notin\bigl(\tfrac{5}{7},\tfrac{3}{4}\bigr)$?

## Source or original work

    Michal Bassan, Dániel G. Simon, Fiona Skerman, and Sam Spiro, What are the Possible Values of the Conductance of a Graph?, arXiv:2612.13221v1 (2026). §1, p. 4, Question 1.7, the open interval (5/7, 3/4). The definition of conductance is on pp. 1–2.

## Definitions and assumptions

    $G$ is a finite simple graph with $|V(G)|\ge 2$ and $\deg_G(v)>0$ for all $v\in V(G)$. Both sides of each eligible cut are nonempty.
