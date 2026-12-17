# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s rook-polynomial conjecture for one-row extensions of Latin rectangles up to one fifth of the width

## Original statement

    Let $n$ be a positive integer and $k$ a nonnegative integer with $5k\le n$. For a labelled $k\times n$ Latin rectangle $R$, let $E_k(R)$ count the rows that can be appended to $R$. Each row is a permutation of the $n$ symbols, and each column has distinct entries.
    
    Let $G=G(R)$ be the bipartite graph with the $n$ columns on one side and the $n$ symbols on the other. Join column $c$ to symbol $s$ when $s$ occurs in column $c$ of $R$. Write $p(G,j)$ for the number of sets of $j$ edges with pairwise distinct column endpoints and pairwise distinct symbol endpoints. Thus $p(G,0)=1$. Let $\lambda_1,\ldots,\lambda_n$ be the roots of the signed monic rook polynomial $Q_G$, counted with multiplicity. For each positive integer $r$, define $w_r$, $u_r$ and $\epsilon_r$ by the formulas below.
    
    $$
    \begin{aligned}
    Q_G(x)
      &=\sum_{j=0}^{n}a_jx^{n-j},\qquad a_j=(-1)^j p(G,j),\\
    w_r
      &=\sum_{i=1}^{n}\lambda_i^r,\\
    u_r
      &=\sum_{j=0}^{r}\binom{2r}{j}
        \frac{2r-2j+1}{2r-j+1}(k-1)^j,\qquad
    \epsilon_r=n u_r-w_r .
    \end{aligned}
    $$
    
    The sum for $u_r$ uses real arithmetic, including at $k=0$. Equivalently, Newton’s identities give $w_r=-r a_r-\sum_{j=1}^{r-1}a_jw_{r-j}$ for $r\ge1$, with $a_j=0$ for $j>n$. This computes $w_r$ directly from the matching counts.
    
    Define the six coefficient terms $P(k,n)$ and the graph correction $\Delta(R)$ as follows. The formula for $\Delta(R)$ follows the author’s annotated scan of Theorem 6.2, with the struck-through term $\epsilon_4^2/(32n^8)$ omitted.
    
    $$
    \begin{aligned}
    P(k,n)
      ={}&\frac{k}{2n}+\frac{k(3k-1)}{6n^2}+\frac{k(2k^2-1)}{4n^3}\\
      &+\frac{k(15k^3+70k^2-105k+32)}{60n^4}\\
      &+\frac{k(-6k^4+52k^3-68k^2+15k+9)}{12n^5}\\
      &+\frac{k(-91k^5+441k^4-378k^3-406k^2+588k-148)}{42n^6}.
    \end{aligned}
    $$
    
    $$
    \begin{aligned}
    \Delta(R)
      ={}&\frac{\epsilon_4}{4n^4}
        -\frac{(2k-3)\epsilon_4}{2n^5}
        +\frac{\epsilon_5}{5n^5}\\
      &+\frac{(6k^2-36k+25)\epsilon_4}{4n^6}
        -\frac{(k-2)\epsilon_5}{n^6}+\frac{\epsilon_6}{6n^6}\\
      &-\frac{(2k^3-44k^2+107k-45)\epsilon_4}{2n^7}
        +\frac{(2k^2-14k+13)\epsilon_5}{n^7}\\
      &-\frac{(2k-5)\epsilon_6}{2n^7}+\frac{\epsilon_7}{7n^7}.
    \end{aligned}
    $$
    
    Do there exist a real constant $C>0$ and a natural number $N$ such that for every positive integer $n\ge N$, every nonnegative integer $k$ with $5k\le n$ and every such $R$, there exists a real number $\eta$ satisfying the following?
    
    $$
    \begin{gathered}
    E_k(R)=n!\left(1-\frac{k}{n}\right)^n
          \exp\bigl(P(k,n)+\Delta(R)+\eta\bigr),\\
    |\eta|\le C\left(\frac{k}{n}\right)^7 .
    \end{gathered}
    $$

## Source or original work

    C. D. Godsil and B. D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48 (1990), 19–44. DOI 10.1016/0095-8956(90)90128-M. Conjecture A, Theorem 6.2 clause, printed p. 42 (PDF page 24). Theorem 6.2, printed p. 39 (PDF page 21), in the author’s annotated scan with the struck-through final epsilon-four-squared term in Delta omitted.

## Definitions and assumptions

    Rows, columns and symbols are labelled, and the first $k$ rows stay fixed in order. The same $C$ and $N$ must work for every eligible width, height and rectangle. At $k=0$ the graph has no edges, the positive-index $\epsilon_r$ vanish and $E_0(R)=n!$. At $k=1$ the graph is a perfect matching, so the positive-index $\epsilon_r$ again vanish and $E_1(R)$ counts derangements of the first row.
