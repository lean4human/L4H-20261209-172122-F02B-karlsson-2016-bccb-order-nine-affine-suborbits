# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karlsson’s Conjecture 3 on affine suborbits of order-nine BCCB complex Hadamard matrices

## Original statement

    Let $\omega=\exp(2\pi i/3)$. For every nonconstant affine family in Karlsson’s $BC_9^{(2)}$, there is one permutation of the four parameter coordinates such that one of the following forms for the reordered tuple holds for all $t$ in its parameter domain $U$.
    
    $$\bigl(\mu(t),-\mu(t),-\omega,-\omega^2\bigr)\qquad\text{or}\qquad\bigl(1,\xi(t),\omega\xi(t),\omega^2\xi(t)\bigr).$$
    
    Here $\mu$ or $\xi$ is a function from $\mathbb R^p$ to $\mathbb C$ and has modulus $1$ throughout $U$ by the unit-modulus hypothesis. The two forms are $BC_{9A}^{(1)}$ and $BC_{9B}^{(1)}$, respectively.

## Source or original work

    Bengt R. Karlsson, BCCB complex Hadamard matrices of order 9, and MUBs, arXiv:1604.03770v1 (13 April 2016). Journal DOI 10.1016/j.laa.2016.04.012. §8.2, Conjecture 3, printed and PDF page 8.

## Definitions and assumptions

    Let $p$ be a nonnegative integer and $U\subseteq\mathbb R^p$ a nonempty open set. Let $x,y,u,w:\mathbb R^p\to\mathbb C$. For every $t\in U$, the four values have modulus $1$ and satisfy $x(t)+y(t)+u(t)+w(t)=1$. The tuple takes distinct values at some two points of $U$. The corresponding matrix in $BC_9^{(2)}$ is the symmetric block-circulant matrix with circulant blocks
    
    $$
    A=\begin{pmatrix}1&x&x\\x&1&x\\x&x&1\end{pmatrix},\qquad
    B=\begin{pmatrix}y&u&w\\w&y&u\\u&w&y\end{pmatrix},\qquad
    H(x,y,u,w)=\begin{pmatrix}A&B&B^{\mathsf T}\\B^{\mathsf T}&A&B\\B&B^{\mathsf T}&A\end{pmatrix}.
    $$
    
    Write $H(t)=H(x(t),y(t),u(t),w(t))$. With zero-based indices, its dephasing is $\widehat H_{ab}(t)=H_{ab}(t)/(H_{a0}(t)H_{0b}(t))$. Affineness means that for every entry $(a,b)$ there are a constant $c\in\mathbb C$ and a real-linear map $L:\mathbb R^p\to\mathbb R$ such that $\widehat H_{ab}(t)=c\exp(iL(t))$ for all $t\in U$.
