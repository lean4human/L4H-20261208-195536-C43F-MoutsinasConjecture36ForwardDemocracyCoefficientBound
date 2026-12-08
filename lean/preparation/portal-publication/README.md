# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Moutsinas et al. Conjecture 3.6 on the forward democracy coefficient bound

## Original statement

    For a finite directed graph $G$ satisfying the assumptions below, write $A=(a_{ij})$ for its weighted adjacency matrix. Set
    
    $$
    d_j=\sum_i a_{ij},\qquad M=(\operatorname{diag}(d)-A)^{\mathsf T},\qquad W=\sum_{i,j}a_{ij}.
    $$
    
    Let $g$ be a vector that minimizes $\|Mx-d\|_2$ over $x\in\mathbb R^n$ and has the least Euclidean norm among all those minimizers. The forward democracy coefficient is
    
    $$
    \eta_f(G)=1-\frac{\sum_{i,j} a_{ij}(g_j-g_i)}{W}.
    $$
    
    Does $\eta_f(G)\leq 1$ hold for every such graph?

## Source or original work

    Giannis Moutsinas, Choudhry Shuaib, Weisi Guo, Stephen Jarvis, Graph Hierarchy: A novel approach to understanding hierarchical structures in complex networks, arXiv:1908.04358v4 (7 October 2020). arXiv:1908.04358v4, §3.2, printed p. 9, Conjecture 3.6, first bullet, forward inequality. Definitions 3.1 and 3.2 are on pp. 6 and 8.

## Definitions and assumptions

    $G$ is a weakly connected simple directed graph on $n$ vertices with positive real weights on its arcs. Thus $a_{ij}\geq 0$, $a_{ii}=0$, and $a_{ij}>0$ exactly when there is an arc from $i$ to $j$. Opposite arcs may both occur. Weak connectivity is connectivity of the graph obtained by ignoring arc directions. The weighted mean is defined for $W>0$.
