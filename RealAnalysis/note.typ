#import "../math_variables_lib.typ": *

#let title = "Real Analysis"
#let author = "Jason Chang"
#let email = "jason5738867@gmail.com"
#let show-solutions = true

#set heading(numbering: "1.1.1")

#set page(
    paper: "a4",
    margin: (top: 2.2cm, bottom: 2.2cm, left: 2.2cm, right: 2.2cm),
    header: context [
        #align(center)[
            #title
        ]
    ],
    footer: context [
        #align(center)[
            #current-chapter-title()
            #h(1fr)
            Page #counter(page).display(
                "1/1",
                both: true,
            )
        ]
    ]
)

#set par(justify: true)
#set text(lang: "en")
#show link: underline
#show strong: it => text(weight: "bold")[#it]

#show heading.where(level: 1): it => {
    c-ch.step()
    c-sch.update(0)
    c-thm.update(0)
    c-lem.update(0)
    c-prp.update(0)
    c-cor.update(0)
    c-def.update(0)
    c-ex.update(0)
    c-exr.update(0)
    it
}

#show heading.where(level: 2): it => {
    c-sch.step()
    c-thm.update(0)
    c-lem.update(0)
    c-prp.update(0)
    c-cor.update(0)
    c-def.update(0)
    c-ex.update(0)
    c-exr.update(0)
    it
}

#align(center)[
    #set text(size: 24pt, weight: "bold")
    #title

    #set text(size: 12pt)
    #author , #email
]

#set math.mat(delim: "[")
#set math.vec(delim: "[")

#outline(title: "Contents")

#c-ch.update(0)

#pagebreak()

= The Natural Numbers

== The Peano Axioms

#axiom(title: "Peano Axioms", [
    we denote the *successor* of number $n$ as $S(n)$ \
    we denote the *define* notation as $:=$ \
    let $bb(N)$ be the set of *natural number*
    + $0 in bb(N)$
    + $tack n in bb(N) -> S(n) in bb(N)$
    + $forall n in bb(N) s0 (S(n) != 0)$
    + $forall n, m in bb(N) s0 ((n != m) -> (S(n) != S(m)))$
    + let $P(n)$ be any property of $n in bb(N)$, $tack P(0) and (P(n) -> P(S(n))) => s0 tack forall n in bb(N) s0 P(n)$
]) <peano_axioms>

== Addition

#definition(title: "addition of natural numbers", [
    let $n, m in NN$ then
    + $0 + m := m$
    + $S(n) + m := S(n + m)$
]) <addition_n_definition>

#lemma([
    $forall n in NN s0 n + 0 = n$
]) <add_zero_eq_lemma>

#lemma([
    $forall n, m in NN s0 n + S(m) = S(n + m)$
]) <reverse_add_succ_lemma>

#proposition(title: "addition is commutative", [
    $forall n, m in NN s0 n + m = m + n$
]) <add_comm_proposition>

#proposition(title: "addition is associative", [
    $forall a, b, c in NN h0 (a + b) + c = a + (b + c)$
]) <add_asso_proposition>

#proposition(title: "cancellation law", [
    let $a, b, c in NN in.rev a + b = a + c$ then $b = c$
]) <cancellation_law_proposition>

#definition(title: "positive natural numbers", [
    let $n in NN$ then $n$ is *positive* iff $n != 0$
]) <positive_natural_number_definition>

#proposition([
    let $a in NN$ be positive, let $b in NN$, then $a + b$ is positive
]) <pos_plus_n_pos_proposition>

#corollary([
    let $a, b in NN in.rev a + b = 0$ then $a = b = 0$
]) <n_plus_n_eq_zero_corollary>

#lemma([
    let $a in NN$ be positive, then $existsunique b in NN in.rev S(b) = a$
]) <exist_unique_predecessor_pos_lemma>

#definition(title: "ordering of natural number", [
    let $n, m in NN$, then denote $n$ is *greater than* $m$ as $n >= m$ or $m <= n$ iff $exists a in NN in.rev n = m + a$

    denote $n$ is *strictly greater than* $m$ as $n > m$ or $m < n$ iff $n != m and n >= m$
]) <ordering_n_definition>

#proposition([
    let $a, b, c in NN$, then
    + (*reflexive*) $a >= a$
    + (*transistive*) $a >= b and b >= c => a >= c$
    + (*anti-symmetric*) $a >= b and b >= a => a = b$
    + (*addition preserves order*) $a >= b <=> a + c >= b + c$
    + $a < b <=> S(a) <= b$
    + $a < b <=> exists d in NN "be positive such that" b = a + d$
]) <basic_properties_n_ordering_proposition>

#proposition(title: "trichotomy of order for natural numbers", [
    let $a, b in NN$ then exactly one of below is true
    - $a > b$
    - $a = b$
    - $a < b$
]) <trichotomy_order_n_proposition>

#proposition(title: "strong principle of induction", [
    let $m_0 in NN$, let $P(m)$ be property pretaining to $m in NN$

    if $forall m in NN s0 m >= m_0$ we have $tack P(m')$ with $m_0 <= m' < m -> P(m)$ then we can conclude \ $forall m in NN s0 m >= m_0 tack P(m)$
]) <strong_principle_induction_proposition>

#proposition(title: "principle of backward induction", [
    let $n, m in NN$, let $P(m)$ be property pretaining to $m$

    $(tack P(S(m)) -> P(m)) and P(n) => forall m in NN s0 m <= n tack P(m)$
]) <principle_backward_induction_proposition>

== Multiplication

#definition(title: "multiplication of natura numbers", [
    let $n, m in NN$, then define *multiplication* that
    - $0 times m := 0$
    - $S(n) times m := (n times m) + m$
    and we abreviate $n times m$ as $n m$
]) <multiplication_n_definition>

#lemma(title: "multiplicaiton is commutative", [
    let $n, m in NN$ then $n times m = m times n$
]) <mul_n_commutative_lemma>

#lemma([
    let $n, m in NN suchthat n times m = 0 => n = 0 or m = 0$
]) <pos_no_zero_divisor_lemma>

#proposition(title: "distributive law", [
    let $a, b, c in NN$, then
    - $a (b + c) = a b + a c$
    - $(b + c) a = b a + c a$
]) <distributive_law_n_proposition>

#proposition(title: "multiplication is associative", [
    let $a, b, c in NN$, then $(a times b) times c = a times (b times c)$
]) <mul_n_associative_proposition>

#proposition(title: "multiplication preserves order", [
    let $a, b, c in NN suchthat a < b, s0 c != 0$ then $a c < b c$
]) <mul_n_preserve_order_proposition>

#corollary(title: "cancellation law", [
    let $a, b, c in NN suchthat a c = b c and c != 0$ then $a = b$
]) <mul_cancellation_law_corollary>

#proposition(title: "Euclidean algorithm", [
    let $n, q in NN$, $q$ be positive, then $exists m, r in NN suchthat 0 <= r < q s0 and s0 n = m q + r$
]) <euclidean_algorithm_proposition>

#definition(title: "exponentiation of natural numbers", [
    let $n, m in NN$, then define *exponentiation*
    - $m^0 := 1$ and $0^0 := 1$
    - $m^(S(n)) := m^n times m$
]) <exponentiation_n_definition>

#pagebreak()

= Set Theory

== Fundamentals

#axiom(title: "sets are objects", [
    if $A$ is a *set*, then $A$ is also an *object*
]) <set_object_axiom>

#definition(title: "equality of sets", [
    let $A, B$ be sets, then $A = B$ iff $forall x (x in A -> x in B) and forall x (x in B -> x in A)$
]) <set_equality_definition>

#axiom(title: "empty set", [
    there exists a set $emptyset$, called *empty set*, contains no element, thus for every object $x$ we have $x in.not emptyset$

    set which is not $emptyset$ is *non-empty set*
]) <empty_set_axiom>

#lemma(title: "single choice", [
    let $A$ be non-empty, then there exists an object $x$ such that $x in A$
]) <single_choice_exists_non_empty_lemma>

#axiom(title: "singleton sets and pair sets", [
    let $a, b$ be objects, then $exists {a}$ as a set with only $a$ for every object, which is a *singleton set*

    $exists {a, b}$ as a set with only $a$ and $b$ for every pair of objects, which is a *pair set*

    then $y in {a} <=> y = a$ and $y in {a, b} <=> y = a or y = b$
]) <singleton_pair_set_axiom>

#axiom(title: "pairwise union", [
    let $A, B$ be any sets, then $exists A union B$ called *union* of $A$ and $B$, define as
    $
        x in A union B <==> (x in A or x in B)
    $
]) <pairwise_union_set_axiom>

#lemma([
    let $a, b$ be objects, then ${a, b} = {a} union {b}$ \
    let $A, B, C$ be sets, then
    - $A union B = B union A$ (commutative)
    - $(A union B) union C = A union (B union C)$ (associative)
]) <union_comm_asso_lemma>

#definition(title: "subsets", [
    let $A, B$ be sets, then $A$ is *subset* of $B$ denoted as $A subset B$ iff $forall x (x in A -> x in B)$

    $A$ is a *proper subset* of $B$ denoted as $A subset.neq B$ if $A subset B and A != B$
]) <subset_definition>

#proposition(title: "sets are partially orderd by set inclusion", [
    let $A, B, C$ be sets
    + $A subset B and B subset C => A subset C$
    + $A subset B and B subset A => A = B$
    + $A subset.neq B and B subset.neq C => A subset.neq C$
]) <set_partial_order_inclusion_proposition>

#axiom(title: "axiom of specification", [
    let $A$ be set, for each $x in A$ let $P(x)$ be property pertaining to $x$, then $exists {x in A | P(x)}$
]) <specification_set_axiom>

#definition(title: "intersections", [
    let $A, B$ be set, then define *intersection*
    $
        A inter B := {x | x in A and x in B}
    $
    and $A, B$ are *disjoint* if $A inter B = emptyset$
]) <set_intersection_definition>

#definition(title: "difference sets", [
    let $A, B$ be sets, then denote *difference* as $A - B$ or $A \\ B$
    $
        A \\ B := {x | x in A and x in.not B}
    $
]) <difference_set_definition>

#proposition(title: "sets form a boolean algebra", [
    let $A, B, C$ be sets, let $X$ be set containing $A, B, C$ as subsets
    + *(minimal element)* $A union emptyset = A$ and $A inter emptyset = emptyset$
    + *(maximal element)* $A union X = X$ and $A inter X = A$
    + *(identity)* $A inter A = A union A = A$
    + *(commutativity)* $A union B = B union A$ and $A inter B = B inter A$
    + *(associativity)* $(A union B) union C = A union (B union C)$ and $(A inter B) inter C = A inter (B inter C)$
    + *(distributivity)* $A inter (B union C) = (A inter B) union (A inter C)$ and $A union (B inter C) = (A union B) inter (A union C)$
    + *(partition)* $A union (X \\ A) = X$ and $A inter (X \\ A) = emptyset$
    + *(De Morgan laws)* $X \\ (A union B) = (X \\ A) inter (X \\ B)$ and $X \\ (A inter B) = (X \\ A) union (X \\ B)$
]) <set_boolean_algebra_proposition>

#axiom(title: "replacement", [
    let $A$ be a set, let $x, y in A$, let $P(x, y)$ be property pretaining to $x$ and $y$ such that for each $x$ there is at most one $y$ that $tack P(x, y)$, then $exists {y | P(x, y) "for some" x in A}$
]) <set_replacement_axiom>

#axiom(title: "infinity", [
    there exists a set $NN$, whose elements are called *natural numbers*
    - $0 in NN$
    - there is $S(n)$ assigned to every $n in NN$
    - the #axmref(<peano_axioms>) (Peano axioms) holds
]) <natural_number_set_axiom>

#exercise([
    let $A, B, C$ be sets
    + $A subset B$ and $A union B = B$ and $A inter B = A$ are logically equivalent
    + $A inter B subset A$ and $A inter B subset B$
    + $C subset A and C subset B <==> C subset A inter B$
    + $A subset A union B$ and $B subset A union B$
    + $A subset C and B subset C <==> A union B subset C$
    + *(absorbtion laws)* $A inter (A union B) = A$ and $A union (A inter B) = A$
    + $A union B = X and A inter B = emptyset => A = X \\ B and B = X \\ A$
    + $A \\ B, A inter B, B \\ A$ are disjoint, and their union is $A union B$
]) <set_fundamental_exercise>

== Russell's Paradox

#axiom(title: "universal specification (flawed)", [
    let $x$ be object, and let there be property $P(x)$ pertained to $x$, then exist a set ${x | P(x)}$ such that for every object $y$
    $
        y in {x | P(x)} <==> P(y)
    $
    or also called *axiom of comprehension*
]) <set_comprehension_axiom>

#proposition(title: "Russell's Paradox", [
    suppose #axmref(<set_comprehension_axiom>) is true, then let $P(x) <=> x "is a set" and x in.not x$, then define
    $
        & Omega := {x | P(x)} = {x | x "is a set" and x in.not x} \
        => & cases(
            Omega in Omega -> not P(Omega) -> Omega in.not Omega,
            Omega in.not Omega -> P(Omega) -> Omega in Omega
        ) \
        => & bot
    $
]) <russell_paradox_proposition>

#axiom(title: "regularity", [
    let $A$ be non-empty set, then there is at least one element $x$ of $A$ which $x$ is either not a set or disjoint from $A$

    also called *axiom of foundation*
]) <set_foundation_axiom>

#exercise([
    + universal specification axiom (#axmref(<set_comprehension_axiom>)) would imply axioms #axmref(<empty_set_axiom>), #axmref(<singleton_pair_set_axiom>), #axmref(<pairwise_union_set_axiom>), #axmref(<specification_set_axiom>), and #axmref(<set_replacement_axiom>)
    + axiom of regularity and singleton set axiom imply if $A, B$ be set, then $A in.not A$ and $A in.not B or B in.not A$
    + universal specification is true iff exists universal set
]) <russel_paradox_exercise>

== Functions

#definition(title: "functions", [
    let $X, Y$ be sets, let $P(x, y)$ be property pertaining to object $x in X$ and $y in Y$, such that \
    $forall x in X existsunique y in Y suchthat tack P(x, y)$ (sometimes known as *vertical line test*)

    then define *function* $f : X -> Y$ defined by $P$ on *domain* $X$ and *range* $Y$ being the object that \
    given any $x in X$ assigns unique $f(x) in Y$ for which $tack P(x, f(x))$, let $x in X, y in Y$ then
    $
        y = f(x) <==> tack P(x, y)
    $
]) <function_definition>

#definition(title: "equality of functions", [
    let $f: X -> Y$, $g: X -> Y$ be functions with same domain and range, they are *equal* $f = g$ iff \
    $forall x in X s0 f(x) = g(x)$
]) <function_equality_definition>

#definition(title: "empty function", [
    let $f : emptyset -> X$, then $f$ is *empty function*
])

#definition(title: "composition", [
    let $f : X -> Y, g: Y -> Z$ be functions such that $range f = "domain" g$, then define *composition* \
    $g compose f : X -> Z$ as functions as
    $
        (g compose f)(x) := g(f(x))
    $
]) <function_composition_definition>

#lemma(title: "composition is associative", [
    let $f : Z -> W, g : Y -> Z, h : Z -> Y$ be functions, then $f compose (g compose h) = (f compose g) compose h$
]) <composition_associative_lemma>

#definition(title: "injective functions", [
    let $f : X -> Y$ be function, $x, x' in X$, then it is *injective* or *one-to-one* iff
    $
        x != x' => f(x) != f(x')
    $
    denoted as $X arrow.hook Y$
]) <injective_function_definition>

#definition(title: "surjective functions", [
    let $f : X -> Y$ be function, then it is *surjective* or *onto* iff $f(X) = Y$
    $
        forall y in Y s0 exists x in X suchthat f(x) = y
    $
    denoted as $X arrow.twohead Y$
]) <surjective_function_definition>

#definition(title: "bijective functions", [
    let $f : X -> Y$ be function, then it is *bijective* or *invertible* iff it is both injective and surjective
]) <bijective_function_definition>

#definition(title: "inverse", [
    let $f : X -> Y$ be bijective function, then define $f^(-1) : Y -> X$ as *inverse* of $f$ as
    $
        f(x) = y => f^(-1) (y) = x
    $
]) <inverse_function_definition>

#exercise([
    let $f, tilde(f) : X -> Y$ and $g, tilde(g) : Y -> Z$ be functions
    + definition of function equality is reflexive, symmetric, and transitive
    + if $f = tilde(f) and g = tilde(g) => g compose f = tilde(g) compose tilde(f)$
    + if $f, g$ are both injective, then $g compose f$ is injective
    + if $f, g$ are both surjective, then $g compose f$ is surjective
    + let $h : emptyset -> X$, then 
        - $h$ is injective on all $X$
        - $h$ is surjective and bijective iff $X = emptyset$
    + if $g compose f = g compose tilde(f)$ and $g$ is injective, then $f = tilde(f)$
    + if $g compose f = tilde(g) compose f$ and $f$ is surjective, then $g = tilde(g)$
    + if $g compose f$ is injective, then $f$ is injective
    + if $g compose f$ is surjective, then $g$ is surjective
    + if $f, g$ are bijective, then $g compose f$ is bijective and $(g compose f)^(-1) = f^(-1) compose g^(-1)$
    + let $f$ be bijective, let $f^(-1) : Y -> X$ be its inverse, then
        - $f^(-1) (f(x)) = x h0 forall x in X$
        - $f(f^(-1) (y)) = y h0 forall y in Y$
        - $f^(-1)$ is invertible and $(f^(-1))^(-1) = f$
    + if $X subset Y$, define $iota_(X -> Y) : X -> Y$ as *inclusion map* by $iota_(X -> Y) (x) := x s0 forall x in X$, then
        - if $X subset Y subset Z$ then $iota_(Y -> Z) compose iota_(X -> Y) = iota_(X -> Z)$
        - $f = f compose iota_(X -> X) = iota_(Y -> Y) compose f$
        - if $f$ is bijective, then $f compose f^(-1) = iota_(Y -> Y)$, and $f^(-1) compose f = iota_(X -> X)$
        - if $A, B$ be disjoint sets, let $f : A -> Y$, let $g : B -> Y$ be functions, then $existsunique h : A union B -> Y$ such that $h compose iota_(X -> X union Y) = f$ and $h compose iota_(Y -> X union Y) = g$
]) <function_exercise>

== Images and Inverse Images

#definition(title: "image of sets", [
    let $X, Y$ be sets, let $f : X -> Y$ be function, let $S subset X$ be set, define set $f(S)$
    $
        f(S) := {f(x) | x in S}
    $
    that $f(S) subset Y$ be the *image* of $S$ or also the *forward image*
]) <image_set_definition>

#definition(title: "inverse images", [
    let $X, Y$ be sets, let $U subset Y$ be set, let $f : X -> Y$ be function, then define $f^(-1) (U)$ as *inverse image* of $U$ as
    $
        f^(-1) (U) := {x in X | f(x) in U}
    $
    equivalently
    $
        f(x) in U <==> x in f^(-1)(U)
    $
]) <inverse_image_definition>

#axiom(title: "power set axiom", [
    let $X, Y$ be sets, then $exists Y^X$ a set consist of all functions from $X$ to $Y$
]) <power_set_axiom>

#lemma([
    let $X$ be set, then ${Y | Y subset X}$ is a set, which is the *power set* of $X$ also denoted as $2^X$
]) <subset_sets_lemma>

#axiom(title: "union", [
    let $A$ be set, and $forall S in A, S$ is set, then $exists union.big A$ a set of elements of all its elements
    $
        x in union.big A <==> x in S "for some" S in A
    $
]) <union_axiom>

#definition([
    let $I$ be set $forall alpha in I s0 exists A_alpha$ be a set, then define union set $union.big_(alpha in I) A_alpha$ as
    $
        union.big_(alpha in I) A_alpha := union.big {A_alpha | alpha in I}
    $
    which $I$ is the *index set*, $alpha$ is the *label*, $A_alpha$ is the *family of sets*

    then similarly define
    $
        inter.big_(alpha in I) A_alpha := {x in A_beta | x in A_alpha s0 forall alpha in I}
    $
]) <union_inter_family_set_definition>

#exercise([
    let $X, Y, I$ be set, let $f : X -> Y$ be function
    + let $f$ be bijective, let $f^(-1) : Y -> X$ be its inverse, let $V subset Y$ be set, then $f^(-1)_"fwd" (V) = f^(-1)_"inv" (V)$
    + let $S subset X$ be set, let $U subset Y$ be set, then
        - $S subset f^(-1) (f(S))$
        - $f(f^(-1) (U)) subset U$
    + $f(A inter B) subset f(A) inter f(B)$
    + $f(A) \\ f(B) subset f(A \\ B)$
    + $f(A union B) = f(A) union f(B)$
    + let $U, V subset Y$ be set, then
        - $f^(-1) (U union V) = f^(-1)(U) union f^(-1)(V)$
        - $f^(-1)(U inter V) = f^(-1)(U) inter f^(-1)(V)$
        - $f^(-1)(U \\ V) = f^(-1)(U) \\ f^(-1)(V)$
    + $f$ is surjective iff $f(f^(-1)(S)) = S s0 forall S subset Y$
    + $f$ is injective iff $f^(-1)(f(S)) = S s0 forall S subset X$
    + let $X' subset X, Y' subset Y$, then define *partial function* $f : X' -> Y'$, then collection of all partial functions is a set
    + #axmref(<pairwise_union_set_axiom>) can be deducted from #axmref(<set_object_axiom>), #axmref(<singleton_pair_set_axiom>), and #axmref(<union_axiom>)
    + if $beta, beta' in I$, for each $alpha in I$ assign a set $A_alpha$, then $ {x in A_beta | x in A_alpha s0 forall alpha in I} = {x in A_beta' | x in A_alpha s0 forall alpha in I} $ hence definition of $inter.big_(alpha in I) A_alpha$ does not depend on $beta$
    + let $I, J$ be sets, for each $alpha in I union J s0 A_alpha$ is set, then
        - $(union.big_(alpha in I) A_alpha) union (union.big_(alpha in J) A_alpha) = union.big_(alpha in I union J) A_alpha$
        - if $I, J$ are non-empty, then $(inter.big_(alpha in I) A_alpha) inter (inter.big_(alpha in J) A_alpha) = inter.big_(alpha in I union J) A_alpha$
    + let $I$ be non-empty, let $forall alpha in I s0 A_alpha subset X$, then
        - $X \\ union.big_(alpha in I) A_alpha = inter.big_(alpha in I) (X \\ A_alpha)$
        - $X \\ inter.big_(alpha in I) A_alpha = union.big_(alpha in I) (X \\ A_alpha)$
]) <image_inverse_image_exercise>

== Cartesian Products

#definition(title: "ordered pairs", [
    let $x, y$ be objects, then define *ordered pair* $(x, y)$ be new object of $x$ as first component and $y$ as second component

    let $(x', y')$ be another ordered pair, then
    $
        (x, y) = (x', y') <==> x = x' and y = y'
    $
]) <ordered_pair_definition>

#definition(title: "Cartesian product", [
    let $X, Y$ be sets, then define *Cartesian product* $X times Y$ as
    $
        X times Y = {(x, y) | x in X, y in y}
    $
    equivalently, let $a$ denote ordered pair
    $
        a in (X times Y) <==> exists x in X s0 exists y in Y s0 a = (x, y)
    $
]) <cartesian_product_definition>

#definition(title: "ordered n-tuple and n-fold Cartesian product", [
    let $n in NN$, then define *n-tuple* $(x_i)_(1 <= i <= n)$ or $(x_1, dots, x_n)$ be collection of objects $x_i$ and refer $x_i$ as the $i$-th element of $(x_i)_(1 <= i <= n)$

    let $(x_i)_(1 <= i <= n), (y_i)_(1 <= i <= n)$ be n-tuple, then
    $
        (x_i)_(1 <= i <= n) = (y_i)_(1 <= i <= n) <==> forall i in NN, s0 1 <= i <= n, s0 x_i = y_i
    $

    let $(X_i)_(1 <= i <= n)$ be ordered n-tuple of sets, then define *n-fold cartesian product* $product_(1 <= i <= n) X_i$ or $product_(i = 1)^n X_i$ or $X_1 times dots times X_n$ as
    $
        product_(i = 1)^n X_i := {(x_i)_(1 <= i <= n) | x_i in X_i forall 1 <= i <= n}
    $
]) <n_tuple_cartesian_product_definition>

#remark([
    - $product_(i = 1)^0 X_i = {()} != emptyset$
    - denote $X^n$ as $product_(i = 1)^n X$
])

#lemma(title: "finite choice", [
    let $n in NN, n >= 1$, for each $i in NN, 1 <= i <= n$ let $X_i$ be non-empty set, then
    - $exists (x_i)_(1 <= i <= n) suchthat forall i in NN, 1 <= i <= n s0 x_i in X_i$
    - $product_(i = 1)^n X_i != emptyset$
]) <finite_choice_cartesian_lemma>

#exercise([
    let $x, y$ be objects, let $A, B, C, D, X, Y, Z$ be sets
    + we can define ordered pair $(x, y)$ by ${x, {x, y}}$ or ${{x}, {x, y}}$
    + if define n-tuple as surjective function $x : {i in NN | 1 <= i <= n} -> X$ with arbitrary set $X$, then write $x_i := x(i)$, and $x = (x_i)_(1 <= i <= n)$, then we satisfies the equality and Cartesian product above
    + definition of ordered n-tuple equality satisfies reflexivity, symmetry, and transistivity axioms
    + $A times (B union C) = (A times B) union (A times C)$
    + $A times (B inter C) = (A times B) inter (A times C)$
    + $A times (B \\ C) = (A times B) \\ (A times C)$
    + $(A times B) inter (C times D) = (A inter C) times (B inter D)$
    + let $A, B, C, D$ be non-empty, then
        - $A times B subset C times D <==> A subset C and B subset D$
        - $A times B = C times D <==> A = C and B = D$
    + let $pi_(X times Y -> X) : X times Y -> X, pi_(X times Y -> Y) : X times Y -> Y$ be *co-ordinate functions* defined as $pi_(X times Y -> X) (x, y) := x$, $pi_(X times Y -> Y) (x, y) := y$, then $forall f: Z -> X s0 forall g : Z -> Y s0 existsunique h : Z -> X times Y$ such that $pi_(X times Y -> X) compose h = f, s0 pi_(X times Y -> Y) compose h = g$ whidh is the *direct sum* of $f, g$ denoted as \ $h = f plus.o g$
    + let $X_1, dots, X_n$ be sets, then $product_(i = 1)^n X_i = emptyset <==> exists i in NN s0 1 <= i <= n in.rev X_i = emptyset$
    + let $I, J$ be sets, and for all $alpha in I s0 A_alpha$ be a set, for all $beta in J s0 B_beta$ be a set, then \ $(Union_(alpha in I) A_alpha) inter (Union_(beta in J) B_beta) = Union_((alpha, beta) in I times J) (A_alpha inter B_beta)$
    + let $f : X -> Y$ be function, define *graph* of $f$ be subset of $X times Y$ as ${(x, f(x)) | x in X}$, then
        - let $f : X -> Y, tilde(f) : X -> Y$ be functions, then $f = tilde(f) <==> f$ has the same graph as $tilde(f)$
        - let $G subset X times Y$ such that $forall x in X s0 existsunique y in Y in.rev (x, y) in G$, then $existsunique f : X -> Y$ with $G$ as its graph
    + let $f : NN times NN -> NN$ be a function, let $c in NN$, then $exists a : NN -> NN$ be function such that $a(0) = c$ and $a(S(n)) = f(n, a(n)) h0 forall n in NN$
    + let $NN'$ be another set satisfies #axmref(<peano_axioms>) with zero $0'$ and successor $S'$, then there exists bijection $f : NN -> NN'$
]) <cartesian_product_exercise>

== Cardinality of Sets

#definition(title: "equal cardinality", [
    let $X, Y$ be sets, then $X, Y$ have *equal cardinality* iff $exists f : X -> Y$ be bijection
]) <equal_cardinality_definition>

#proposition([
    let $X, Y, Z$ be sets, then
    - $X$ has equal cardinality with $X$
    - if $X$ has equal cardinality with $Y$, then $Y$ has equal cardinality with $X$
    - if $X$ has equal cardinality with $Y$ and $Y$ has equal cardinality with $Z$, then $X$ has equal cardinality with $Z$
]) <equal_cardinality_transision_reflexive_proposition>

#definition(title: "cardinality number", [
    let $n in NN, X$ be a set, then $X$ has *cardinality $n$* iff it has equal cardinality with ${i in NN | i < n }$ \
    or $X$ jas *$n$ elements* iff it has cardinality $n$ \
    and denote $[n] := {i in NN : i < n}$
]) <cardinality_number_definition>

#proposition(title: "uniqueness of cardinality", [
    let $X$ be as set with cardinality $n$, then $X$ cannot have other cardinality.
]) <cardinality_uniqueness_proposition>

#lemma([
    let $X$ be set with cardinality $n>1$, then $X$ is non-empty. \
    if $x in X$ then $X - {x}$ has cardinality $m$ such that $S(m) = n$
]) <leave_one_out_cardinality_lemma>

#definition(title: "finite sets", [
    a set $X$ is *finite* iff it has cardinality $n in NN$, otherwise it is *infinite* \
    when $X$ is finite, denote cardinality of $X$ as $card(X)$
]) <finite_sets_definition>

#theorem([
    $NN$ is infinite set
]) <natural_number_infinite_theorem>

#proposition(title: "cardianl arithmetic", [
    let $X, Y$ be finite set
    + let $x in.not X$, then $X union {x}$ is finite and $card(X union {x}) = card(X) + 1$
    + $X union Y$ is finite and $card(X union Y) <= card(X) + card(Y)$
        - $X inter Y = emptyset <==> card(X union Y) = card(X) + card(Y)$
    + if $Z subset X$, then $Z$ is finite, and $card(Z) <= card(X)$
        - if $Z != X$ then $card(Z) < card(X)$
    + let $f : X -> Y$ be function, then
        - $f(X)$ is finite set
        - $card(f(X)) <= card(X)$
        - if $f$ is injective, then $card(f(X)) = card(X)$
    + $X times Y$ is finite, and $card(X times Y) = card(X) times card(Y)$
    + $Y^X$ is finite, and $card(Y^X) = card(Y)^(card(X))$
]) <cardinal_arithmetic_proposition>

#exercise([
    let $A, B, C$ be sets
    + equal cardinality is an equivalence relation
    + $card(X) = 0 <==> X = emptyset$
    + let $n in NN, s0 f : [n] -> NN$, then $exists M in NN, s0 forall i in [n], s0 f(i) <= M$
        - finite subsets of $NN$ are bounded
    + $card(A times B) = card(B times A)$
    + $card((A^B)^C) = card(A^(B times C))$
        - let $a, b, c in NN$, then $(a^b)^c = a^(b c)$ and $a^b a^c = a^(b+c)$
    + $A$ has *lesser or equal cardinality* to $B$ if $exists f : A arrow.hook B$
        - if $A, B$ finite, then $card(A) <= card(B) <==> exists f : A arrow.hook B$
    + $A != emptyset and exists f : A arrow.hook B ==> exists g : B arrow.twohead A$
    + let $A, B$ be finite, then
        - $A inter B, A union B$ are finite sets
        - $card(A) + card(B) = card(A union B) + card(A inter B)$
]) <natural_number_cardinalities_exercise>

#theorem(title: "pigeonhole principle", [
    let $A_1, dots A_n$ be finite sets such that
    $
        card(Union_(i in [n]) A_i) >= n
    $
    then $exists i in [n] suchthat card(A_i) >= 2$
]) <pigeonhole_principle_theorem>

#pagebreak()

= Integers and Rationals

== The Integers

#definition(title: "Integers", [
    an *integer* is an expression of the form $(a, b)^-$ with $a, b in NN$ \
    let $x = (a, b)^-, s0 y = (c, d)^-$ then $x = y <==> a + d = c + b$ \
    denote set of all integers as $ZZ$
]) <integers_definition>

#definition(title: "sum and product of integers", [
    let $a, b, c, d in NN$ then
    $
        (a, b)^- + (c, d)^- & := (a + c, b + d)^- \
        (a, b)^- times (c, d)^- & := (a c + b d, a d + b c)^-
    $
]) <sum_prod_integers_definition>

#lemma(title: "addition and multiplication of integers are well-defined", [
    let $a, b, c, d, e, f in NN$, if $(a, b)^- = (c, d)^-$ then
    + $(a, b)^- + (e, f)^- = (c, d)^- + (e, f)^-$
    + $(e, f)^- + (a, b)^- = (e, f)^- + (c, d)^-$
    + $(a, b)^- times (e, f)^- = (c, d)^- times (e, f)^-$
    + $(e, f)^- times (a, b)^- = (e, f)^- times (c, d)^-$
]) <well_define_add_mul_integers_lemma>

#definition(title: "natural numbers in integers", [
    let $n in NN$, then define $n eq.triple (n, 0)^- in ZZ$
])

#definition(title: "negation of integers", [
    let $a, b in NN => (a, b)^- in ZZ$ define *negation* of $(a, b)^-$ as
    $
        -(a, b)^- := (b, a)^-
    $
    in particular $a = (a, 0)^-$ then denote negation of $a$ as $-a = (0, a)^-$
]) <integer_negation_definition>

#lemma(title: "trichotomy of integers", [
    let $x in ZZ$ then exactly one of the following is true
    + $x = 0$
    + $x = n suchthat n in NN, s0 n > 0$
    + $x = -n suchthat n in NN, s0 n > 0$
]) <trichotomy_integer_lemma>

#proposition(title: "laws of algebra for integers (commutative ring)", [
    let $x, y, z in ZZ$, then
    $
        x + y &= y + x \
        (x + y) + z &= x + (y + z) \
        x + 0 = 0 + x & = x \
        x + (-x) = (-x) + x &= 0 \
        x y &= y x \
        (x y) z &= x (y z) \
        x 1 = 1 x &= x \
        x (y + z) &= x y + x z \
        (y + z) x &= y x + z x
    $
]) <algebra_integer_ring_proposition>

#definition(title: "subtraction", [
    let $x, y in ZZ$, then define
    $
        x - y := x + (-y) = (x, y)^-
    $
]) <subtraction_definition>

#proposition(title: "integers have no zero divisors", [
    let $a, b in ZZ suchthat a b = 0$ then $a = 0 or b = 0$
]) <int_no_zero_divisor_proposition>

#corollary(title: "cancellation law for integers", [
    let $a, b, c in ZZ suchthat a c = b c, s0 c != 0$, then $a = b$
]) <cancellation_law_int_corollary>

#definition(title: "order of the integers", [
    let $n, m in ZZ$, then $n$ is *greater than or equal* to $m$ is denoted as $n >= m$ or $m <= n$ \
    iff $exists a in NN, s0 n = m + a$ \
    $n$ is *strictly grater* than $m$ denoted as $n > m$ or $m < n$ iff $n >= m and n != m$
]) <integer_order_definition>

#lemma(title: "properties of order for integers", [
    let $a, b, c in ZZ$, then
    + $a > b <=> a - b in NN$
    + $a > b => a + c > b + c$
    + $a > b and c > 0 => a c > b c$
    + $a > b => -a < -b$
    + $a > b and b > c => a > c$
    + exactly one of $a > b, a < b, a = b$ is true
]) <properties_integer_order_lemma>

#exercise([
    let $a, b, c, d, e, f in NN, s0 x, y, z in ZZ$ then
    + equality on integers is equivalence relation
    + $(a, b)^- = (c, d)^- ==> -(a, b)^- = -(c, d)^-$
    + $(-1) times x = -x$
    + principle of induction on natural numbers does not apply directly to integers
]) <integers_exercises>

== The Rationals

#definition(title: "rational number", [
    let $a, b, c, d in ZZ, s0 b, d != 0$, define *rational number* in form of $(a, b)^div$ \
    $(a, b)^div = (c, d)^div <==> a d = c b$ \
    the set of rational number is denoted as $QQ$
]) <rational_number_definition>

#definition(title: "sum, product, and negation of rational number", [
    let $(a, b)^div, (c, d)^div in QQ$, then define the sum
    $
        (a, b)^div + (c, d)^div := (a d + c b, b d)^div
    $
    the product
    $
        (a, b)^div times (c, d)^div := (a c, b d)^div
    $
    and the negation
    $
        -(a, b)^div := ((-a), b)^div
    $
]) <sum_prod_neg_rational_number_definition>

#lemma([
    the sum, product, and negation operations on rational numbers are well-defined
]) <sum_prod_neg_rational_number_well_define_lemma>

#definition([
    let $a in ZZ$, then denote $(a, 1)^div in QQ$ as
    $
        a equiv (a, 1)^div
    $
    in rationals
]) <rational_integer_short_hand_definition>

#definition(title: "reciprocal", [
    let $x = (a, b)^div in QQ, s0 x != 0$, then define *reciprocal* of non-zero rational $x$ as
    $
        x^(-1) := (b, a)^div
    $
]) <rational_reciprocal_definition>

#proposition(title: "laws of algebra for rationals (field)", [
    let $x, y, z in QQ$, then
    $
        x + y &= y + x \
        (x + y) + z &= x + (y + z) \
        x + 0 = 0 + x &= x \
        x + (-x) = (-x) + x &= 0 \
        x y &= y x \
        (x y) z &= x (y z) \
        x 1 = 1 x &= x \
        x (y + z) &= x y + x z \
        (y + z) x &= y x + z x \
        x != 0 ==> x x^(-1) &= x^(-1) x = 1
    $
]) <algebra_rationals_proposition>

#definition(title: "quotient", [
    let $x, y in QQ$, then define the *quotient*
    $
        x / y equiv x \/y := x times y^(-1)
    $
]) <quotient_definition>

#definition([
    let $x in QQ$, then $x$ is *positive* iff $exists a, b in ZZ, s0 a, b > 0, s0 x = a / b$ \
    $x$ is *negative* iff $exists y in QQ$ be positive such that $x = -y$
]) <pos_neg_rational_definition>

#lemma(title: "trichotomy or rationals", [
    let $x in QQ$, then exactly one of the below is true
    + $x = 0$
    + $x$ is positive
    + $x$ is negative
]) <trichotomy_rational_lemma>

#definition(title: "order of rationals", [
    let $x, y in QQ$, then
    - $x > y$ iff $x - y$ is positive rational number
    - $x < y$ iff $x - y$ is negative rational number
    - $x >= y$ iff $x > y or x = y$
    - $x <= y$ iff $x < y or x = y$
]) <order_rational_definition>

#proposition(title: "order properties on rationals", [
    let $x, y, z in QQ$, then
    + exactly one of $x = y, s0 x > y, s0 x < y$ is true
    + $x < y <==> y > x$
    + $x < y and y < z => x < z$
    + $x < y => x + z < y + z$
    + $x < y and z > 0 ==> x z < y z$
]) <order_properties_rational_proposition>

#exercise([
    let $x, y, z in QQ, s0 z < 0$ then
    $
        x < y => x z > y z
    $
]) <rational_exercise>

== Absolute Value and Exponentiation

#definition(title: "absolute value", [
    let $x in QQ$, then denote *absolute value* of $x$ as $abs(x)$ by
    $
        abs(x) := cases(
            &x h1 x "possitive",
            -&x h1 x "negative",
            &0 h1 x = 0
        )
    $
]) <absolute_value_rational_definition>

#definition(title: "distance", [
    let $x, y in QQ$, define *distance* between $x, y$ as
    $
        d(x, y) := abs(x - y)
    $
]) <distance_rational_definition>

#proposition([
    let $x, y, z in QQ$, then
    + $abs(x) >= 0$ and $abs(x) = 0 <=> x = 0$
    + $abs(x + y) <= abs(x) + abs(y)$
    + $-y <= x <= y <=> y >= abs(x)$ in particular $-abs(x) <= x <= abs(x)$
    + $abs(x y) = abs(x) abs(y)$ in particular $abs(-x) = abs(x)$
    + $d(x, y) >= 0$ also $d(x, y) = 0 <=> x = y$
    + $d(x, y) = d(y, x)$
    + $d(x, z) <= d(x, y) + d(y, z)$
]) <properties_abs_dist_rational_proposition>

#definition(title: [$epsilon$-closeness], [
    let $epsilon, x, y in QQ, s0 epsilon > 0$, then $y$ is *$epsilon$-close* to $x$ iff $d(y, x) <= epsilon$, denoted as $y approx_epsilon x$
]) <epsilon_close_rational_definition>

#proposition([
    let $x, y, z, w, epsilon, delta in QQ$, with $epsilon, delta > 0$, then
    + $x = y <==> forall epsilon > 0 s0 x approx_epsilon y$
    + $x approx_epsilon y <=> y approx_epsilon x$
    + $x approx_epsilon y and y approx_delta z => x approx_(epsilon + delta) z$
    + $x approx_epsilon y and z approx_delta w => x + z approx_(epsilon + delta) y + w and x - z approx_(epsilon + delta) y - w$
    + $x approx_epsilon y => forall delta > epsilon s0 x approx_delta y$
    + $x approx_epsilon y and x approx_epsilon z and y <= w <= z => x approx_epsilon w$
    + $x approx_epsilon y and z != 0 => x z approx_(epsilon abs(z)) y z$
    + $x approx_epsilon y and z approx_delta w => x z approx_(epsilon abs(z) + delta abs(x) + epsilon delta) y w$
]) <properties_epsilon_close_rational_proposition>

#definition(title: "exponentiation to natural number", [
    let $x in QQ, n in NN$, then define
    + $x^0 := 1$ in particular $0^0 := 1$
    + $x^(n+1) := x^n times n$
]) <exponentiation_to_n_q_definition>

#proposition([
    let $x, y, in QQ, s0 n, m in NN$, then
    + $x^n x^m = x^(n + m)$ and $(x^n)^m = x^(n m)$ and $(x y)^n = x^n y^n$
    + $n > 0 => (x^n = 0 <=> x = 0)$
    + $x >= y >= 0 => x^n >= y^n >= 0$ and $x > y >= 0 and n > 0 => x^n > y^n >= 0$
    + $abs(x^n) = abs(x)^n$
]) <q_exp_n_proposition>

#definition(title: "exponentiation to negative number", [
    let $x in QQ, s0 x != 0, s0 -n in ZZ, -n < 0$, then define $x^(-n) := 1 / x^n$
]) <exponentiation_to_neg_n_q_definition>

#proposition([
    let $x, y in QQ, s0 x, y != 0, s0 n, m in ZZ$, then
    + $x^n x^m = x^(n + m)$ and $(x^n)^m = x^(n m)$ and $(x y)^n = x^n y^n$
    + $x >= y > 0 => (x^n >= y^n > 0 and n > 0) or (0 < x^n <= y^n and n < 0)$
    + $x, y > 0 and n != 0 and x^n = y^n => x = y$
    + $abs(x^n) = abs(x)^n$
]) <q_exp_z_proposition>

#exercise([
    $forall N in ZZ^+ s0 2^N >= N$
]) <abs_dist_rational_exercise>

== Gaps in the Rational Numbers

#proposition([
    $
        forall x in QQ, s0 existsunique n in NN, s0 n <= x < n+1
    $
    in particular, $forall x in QQ, exists N in NN, s0 N > x$
]) <interpresenting_int_rational_proposition>

#proposition([
    $
        forall x, y in QQ, x < y -> (exists z in QQ in.rev x < z < y)
    $
]) <interpresenting_rational_rational_proposition>

#lemma([
    every natrual number is either even or odd
    $
        forall n in NN, s0 exists k in NN, s0 n = 2k + 1 or n = 2k
    $
]) <natural_number_odd_even_parity_lemma>

#lemma([
    let $n in NN$ be odd, then $n^2$ is odd
]) <odd_square_lemma>

#lemma([
    let $p, q in NN$, such that $p^2 = 2 q^2$, then $q < p$
]) <numerator_strictly_smaller_lemma>

#lemma(title: "principle of inifinite descent", [
    define sequence $(a_n)_(n=0)^infinity$ to be *infinite descent* if $forall n in NN, s0 a_n > a_(n+1)$, then
    + $exists.not (a_n)_(n = 0)^infinity subset NN suchthat forall n in NN, s0 a_n > a_(n+1)$
]) <principle_infinite_descent_lemma>

#proposition(title: [$sqrt(2) in.not QQ$], [
    there does not exists any rational number $x$ such that $x^2 = 2$
]) <sqrt_2_nin_q_proposition>

#proposition([
    $
        forall epsilon (epsilon in QQ and s0 epsilon > 0 -> exists x (x in QQ and x > 0 and x^2 < 2 < (x + epsilon)^2))
    $
]) <rational_interpresent_2_proposition>

#pagebreak()

= The Real Numbers

== Cauchy Sequences

#definition(title: "sequences", [
    let $m, n in ZZ$, a *sequence* $(a_n)_(n=m)^infinity$ of rational numbers is any function of ${n in ZZ | n >= m} -> QQ$
]) <sequence_definition>

#definition(title: [$epsilon$-steadiness], [
    let $epsilon > 0$, then sequence $(a_n)_(n=0)^infinity$ is *$epsilon$-steady* iff $forall j, k in NN, s0 d(a_j, a_k) <= epsilon$
]) <epsilon_steadiness_definition>

#definition(title: [eventual $epsilon$-steadiness], [
    let $epsilon > 0$, then sequence $(a_n)_(n=0)^infinity$ is *eventually $epsilon$-steady* iff $(a_n)_(n=N)^infinity$ is $epsilon$-steady for some $N in NN$
]) <eventual_epsilon_steadiness_definition>

#definition(title: "Cauchy sequences", [
    sequence $(a_n)_(n=0)^n subset QQ$ is *Cauchy sequence* iff $forall epsilon in QQ, s0 epsilon > 0$ the sequence is eventually $epsilon$-steady
]) <cauchy_sequence_definition>

#proposition([
    sequence $a_n := 1/n$ is a Cauchy sequence
]) <1_n_cauchy_sequence_proposition>

#definition(title: "bounded sequences", [
    let $M in QQ, s0 M >= 0, s0 k in NN$, then $(a_n)_(n=0)^k$ is *bounded* by $M$ iff $forall n in NN, s0 n <= k, s0 abs(a_n) <= M$

    infinite sequence $(a_n)_(n=0)^infinity$ is *bounded* by $M$ iff $forall n in NN, s0 n >= 0, s0 abs(a_n) <= M$
]) <bounded_sequence_definition>

#lemma([
    every finite sequence is bounded
]) <finite_sequence_bounded_lemma>

#lemma([
    every Cauchy sequence is bounded
]) <cauchy_sequence_bounded_lemma>

== Equivalent Cauchy Sequences

#definition(title: [$epsilon$-close sequences], [
    let $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ be sequences, let $epsilon in QQ_(>0)$, then $(a_n)_(n=0)^infinity$ is *$epsilon$-close* to $(b_n)_(n=0)^infinity$ iff $abs(a_n - b_n) < epsilon$ for all $n in NN$
]) <epsilon_close_sequence_definition>

#definition(title: [eventually $epsilon$-close sequences], [
    let $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ be sequences, let $epsilon in QQ_(>0)$, then $(a_n)_(n=0)^infinity$ is *eventually $epsilon$-close* to $(b_n)_(n=0)^infinity$ iff $exists N in NN, s0 (a_n)_(n=N)^infinity, (b_n)_(n=N)^infinity$ are $epsilon$-close
]) <eventually_epsilon_close_sequence_definition>

#definition(title: "equivalent sequences", [
    sequence $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ are *equivalent* iff $forall epsilon in QQ_(>0), s0 (a_n)_(n=0)^infinity$ and $(b_n)_(n=0)^infinity$ are eventually $epsilon$-close
]) <equivalent_sequence_definition>

#proposition([
    let $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ be sequence with $a_n := 1 + 10^(-n)$, and $b_n := 1 - 10^(-n)$, then the sequences $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ are equivalent
]) <equivalent_09999_10000_proposition>

#exercise([
    let $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity subset QQ$ be sequences, let $epsilon in QQ_(>0)$
    + if $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ are equivalent sequences, then $(a_n)_(n=0)^infinity$ is Cauchy sequence iff $(b_n)_(n=0)^infinity$ is Cauchy sequence
    + if $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ are eventually $epsilon$-close, then $(a_n)_(n=0)^infinity$ is bounded iff $(b_n)_(n=0)^infinity$ is bounded
]) <equivalent_cauchy_sequence_exercise>

== The Construction of the Real Numbers

#let LIM=$op("LIM", limits:#true)$

#definition(title: "real numbers", [
    let $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity subset QQ$ be Cauchy sequence \
    define *real number* of form $LIM_(n->infinity) a_n$ \
    two real numbers $LIM_(n->infinity) a_n = LIM_(n->infinity) b_n <=> (a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ are equivalent Cauchy sequence \
    the set of all real numbers is denoted as $RR$
]) <real_numbers_definition>

#proposition([
    let $x = LIM_(n->infinity) a_n, s0 y = LIM_(n->infinity) b_n, s0 z = LIM_(n->infinity) c_n in RR$, then
    - $x = x$
    - $x = y => y = x$
    - $x = y and y = z => x = z$
]) <formal_limit_well_defined_proposition>

#definition(title: "addition of reals", [
    let $x = LIM_(n->infinity) a_n, s0 y = LIM_(n->infinity) b_n in RR$, then define
    $
        x + y := LIM_(n->infinity) (a_n + b_n)
    $
]) <addition_of_reals_definition>

#lemma([
    let $x = LIM_(n->infinity) a_n, s0 y = LIM_(n->infinity) b_n in RR$, then $x + y in RR$
]) <sum_cauchy_sequence_cauchy_lemma>

#lemma([
    let $x = LIM_(n->infinity) a_n, s0 y = LIM_(n->infinity) b_n, z = LIM_(n->infinity) c_n in RR$, and let $x = z$, then
    $
        x + y = z + y
    $
]) <sum_equiv_cauchy_seq_equiv_lemma>

#definition(title: "multiplication of reals", [
    let $x = LIM_(n->infinity) a_n, s0 y = LIM_(n->infinity) b_n in RR$, then define
    $
        x y := LIM_(n->infinity) a_n b_n
    $
]) <multiplication_real_definition>

#proposition([
    let $x = LIM_(n->infinity) a_n, s0 y = LIM_(n->infinity) b_n, s0 z = LIM_(n->infinity) c_n in RR$, then
    - $x y in RR$
    - if $x = z$, then $x y = z y$
]) <multiplication_well_define_real_proposition>

#definition(title: "embed rational into reals", [
    let $q in QQ$, then denote $q := LIM_(n->infinity) q in RR$ \
    let $r,s in RR$, denote
    - $-r := (-1) times r$
    - $r - s := r + (-s)$
]) <embed_rational_real_definition>

#proposition([
    all laws of algebra from #proref(<algebra_integer_ring_proposition>) hold not only for integers but also for reals
]) <law_algebra_real_proposition>

#definition(title: "sequences bounded away from zero", [
    let $(a_n)_(n=1)^infinity subset QQ$, it is *bounded away from zero* iff $exists c in QQ, s0 c > 0, |a_n| >= c s0 forall n >= 1$
]) <sequence_bounded_away_zero_definition>

#lemma([
    let $x in RR, s0 x != 0$, then $x = LIM_(n->infinity) a_n$ for some Cauchy sequence $(a_n)_(n=0)^infinity$ which is bounded away from zero
]) <real_sequence_bounded_from_zero_lemma>

#lemma([
    let $(a_n)_(n=0)^infinity$ is Cauchy sequence bounded away from zero, then $(a_n^(-1))_(n=0)^infinity$ is also Cauchy sequence
]) <cauchy_reciprocal_cauchy_lemma>

#definition(title: "reciprocals of real numbers", [
    let $x in RR, x != 0$, let $(a_n)_(n=0)^infinity$ be Cauchy sequence bounded away from zero such that \ $x = LIM_(n->infinity) a_n$, then define
    $
        x^(-1) := LIM_(n->infinity) a_n^(-1)
    $
]) <reciprocal_real_definition>

#lemma([
    let $(a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity$ be Cauchy sequences bounded away from zero with then
    $
        LIM_(n->infinity) a_n = LIM_(n->infinity) b_n => LIM_(n->infinity) a_n^(-1) = LIM_(n->infinity) b_n^(-1)
    $
]) <reciprocal_real_well_define_lemma>

#definition(title: "division or real", [
    let $x, y in RR$, then define
    $
        x / y := x times y^(-1)
    $
]) <division_real_definition>

#exercise([
    let $a, b in RR, s0 (a_n)_(n=0)^infinity, (b_n)_(n=0)^infinity subset QQ$
    + $a = b <=> LIM_(n->infinity) a = LIM_(n->infinity) b$
    + let $(a_n)_(n=0)^infinity$ be bounded and equivalent to $(b_n)_(n=0)^infinity$, then $(b_n)_(n=0)^infinity$ is also bounded
    + $LIM_(n->infinity) 1/n = 0$
]) <construction_of_real_exercise>

