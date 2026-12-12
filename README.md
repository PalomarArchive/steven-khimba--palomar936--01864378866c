# Erdős problem 936 in Lean

For each of 2ⁿ + 1, 2ⁿ − 1, n! + 1 and n! − 1, only finitely many indices yield a powerful number. A positive integer is powerful if every prime dividing it also divides it at least twice.

[Challenge.lean](Challenge.lean) gives the four independent targets with intentional proof holes. [Solution.lean](Solution.lean) proves them from the bundled OpenAI finite-obstruction theorem for abc. The common bound rules out powerful neighbours of sufficiently large integers whose radical raised to the fourth power is at most the integer. The primorial bound gives the factorial case.

Run `lake build Challenge Solution` with the pinned Lean toolchain. The Palomar workflow uses [comparator.json](comparator.json) to check the four theorems against the targets.

Steven Kearney, with OpenAI Codex. See [formalization.yaml](formalization.yaml) and [NOTICE](NOTICE) for the contributors, sources, automation and scope. This adapts the [original standalone project](https://github.com/steven-khimba/open-math-agents/releases/tag/erdos936-v1.0.0) for Palomar. No priority claim is made.

## Why the same proof works for both signs

Write rad(x) for the product of the distinct primes dividing x. For positive consecutive integers b and c = b + 1, the finite-obstruction theorem at defect 1/4 gives rad(bc)⁴ > c³ once c is sufficiently large. Otherwise exceptional triples (1,b,c) of unbounded height would yield a forbidden separated sequence.

Let x be one member of the pair and y the other. If y is powerful, rad(y)² divides y. If also rad(x)⁴ ≤ x, then rad(bc)⁴ ≤ xy² ≤ c³, a contradiction. For positive n the radical of 2ⁿ is 2. For n! the radical is at most 4ⁿ, and eventually 4⁴ⁿ ≤ n!. This proves the four eventual statements without computing the exceptional indices. The convention for zero in natural subtraction cannot change an eventual statement.

The solution adapts earlier Lean arguments and uses the bundled proof of the abc input, with no abc hypothesis on the four results. Only propositional extensionality, classical choice and quotient soundness are permitted in their proofs. No independent human review is claimed. The snapshot is released under Apache-2.0.
