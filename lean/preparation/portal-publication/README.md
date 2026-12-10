# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ratio of the two longest edge-collision walk counts

## Original statement

    For each integer $n \ge 2$, fix any vertex $v$ of the complete directed graph on $n$ labeled vertices, with a directed edge for every ordered pair of vertices, including self-loops. For $n+1 \le k \le n^2+1$, let $T(n,k)$ count walks of length $k$ that start at $v$, visit all $n$ vertices, and have their first repeated directed edge at the final step.
    
    Prove that $T(n,n^2+1)>0$ and that
    $$
    \frac{T(n,n^2)}{T(n,n^2+1)}=\frac{2n-1}{n}.
    $$

## Source or original work

    Arkadeep Dutta, OEIS A396659, revision 16, third Formula entry.

## Definitions and assumptions

    A walk of length $k$ is an ordered sequence $(e_1,\ldots,e_k)$ of directed edges. The first edge has tail $v$, and the head of each edge except the last is the tail of the next edge. A vertex is visited if it is $v$ or is the head of an edge in the sequence. The edges $e_1,\ldots,e_{k-1}$ are pairwise distinct, and $e_k=e_j$ for some $1\le j<k$. Each sequence retains its first position, so cyclic rotations are never identified in the count.
