# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can a third non-detection outcome lower the critical efficiency for qubit certification? (Diviánszky–Márton–Bene–Vértesi)

## Original statement

    Alice prepares pure qubit states indexed by $x=1,\dots,n$, and Bob performs binary rank-one projective qubit measurements indexed by $y=1,\dots,m$. Write $E_{xy}=\mathbf a_x\cdot\mathbf b_y$, where $\mathbf a_x,\mathbf b_y\in S^2\subset\mathbb R^3$ are their unit Bloch vectors. Let $\eta\in[0,1]$ be the common detection efficiency. If Bob keeps a separate output $0$ for a failed detection, the three-outcome statistics are
    $$
    P_\eta^{(3)}(\pm1\mid x,y)=\frac{\eta(1\pm E_{xy})}{2},\qquad
    P_\eta^{(3)}(0\mid x,y)=1-\eta.
    $$
    If he instead assigns every failure to $+1$ as in Eq. (38), the two-outcome statistics are
    $$
    P_\eta^{(2)}(+1\mid x,y)=P_\eta^{(3)}(+1\mid x,y)+P_\eta^{(3)}(0\mid x,y),\qquad
    P_\eta^{(2)}(-1\mid x,y)=P_\eta^{(3)}(-1\mid x,y).
    $$
    For $r=2,3$, define $\eta_{\mathrm{crit}}^{(r)}$ as the infimum of efficiencies $\eta\in[0,1]$ for which, for some finite $n,m$ and some such Bloch vectors, the corresponding $P_\eta^{(r)}$ cannot be simulated with one classical bit from Alice to Bob and shared randomness.
    
    In the binary model the paper establishes $\eta_{\mathrm{crit}}^{(2)}=1/K_D$ in Eq. (38), where $K_D$ is the constant defined in Eq. (19). Determine whether retaining the third outcome strictly lowers this threshold, that is,
    $$
    \eta_{\mathrm{crit}}^{(3)}<\eta_{\mathrm{crit}}^{(2)}.
    $$

## Source or original work

    Péter Diviánszky, István Márton, Erika Bene and Tamás Vértesi. Certification of qubits in the prepare-and-measure scenario with large input alphabet and connections with the Grothendieck constant. Scientific Reports 13, 13200 (2023). DOI 10.1038/s41598-023-39529-0. arXiv:2211.17185v2. §II.C, printed and PDF p. 6, right column, paragraph immediately after Eq. (38). “An open problem is whether this third outcome can lower the detection efficiency threshold.” The model is described on the same page before Eq. (37).

## Definitions and assumptions

    The preparation and measurement input counts range over all positive integers. The same $\eta$ applies to every preparation and measurement pair. In either model the comparison class consists of all probability mixtures of deterministic one-bit strategies $(f,g)$, with $f:\{1,\dots,n\}\to\{0,1\}$ and $g:\{0,1\}\times\{1,\dots,m\}\to B_r$, where $B_2=\{-1,+1\}$ and $B_3=\{-1,0,+1\}$. Thus a classical simulation of $P$ has nonnegative weights $w_{f,g}$, independent of the inputs, with $\sum_{f,g}w_{f,g}=1$ and
    $$
    P(o\mid x,y)=\sum_{f,g}w_{f,g}\,\mathbf 1_{\{g(f(x),y)=o\}}
    $$
    for all inputs and outputs. The detection-efficiency comparison retains the rank-one projective qubit measurements used in the derivation of Eq. (38).
