# An Elementary Proof of Colton's Conjecture 2: Infinitely Many Consecutive Refactorable Numbers

[![Palomar Registry](https://img.shields.io/badge/Palomar-PALOMAR--2026--12--05--000017-brightgreen)](https://palomar-registry.org/entry.html?id=PALOMAR-2026-12-05-000017&version=1)
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24852842.svg)](https://doi.org/10.5281/zenodo.24852842)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](lean-toolchain)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-lightgrey)](LICENSE)

## Abstract & Main Theorems

A positive integer $`n \ge 1`$ is called **refactorable** (or a $`\tau`$-number, [OEIS A033950](https://oeis.org/A033950)) if its divisor count $`\tau(n) = |\{d \in \mathbb{Z}_{>0} : d \mid n\}|`$ divides $`n`$. While the set of refactorable numbers has natural density zero (Kennedy–Cooper, 1990) and no three consecutive integers can all be refactorable (Zelinsky, 2002), the question of whether there exist infinitely many consecutive refactorable pairs $`(n, n + 1)`$—**Colton's Conjecture 2 (1999)**, corresponding to the infinitude of [OEIS A114617](https://oeis.org/A114617)—was listed as open in the Wikipedia article on refactorable numbers and in the Formal Conjectures repository.

We give a **completely elementary, unconditional proof** of Colton's Conjecture 2 using only integer arithmetic, the Chinese Remainder Theorem, a union-bound sieve for simultaneous squarefreeness of three linear forms, and an elementary upper bound on the distinct prime factor count $`\omega(N)`$. For every integer $`r \ge 25`$, we construct an explicit pair $`(n, n + 1)`$ with $`n > r`$ of the form

```math
n = 2^{2^B - 1} L_1(t) L_2(t), \qquad n + 1 = m(t)^2 = 3^{2e} L_0(t)^2,
```

where $`L_0(t), L_1(t), L_2(t)`$ are three coprime-slope linear forms that are simultaneously squarefree and coprime to $`6`$ for some $`t \in \{1, \dots, 2^{4 \cdot 2^B}\}`$. This yields exact divisor counts

```math
\tau(n) = 2^{B + \omega(L_1(t)) + \omega(L_2(t))} \mid 2^{2^B - 1} \mid n, \qquad \tau(n + 1) = 3^{r + \omega(L_0(t))} \mid 3^{2e} \mid n + 1,
```

proving that both $`n`$ and $`n + 1`$ are refactorable.

Every step of the proof is formally verified in **Lean 4 (`v4.36.0`)** with **Mathlib (`v4.36.0`)**, with **zero `sorry`**, **zero `admit`**, **zero `native_decide`**, **zero compiler warnings** (`lake --wfail build`), no heartbeat or recursion-depth overrides, and strictly the three standard axioms `[propext, Classical.choice, Quot.sound]`.

### Headline Formalized Theorems

| Theorem | Lean 4 Statement | Mathematical Meaning |
| :--- | :--- | :--- |
| `RefactorableNumber.infinitely_many_consecutive_refactorable_pairs` | `{n : ℕ \| n.IsRefactorable ∧ (n + 1).IsRefactorable}.Infinite` | **Colton's Conjecture 2 (1999):** Infinitely many $`n \in \mathbb{N}`$ have both $`n`$ and $`n + 1`$ refactorable (verbatim target). |
| `RefactorableNumber.exists_consecutive_refactorable_gt` | `∀ r : ℕ, ∃ n : ℕ, r < n ∧ n.IsRefactorable ∧ (n + 1).IsRefactorable` | Effective quantitative form: arbitrarily large consecutive refactorable pairs exist. |
| `RefactorablePairs.exists_consecutive_refactorable_of_ge_25` | `∀ r : ℕ, 25 ≤ r → ∃ n : ℕ, r < n ∧ n.IsRefactorable ∧ (n + 1).IsRefactorable` | Core explicit construction producing a pair $`(n, n+1)`$ above $`r`$ for every $`r \ge 25`$. |
| `RefactorablePairs.exists_simultaneous_squarefree` | Simultaneous squarefreeness of 3 linear forms on `Finset.Icc 1 T` | Elementary union-bound sieve using $`\sum_{5 \le q < Q,\, q \text{ prime}} 1/q^2 < 1/8`$. |
| `RefactorablePairs.omega_bound` | `1 ≤ N → N < 2 ^ (6 * 2 ^ B) → N.primeFactors.card ≤ 2 ^ 30 + 2 ^ B / 5` | Elementary upper bound on the number of distinct prime factors $`\omega(N)`$. |

---

## Historical Context

Let $`\tau(n)`$ denote the number of positive divisors of $`n \ge 1`$, and let $`R(x) := |\{n \le x : \tau(n) \mid n\}|`$ be the counting function of refactorable numbers.

| Year | Authors | Result |
| :---: | :--- | :--- |
| 1985 | C. A. Spiro | Establishes the asymptotic formula for the counting function $`R(x)`$ of integers $`n \le x`$ satisfying $`\tau(n) \mid n`$. |
| 1990 | R. E. Kennedy & C. N. Cooper | Introduces the terminology $`\tau`$-numbers and proves by an elementary argument that their natural density is $`0`$. |
| 1999 | S. Colton | Independently introduces **refactorable numbers** ([OEIS A033950](https://oeis.org/A033950)) and formulates several conjectures, including that no three consecutive integers are refactorable, that $`R(n) \ge \pi(n)/2`$, and **Conjecture 2**: there exist infinitely many consecutive refactorable pairs $`(n, n+1)`$. |
| 2002 | J. Zelinsky | Proves that **no three consecutive integers** can all be refactorable, establishes $`R(n) \ge \pi(n)/2`$ for all sufficiently large $`n`$, and conjectures (Conjecture 32) that every arithmetic progression containing a refactorable number contains infinitely many. |
| **This work** | — | Proves **Colton's Conjecture 2 (1999)** unconditionally via an elementary 3-linear-form squarefree sieve and $`\omega`$-bound, showing that [OEIS A114617](https://oeis.org/A114617) is infinite. |

### Structural Motivation Behind the Construction

Notice why every consecutive refactorable pair $`(n, n + 1)`$ with $`n > 1`$ is heavily constrained in parity and square structure:
- Any odd refactorable integer $`M`$ must have odd divisor count $`\tau(M)`$, which occurs if and only if $`M`$ is a **perfect square**, $`M = m^2`$.
- For $`n > 1`$, two consecutive integers $`n, n + 1`$ have opposite parity, and by Zelinsky's parity analysis of $`m^2 + 1`$ modulo $`4`$ (specifically, $`m^2 + 1 \equiv 2 \pmod 4`$ for odd $`m`$, which forces $`2 \mid \tau(m^2 + 1)`$ while $`4 \nmid m^2 + 1`$, severely restricting $`\tau(m^2 + 1)`$), the natural infinite family takes the form $`(m^2 - 1, m^2)`$ with $`m`$ odd.
- Writing $`m = 3^e L_0`$ with $`L_0`$ squarefree and coprime to $`3`$ gives $`m^2 = 3^{2e} L_0^2`$, whose divisor count is $`(2e + 1) \cdot 3^{\omega(L_0)}`$. Choosing $`2e + 1 = 3^r`$ turns $`\tau(m^2)`$ into a **pure power of $`3`$**, namely $`3^{r + \omega(L_0)}`$, which automatically divides $`3^{2e} \mid m^2`$ as soon as $`r + \omega(L_0) \le 2e`$.
- Simultaneously, forcing $`m - 1 = 2^A L_1`$ and $`m + 1 = 2 L_2`$ with $`A + 2 = 2^B`$ and $`L_1, L_2`$ odd, squarefree, and coprime gives $`m^2 - 1 = 2^{2^B - 1} L_1 L_2`$, whose divisor count is a **pure power of $`2`$**, namely $`2^{B + \omega(L_1) + \omega(L_2)}`$, which automatically divides $`2^{2^B - 1} \mid m^2 - 1`$ as soon as $`B + \omega(L_1) + \omega(L_2) \le 2^B - 1`$.

The entire proof therefore reduces to ensuring that $`L_0, L_1, L_2`$ are simultaneously squarefree while growing slowly enough that $`\omega(L_j)`$ stays far below the exponents $`2e`$ and $`2^B - 1`$. Because the target exponents grow **exponentially** in $`r`$ (roughly $`3^r`$) while $`\omega(L_j)`$ can be bounded linearly in $`2^B`$ with a tiny constant factor ($`1/5`$), no analytic prime number theory or Selberg sieve is needed—an elementary union bound over primes $`5 \le q < Q`$ suffices with massive room to spare.

---

## Complete Elementary Proof

We prove that for every integer $`r \ge 25`$, there exists an integer $`n > r`$ such that both $`n`$ and $`n + 1`$ are refactorable. Fix any $`r \ge 25`$.

### Step 1. Parameter Selection

Let $`B := \lfloor \log_2(3^r) \rfloor + 1 \in \mathbb{N}`$ be the unique integer satisfying

```math
2^{B-1} < 3^r < 2^B.
```

(Equality $`2^{B-1} = 3^r`$ is impossible because $`3^r`$ is odd and $`B - 1 \ge 1`$.) Since $`3^{25} = 847{,}288{,}609{,}443 > 549{,}755{,}813{,}888 = 2^{39}`$, we have $`B \ge 40`$. Moreover $`2^r < 3^r < 2^B`$, so $`r < B`$.

Set

```math
e := \frac{3^r - 1}{2} \in \mathbb{N}, \qquad A := 2^B - 2 \in \mathbb{N}.
```

Then:
- $`2e = 3^r - 1 \ge 2^{B-1}`$ and $`2e + 1 = 3^r`$, with $`e \ge 1`$.
- Because $`3^r < 2^B`$, we have $`2(e + 1) = 3^r + 1 \le 2^B = 2 \cdot 2^{B-1}`$, so $`e + 1 \le 2^{B-1}`$. Consequently,

```math
3^{e+1} \le 3^{2^{B-1}} < 4^{2^{B-1}} = 2^{2^B}.
```

- Since $`B \ge 40`$, we have $`A = 2^B - 2 \ge 2^{40} - 2 \ge 6`$, $`A + 1 = 2^B - 1`$, and $`A + 2 = 2^B`$.

### Step 2. Chinese Remainder Construction

Since $`\gcd(3^e, 2^{A+1}) = 1`$, there exists $`u_0 \in \{0, \dots, 2^{A+1} - 1\}`$ such that

```math
3^e u_0 \equiv 1 + 2^A \pmod{2^{A+1}}.
```

Since $`\gcd(3, 2^{A+1}) = 1`$, the Chinese Remainder Theorem yields a unique integer $`c_0 \in \{0, \dots, 3 \cdot 2^{A+1} - 1\}`$ satisfying

```math
c_0 \equiv 1 \pmod 3, \qquad c_0 \equiv u_0 \pmod{2^{A+1}}.
```

From $`c_0 \equiv 1 \pmod 3`$ we get $`1 \le c_0 < 3 \cdot 2^{A+1}`$, and from $`3^e c_0 \equiv 1 + 2^A \pmod{2^{A+1}}`$ we write $`q := \lfloor 3^e c_0 / 2^{A+1} \rfloor`$ so that

```math
3^e c_0 = 2^{A+1} q + 1 + 2^A.
```

In particular, $`3^e c_0`$ is odd, hence $`c_0`$ is odd. Now define

```math
k_1 := 2q + 1 = \frac{3^e c_0 - 1}{2^A}, \qquad k_2 := 2^A q + 2^{A-1} + 1 = \frac{3^e c_0 + 1}{2}.
```

Immediately from these expressions:
- $`2^A k_1 + 1 = 3^e c_0`$ and $`2 k_2 = 3^e c_0 + 1`$.
- Both $`k_1`$ and $`k_2`$ are odd positive integers (since $`A \ge 6 \ge 2`$, both $`2^A`$ and $`2^{A-1}`$ are even).
- Upper bounds on $`k_1`$ and $`k_2`$:

```math
2^A k_1 < 3^e c_0 < 3^e \cdot 3 \cdot 2^{A+1} = 2^A \cdot 2 \cdot 3^{e+1} \implies k_1 < 2 \cdot 3^{e+1},
```

```math
2 k_2 = 3^e c_0 + 1 < 3^e (c_0 + 1) \le 3^e \cdot 3 \cdot 2^{A+1} = 2 \cdot 2^A \cdot 3^{e+1} \implies k_2 < 2^A \cdot 3^{e+1},
```

where $`3^e c_0 + 1 < 3^e(c_0 + 1)`$ uses $`3^e \ge 3 > 1`$.

### Step 3. Three Linear Forms and Exact Identities

Set

```math
T := 2^{4 \cdot 2^B}, \qquad Q := 2^{3 \cdot 2^B}.
```

For $`t \in \{1, \dots, T\}`$, define the three linear forms

```math
L_0(t) := c_0 + 3 \cdot 2^{A+1} t, \qquad L_1(t) := k_1 + 2 \cdot 3^{e+1} t, \qquad L_2(t) := k_2 + 2^A \cdot 3^{e+1} t,
```

and set $`m(t) := 3^e L_0(t)`$. Direct algebraic expansion gives:

1. **Factorizations of $`m(t) \pm 1`$ and $`m(t)^2 - 1`$:**

```math
m(t) = 2^A L_1(t) + 1, \qquad m(t) + 1 = 2 L_2(t), \qquad L_2(t) = 2^{A-1} L_1(t) + 1.
```

Consequently,

```math
2^{2^B - 1} L_1(t) L_2(t) + 1 = 2^{A+1} L_1(t) L_2(t) + 1 = m(t)^2 = 3^{2e} L_0(t)^2.
```

2. **Pairwise coprimality of $`L_1(t)`$ and $`L_2(t)`$:** Since $`L_2(t) = 2^{A-1} L_1(t) + 1`$, we have $`\gcd(L_1(t), L_2(t)) = 1`$.
3. **Coprimality to $`2`$ and $`3`$:**
   - Because $`c_0, k_1, k_2`$ are odd and all three slopes $`b_0 = 3 \cdot 2^{A+1}`$, $`b_1 = 2 \cdot 3^{e+1}`$, $`b_2 = 2^A \cdot 3^{e+1}`$ are even, $`2 \nmid L_j(t)`$ for all $`j \in \{0, 1, 2\}`$.
   - Since $`L_0(t) \equiv c_0 \equiv 1 \pmod 3`$, we have $`3 \nmid L_0(t)`$.
   - Since $`3 \mid 3^e \mid m(t)`$, the identities $`m(t) = 2^A L_1(t) + 1`$ and $`2 L_2(t) = m(t) + 1`$ imply $`3 \nmid L_1(t)`$ and $`3 \nmid L_2(t)`$.
4. **Slope coprimality:** Each slope $`b_j`$ is a product of powers of $`2`$ and $`3`$, so $`\gcd(b_j, q) = 1`$ (and hence $`\gcd(b_j, q^2) = 1`$) for every prime $`q \ge 5`$.
5. **Size bounds:** For every $`t \in \{1, \dots, T\}`$, we have $`t + 1 \le 2T`$, and using $`c_0 < b_0`$, $`k_1 < b_1`$, $`k_2 < b_2`$, $`3^{e+1} < 2^{2^B}`$, and $`A = 2^B - 2`$:

```math
L_0(t) < 3 \cdot 2^{A+1} (2T) < 4 \cdot 2^{2^B - 1} \cdot 2 \cdot 2^{4 \cdot 2^B} = 2^{5 \cdot 2^B + 2} < 2^{6 \cdot 2^B} = Q^2,
```

```math
L_1(t) < 2 \cdot 3^{e+1} (2T) < 2 \cdot 2^{2^B} \cdot 2 \cdot 2^{4 \cdot 2^B} = 2^{5 \cdot 2^B + 2} < 2^{6 \cdot 2^B} = Q^2,
```

```math
L_2(t) < 2^A \cdot 3^{e+1} (2T) < 2^{2^B - 2} \cdot 2^{2^B} \cdot 2 \cdot 2^{4 \cdot 2^B} = 2^{6 \cdot 2^B - 1} < 2^{6 \cdot 2^B} = Q^2.
```

### Step 4. Simultaneous Squarefreeness via Elementary Union Bound

> **Lemma 1 (`sum_inv_sq_primes_lt_one_eighth`).** For every $`Q \in \mathbb{N}`$,

```math
\sum_{\substack{5 \le q < Q \\ q \text{ prime}}} \frac{1}{q^2} < \frac{1}{8}.
```

*Proof.* Every prime $`q \ge 5`$ is either $`5`$, $`7`$, or an odd integer $`2m + 11`$ with $`m \ge 0`$. Using the identity

```math
\frac{1}{2(2m + 9)} - \frac{1}{2(2m + 11)} - \frac{1}{(2m + 11)^2} = \frac{2}{(2m + 9)(2m + 11)^2} > 0,
```

induction on $`M`$ gives the telescoping bound

```math
\sum_{m = 0}^{M - 1} \frac{1}{(2m + 11)^2} \le \frac{1}{18} - \frac{1}{2(2M + 9)} < \frac{1}{18}.
```

Therefore,

```math
\sum_{\substack{5 \le q < Q \\ q \text{ prime}}} \frac{1}{q^2} < \frac{1}{25} + \frac{1}{49} + \frac{1}{18} = \frac{2557}{22050} < \frac{1}{8}. \quad \square
```

> **Lemma 2 (`card_filter_dvd_linear_le`).** If $`\gcd(b, m) = 1`$, then

```math
\left|\{t \in \{1, \dots, T\} : m \mid a + b t\}\right| \le \left\lfloor \frac{T}{m} \right\rfloor + 1.
```

*Proof.* If $`t_1, t_2 \in \{1, \dots, T\}`$ both satisfy $`m \mid a + b t_i`$, then $`m \mid b(t_2 - t_1)`$ and hence $`m \mid t_2 - t_1`$, so $`t_1 \bmod m = t_2 \bmod m`$. Consequently the map $`t \mapsto \lfloor t / m \rfloor`$ is injective on this set and takes values in $`\{0, 1, \dots, \lfloor T/m \rfloor\}`$, which has cardinality $`\lfloor T/m \rfloor + 1`$. $`\square`$

> **Proposition 3 (`exists_simultaneous_squarefree`).** There exists $`t \in \{1, \dots, T\}`$ such that $`L_0(t), L_1(t), L_2(t)`$ are simultaneously squarefree.

*Proof.* For each $`j \in \{0, 1, 2\}`$ and $`t \in \{1, \dots, T\}`$, since $`0 < L_j(t) < Q^2`$ and $`2, 3 \nmid L_j(t)`$, if $`L_j(t)`$ is not squarefree then $`q^2 \mid L_j(t)`$ for some prime $`q \in [5, Q)`$. By Lemma 2 (with $`m = q^2`$, since $`\gcd(b_j, q^2) = 1`$), the number of $`t \in \{1, \dots, T\}`$ for which $`L_j(t)`$ fails to be squarefree is at most

```math
\sum_{\substack{5 \le q < Q \\ q \text{ prime}}} \left(\left\lfloor \frac{T}{q^2} \right\rfloor + 1\right) \le T \sum_{\substack{5 \le q < Q \\ q \text{ prime}}} \frac{1}{q^2} + Q < \frac{T}{8} + Q.
```

Since $`B \ge 40`$, we have $`24 Q = 24 \cdot 2^{3 \cdot 2^B} \le 2^{5 + 3 \cdot 2^B} \le 2^{4 \cdot 2^B} = T`$, i.e., $`3Q \le T/8`$. Taking the union bound over $`j \in \{0, 1, 2\}`$, the total number of $`t \in \{1, \dots, T\}`$ for which at least one $`L_j(t)`$ fails to be squarefree is strictly less than

```math
3 \left(\frac{T}{8} + Q\right) \le \frac{3}{8} T + \frac{1}{8} T = \frac{1}{2} T < T.
```

Hence at least one $`t \in \{1, \dots, T\}`$ makes $`L_0(t), L_1(t), L_2(t)`$ simultaneously squarefree. $`\square`$

### Step 5. Elementary $`\omega`$-Bound and Verification of Refactorability

> **Lemma 4 (`omega_bound`).** For any integer $`1 \le N < 2^{6 \cdot 2^B}`$, the number $`\omega(N)`$ of distinct prime factors of $`N`$ satisfies

```math
\omega(N) \le 2^{30} + \left\lfloor \frac{2^B}{5} \right\rfloor.
```

*Proof.* Partition the prime factors of $`N`$ into $`S_{\mathrm{small}} := \{p \mid N : p \le 2^{30}\}`$ and $`S_{\mathrm{large}} := \{p \mid N : p > 2^{30}\}`$. Clearly $`|S_{\mathrm{small}}| \le 2^{30}`$. Writing $`s := |S_{\mathrm{large}}|`$, every $`p \in S_{\mathrm{large}}`$ satisfies $`2^{30} \le p`$, so

```math
2^{30 s} = (2^{30})^s \le \prod_{p \in S_{\mathrm{large}}} p \le \prod_{p \mid N} p \le N < 2^{6 \cdot 2^B}.
```

Hence $`30 s < 6 \cdot 2^B`$, i.e., $`5 s < 2^B`$, so $`s \le \lfloor 2^B / 5 \rfloor`$. Adding the two bounds yields $`\omega(N) = |S_{\mathrm{small}}| + s \le 2^{30} + \lfloor 2^B / 5 \rfloor`$. $`\square`$

Now let $`t \in \{1, \dots, T\}`$ be chosen from Proposition 3, and define

```math
n := 2^{2^B - 1} L_1(t) L_2(t), \qquad n + 1 = 3^{2e} L_0(t)^2.
```

First, $`r < B \le 2^B - 1 < 2^{2^B - 1} \le n`$, so $`n > r \ge 25`$.
Second, for all $`B \ge 40`$, induction gives $`5(B + 1) \le 2^B`$ (base case $`5 \cdot 41 = 205 \le 2^{40}`$), and $`10 \cdot 2^{30} < 2^{34} < 2^{40} \le 2^B`$.
By Lemma 4, each $`L_j(t)`$ ($`j \in \{0, 1, 2\}`$) satisfies $`\omega(L_j(t)) \le 2^{30} + \lfloor 2^B / 5 \rfloor`$.

1. **Refactorability of** $`n`$: Because $`L_1(t)`$ and $`L_2(t)`$ are odd, squarefree, and coprime,

```math
\tau(n) = (2^B - 1 + 1) \cdot 2^{\omega(L_1(t))} \cdot 2^{\omega(L_2(t))} = 2^{B + \omega(L_1(t)) + \omega(L_2(t))}.
```

Multiplying the exponent inequality by $`5`$:

```math
5\bigl(B + \omega(L_1(t)) + \omega(L_2(t)) + 1\bigr) \le 5(B + 1) + 10 \cdot 2^{30} + 2 \cdot 2^B \le 2^B + 2^B + 2 \cdot 2^B = 4 \cdot 2^B \le 5 \cdot 2^B,
```

so $`B + \omega(L_1(t)) + \omega(L_2(t)) \le 2^B - 1`$, and therefore $`\tau(n) \mid 2^{2^B - 1} \mid n`$.

2. **Refactorability of** $`n + 1`$: Because $`L_0(t)`$ is squarefree and coprime to $`3`$, and $`2e + 1 = 3^r`$,

```math
\tau(n + 1) = (2e + 1) \cdot 3^{\omega(L_0(t))} = 3^{r + \omega(L_0(t))}.
```

Using $`r < B`$ and $`2^{B-1} \le 2e`$ (so $`5 \cdot 2^B = 10 \cdot 2^{B-1} \le 10 \cdot 2e`$):

```math
10\bigl(r + \omega(L_0(t))\bigr) \le 10 B + 10 \cdot 2^{30} + 2 \cdot 2^B \le 2 \cdot 2^B + 2^B + 2 \cdot 2^B = 5 \cdot 2^B \le 10 \cdot 2e,
```

so $`r + \omega(L_0(t)) \le 2e`$, and therefore $`\tau(n + 1) \mid 3^{2e} \mid n + 1`$.

Since $`r \ge 25`$ was arbitrary and $`n > r`$, there exist infinitely many consecutive refactorable pairs $`(n, n + 1)`$. $`\blacksquare`$

---

## Explicit Numerical Examples

Although the unconditional asymptotic proof starts at $`r = 25`$ ($`B \ge 40`$) so that the elementary union bound and $`\omega`$-bound require no numerical case work, the exact same algebraic CRT construction already produces concrete consecutive refactorable pairs for small parameters $`(e, A)`$.

### Smallest Consecutive Refactorable Pairs ([OEIS A114617](https://oeis.org/A114617))

| $`n`$ | Factorization of $`n`$ | $`\tau(n)`$ | $`n / \tau(n)`$ | $`n + 1`$ | Factorization of $`n + 1`$ | $`\tau(n + 1)`$ | $`(n + 1) / \tau(n + 1)`$ |
| ---: | :--- | ---: | ---: | ---: | :--- | ---: | ---: |
| $`1`$ | $`1`$ | $`1`$ | $`1`$ | $`2`$ | $`2`$ | $`2`$ | $`1`$ |
| $`8`$ | $`2^3`$ | $`4`$ | $`2`$ | $`9`$ | $`3^2`$ | $`3`$ | $`3`$ |
| $`1{,}520`$ | $`2^4 \cdot 5 \cdot 19`$ | $`20`$ | $`76`$ | $`1{,}521`$ | $`3^2 \cdot 13^2`$ | $`9`$ | $`169`$ |
| $`50{,}624`$ | $`2^6 \cdot 7 \cdot 113`$ | $`28`$ | $`1{,}808`$ | $`50{,}625`$ | $`3^4 \cdot 5^4`$ | $`25`$ | $`2{,}025`$ |
| $`62{,}000`$ | $`2^4 \cdot 5^3 \cdot 31`$ | $`40`$ | $`1{,}550`$ | $`62{,}001`$ | $`3^2 \cdot 83^2`$ | $`9`$ | $`6{,}889`$ |
| $`103{,}040`$ | $`2^7 \cdot 5 \cdot 7 \cdot 23`$ | $`64`$ | $`1{,}610`$ | $`103{,}041`$ | $`3^2 \cdot 107^2`$ | $`9`$ | $`11{,}449`$ |

The first three pairs $`(1, 2)`$, $`(8, 9)`$, and $`(1520, 1521)`$ are also verified directly in [`RefactorablePairs/Main.lean`](RefactorablePairs/Main.lean).

### Concrete Pairs Generated by the Construction

#### Example 1: $`(6{,}679{,}629{,}440,\; 6{,}679{,}629{,}441)`$

Taking $`e = 4`$ ($`2e + 1 = 3^2`$) and $`A = 6`$ ($`A + 2 = 2^3`$, $`B = 3`$), the CRT congruence $`c_0 \equiv 1 \pmod 3`$, $`3^4 c_0 \equiv 1 + 2^6 = 65 \pmod{128}`$ gives

```math
c_0 = 241, \qquad k_1 = 305, \qquad k_2 = 9{,}761.
```

At $`t = 2`$:
- $`L_0(2) = 241 + 384 \cdot 2 = 1{,}009`$ (prime, so $`\omega(L_0) = 1`$),
- $`L_1(2) = 305 + 486 \cdot 2 = 1{,}277`$ (prime, so $`\omega(L_1) = 1`$),
- $`L_2(2) = 9{,}761 + 15{,}552 \cdot 2 = 40{,}865 = 5 \cdot 11 \cdot 743`$ (squarefree, $`\omega(L_2) = 3`$),
- $`m(2) = 3^4 \cdot 1{,}009 = 81{,}729`$, with $`m(2) - 1 = 2^6 \cdot 1{,}277`$ and $`m(2) + 1 = 2 \cdot 5 \cdot 11 \cdot 743`$.

This produces the consecutive refactorable pair:

```math
n = 6{,}679{,}629{,}440 = 2^7 \cdot 5 \cdot 11 \cdot 743 \cdot 1{,}277, \qquad \tau(n) = 8 \cdot 2^4 = 128 = 2^7 \mid n \quad (n / 128 = 52{,}184{,}605),
```

```math
n + 1 = 6{,}679{,}629{,}441 = 3^8 \cdot 1{,}009^2, \qquad \tau(n + 1) = 9 \cdot 3 = 27 = 3^3 \mid n + 1 \quad ((n + 1) / 27 = 247{,}393{,}683).
```

#### Example 2: $`(116{,}576{,}439{,}861{,}248,\; 116{,}576{,}439{,}861{,}249)`$

Applying the exact parameter rule $`2^{B-1} < 3^r < 2^B`$ at $`r = 2`$ gives $`B = 4`$, $`e = (3^2 - 1)/2 = 4`$, and $`A = 2^4 - 2 = 14`$. Solving $`c_0 \equiv 1 \pmod 3`$ and $`3^4 c_0 \equiv 1 + 2^{14} \pmod{2^{15}}`$ yields

```math
c_0 = 34{,}993, \qquad k_1 = 173, \qquad k_2 = 1{,}417{,}217.
```

At $`t = 1`$ (note that $`t = 0`$ also already works, yielding $`n = 8{,}034{,}010{,}431{,}488 = 2^{15} \cdot 173 \cdot 1{,}417{,}217`$ and $`n + 1 = 3^8 \cdot 7^2 \cdot 4{,}999^2`$):
- $`L_0(1) = 34{,}993 + 3 \cdot 2^{15} = 133{,}297 = 17 \cdot 7{,}841`$ (squarefree, $`\omega(L_0) = 2`$),
- $`L_1(1) = 173 + 2 \cdot 3^5 = 659`$ (prime, $`\omega(L_1) = 1`$),
- $`L_2(1) = 1{,}417{,}217 + 2^{14} \cdot 3^5 = 5{,}398{,}529`$ (prime, $`\omega(L_2) = 1`$),
- $`m(1) = 3^4 \cdot 133{,}297 = 10{,}797{,}057`$, with $`m(1) - 1 = 2^{14} \cdot 659`$ and $`m(1) + 1 = 2 \cdot 5{,}398{,}529`$.

This yields the consecutive refactorable pair:

```math
n = 116{,}576{,}439{,}861{,}248 = 2^{15} \cdot 659 \cdot 5{,}398{,}529, \qquad \tau(n) = 16 \cdot 2^2 = 64 = 2^6 \mid n \quad (n / 64 = 1{,}821{,}506{,}872{,}832),
```

```math
n + 1 = 116{,}576{,}439{,}861{,}249 = 3^8 \cdot 17^2 \cdot 7{,}841^2, \qquad \tau(n + 1) = 9 \cdot 3^2 = 81 = 3^4 \mid n + 1 \quad ((n + 1) / 81 = 1{,}439{,}215{,}306{,}929).
```

---

## Formalization Architecture & Verification

### Module Dependency Structure

```mermaid
flowchart LR
    Defs["RefactorablePairs.Defs"] --> Main["RefactorablePairs.Main"]
    Sieve["RefactorablePairs.SquarefreeSieve"] --> Main
    Omega["RefactorablePairs.OmegaBound"] --> Main
    Defs --> Root["RefactorablePairs"]
    Sieve --> Root
    Omega --> Root
    Main --> Root
```

| Module | Lines | Contents |
| :--- | ---: | :--- |
| [`RefactorablePairs/Defs.lean`](RefactorablePairs/Defs.lean) | 75 | Verbatim `Nat.IsRefactorable`, `instDecidablePredIsRefactorable`, and basic refactorability API matching `FormalConjecturesForMathlib/NumberTheory/Refactorable.lean`. |
| [`RefactorablePairs/SquarefreeSieve.lean`](RefactorablePairs/SquarefreeSieve.lean) | 319 | Telescoping prime reciprocal-square bound (`sum_inv_sq_primes_lt_one_eighth`), linear congruence counting lemma (`card_filter_dvd_linear_le`), and simultaneous 3-linear-form squarefree sieve (`exists_simultaneous_squarefree`). |
| [`RefactorablePairs/OmegaBound.lean`](RefactorablePairs/OmegaBound.lean) | 140 | Elementary prime-factor count bound (`omega_bound`) and exact divisor-count formulas for squarefree numbers, their squares, $`3^{2e} L_0^2`$, and $`2^k L_1 L_2`$. |
| [`RefactorablePairs/Main.lean`](RefactorablePairs/Main.lean) | 523 | CRT construction (`exists_crt_c0`), core construction (`exists_consecutive_refactorable_of_ge_25`), small sanity theorems, `exists_consecutive_refactorable_gt`, and verbatim headline theorem `RefactorableNumber.infinitely_many_consecutive_refactorable_pairs`. |
| [`RefactorablePairs.lean`](RefactorablePairs.lean) | 21 | Root library barrel import. |

### Lean 4 Verification Guarantees

- **Zero `sorry` / `admit`**: Every lemma and theorem is completely proved.
- **Zero `native_decide`**: No external evaluator or compiler trust assumptions.
- **Zero option overrides**: Compiles with default `maxHeartbeats` and `maxRecDepth` and zero linter suppressions; every file uses `module` and every proof module uses `@[expose] public section` with targeted Mathlib submodule imports only.
- **Zero warnings**: Passes `lake --wfail build` cleanly with `autoImplicit = false` and `relaxedAutoImplicit = false`.
- **Standard axioms only**: Exact `#print axioms` output for every main declaration:

```text
'RefactorableNumber.infinitely_many_consecutive_refactorable_pairs' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorableNumber.exists_consecutive_refactorable_gt' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorablePairs.exists_consecutive_refactorable_of_ge_25' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorablePairs.exists_simultaneous_squarefree' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorablePairs.sum_inv_sq_primes_lt_one_eighth' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorablePairs.card_filter_dvd_linear_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorablePairs.omega_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorableNumber.isRefactorable_one_and_two' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorableNumber.isRefactorable_eight_and_nine' depends on axioms: [propext, Classical.choice, Quot.sound]
'RefactorableNumber.isRefactorable_1520_and_1521' depends on axioms: [propext, Classical.choice, Quot.sound]
```

### Building & Reproducing Locally

Requires [elan](https://github.com/leanprover/elan) with Lean `v4.36.0` (configured automatically via `lean-toolchain`) and Mathlib `v4.36.0`:

```bash
lake exe cache get
lake --wfail build
```

To audit axioms directly after building:

```bash
lake env lean --stdin <<'EOF'
import RefactorablePairs
#print axioms RefactorableNumber.infinitely_many_consecutive_refactorable_pairs
#print axioms RefactorableNumber.exists_consecutive_refactorable_gt
#print axioms RefactorablePairs.exists_consecutive_refactorable_of_ge_25
#print axioms RefactorablePairs.exists_simultaneous_squarefree
#print axioms RefactorablePairs.omega_bound
EOF
```

---

## References

- S. Colton, *Refactorable numbers—a machine invention*, J. Integer Seq. **2** (1999), Art. 99.1.2.
- R. E. Kennedy and C. N. Cooper, *Tau numbers, natural density, and Hardy and Wright's theorem 437*, Int. J. Math. Math. Sci. **13** (1990), no. 2, 383–386.
- OEIS Foundation Inc., *The On-Line Encyclopedia of Integer Sequences*, [A033950](https://oeis.org/A033950) (refactorable numbers) and [A114617](https://oeis.org/A114617) (numbers $`n`$ such that both $`n`$ and $`n+1`$ are refactorable).
- C. A. Spiro, *How often is the number of divisors of* $`n`$ *a divisor of* $`n`$?, J. Number Theory **21** (1985), no. 1, 81–100.
- J. Zelinsky, *Tau numbers: a partial proof of a conjecture and other results*, J. Integer Seq. **5** (2002), Art. 02.2.8.

## License

Apache License 2.0 — see [LICENSE](LICENSE).
