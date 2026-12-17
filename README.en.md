# Lean-PHI · Reading philosophy with Lean

> **The philosopher claims that these premises yield this conclusion. Did they actually derive it?**

Start with the stated premises and conclusion. Test the inference before adding assumptions. Look for contradictions, counterexamples, circular reasoning, shifts in meaning and missing premises. Locate the first unsupported step. Record possible repairs separately and preserve the original verdict.

The [research ledger](LIBRARY.md#findings) tracks identifiable gaps in arguments, machine-checked counterexamples and unproved implicit premises. A failed Lean attempt leaves the question open. A countermodel must satisfy the stated premises and falsify the target under the same interpretation.

Whose inference does a counterexample defeat? [The sea battle](studies/aristotle-interpretation.md) tests a move Aristotle himself rejects. We withdrew a proposed objection to [affirmative conversion](studies/aristotle-prior.md) because its empty term violates the rule on contraries in *On Interpretation* 7. In the [craft analogy](studies/aristotle-virtue-aim.md), the two rankings leave the aim of virtue open. Run `python scripts/phi.py progress --group aristotle --audit` to compare the evidence and see which results count.

In [Hume’s first definition of cause](studies/hume-dependence.md), does a regular succession of events imply that the second event would have been absent without the first? A lamp can light whenever a tone sounds and still light in silence if an independent pulse reaches it. The counterexample survives even when we compare only cases with the same background.

[中文](README.md) · [Open problems](https://github.com/rravvenu-bot/Lean-PHI/issues) · [Research plan](ROADMAP.md) · [Builds](https://github.com/rravvenu-bot/Lean-PHI/actions/workflows/lean.yml)

Use `python scripts/phi.py next --recheck --first-read` to revisit a study with a missing or open verdict. Record your reading, then run `python scripts/phi.py next --id ID` to compare it with earlier work. Examples include [the move from divine power to individual effects in Ethics I.36](studies/spinoza-effect-gap.md) and [the lender’s knowledge in Kant’s false promise](studies/kant-promise.md).

Browse [the reading catalogue](LIBRARY.md), [seven comparative readings](LIBRARY.md#routes), and the [local AI workflow](research/README.md). Open `site/index.html` in a local checkout to filter by section, tradition, author or source type. Some links lead to editions or excerpts, others to publication records or catalogue searches. The catalogue counts questions, so several entries may address one book. Drafts, formal evidence and independent review have separate statuses. Run `python scripts/phi.py progress` for the three counts and their evidence, or `python scripts/phi.py next --json` for an agent brief.

In the *Mozi*, [Feigong](studies/mozi-feigong.md) moves from increasing severity to specific counts. Even a strictly increasing count starting at one guarantees only a lower bound. [Feiming](studies/mozi-feiming-order.md) cites two successful rulers. The countermodel preserves both examples and tests whether they guarantee success for every righteous ruler. Both results depend on how strongly the text states its conclusion.

The [catalogue](LIBRARY.md#mozi) keeps the verdict on each inference separate from the stage of verification. The queue gives priority to passages with identifiable premises and a conclusion. A reader’s extra assumption can create a contradiction. Check who introduced it before attributing the conflict to the author.

If I love Huo but do not love Zang, do I “love people”? One passage in the *Mozi* presents loving Huo as an example. Another appears to require loving everyone. Which step lets us transfer a claim between these passages?

We trace a small argument back to a primary text, encode competing readings in Lean 4, and look for proofs and countermodels. A proof establishes a consequence of stated assumptions. Deciding whether those assumptions capture the text takes further work.

## Join with one prompt

Paste the following into an AI assistant. You can contribute in English or Chinese. The study notes and task descriptions are currently in Chinese.

```text
Help me contribute to https://github.com/rravvenu-bot/Lean-PHI. Read AGENTS.md, TASKS.md and research/README.md. Test the author's stated inference without adding assumptions. Identify the exact unsupported step, or explain why it follows or remains open. Keep repairs separate. Give a Lean proof or countermodel with actual check results if possible, otherwise a sourced analysis marked unverified. Report changes to the three research counts. Return an issue or pull request draft in English without publishing.
```

You can also [compare two readings of negation](https://github.com/rravvenu-bot/Lean-PHI/issues/1) or [review the reconstruction of Ethics I.2](studies/spinoza-e1p02-08.md) without writing code. Add a comment to the relevant task or [open a new question](https://github.com/rravvenu-bot/Lean-PHI/issues/new/choose).

## Two starting points

| Passage | What the current reconstruction shows | Explore |
| --- | --- | --- |
| [*Mozi*, Xiaoqu](https://zh.wikisource.org/zh-hans/墨子/小取) | The shared reading has models. It conflicts with the test case of loving Huo but not Zang. An existential reading in the first passage and a universal reading in the second admit this case. | [11 theorems](LeanPhi/Mozi/Xiaoqu.lean) · [Notes](studies/mozi-xiaoqu.md) · [3 more results including a three-person countermodel](LeanPhi/Mozi/Coverage.lean) |
| [Spinoza, *Ethics* I.1–36](https://la.wikisource.org/wiki/Ethica/Pars_prima_-_De_Deo) | Each numbered proposition has a local Lean result. Some cover only one implication or one of several arguments. These 100 theorems include witnesses, countermodels and proofs connecting sections. | [Index of all 36](studies/spinoza-e1.md) · [Start with I.1](studies/spinoza-e1p1.md) · [Cross-section proofs](LeanPhi/Spinoza/E1Links.lean) |

A [second study](studies/spinoza-joint.md) checks candidate readings of the eight definitions, seven axioms and 36 propositions in [one explicit model](LeanPhi/Spinoza/Joint/All.lean). The model assumes a single substance. A stronger causal reading of I.36 fails at the end of the finite-mode chain. A [separate integer model](studies/spinoza-two-sided.md) resolves that problem for finite modes. [S05](studies/spinoza-s05.md) shows how adjacent modes can share conceptual content while modes two steps apart need not. A derivation of the full text from the opening definitions and axioms remains open.

Other targets include quantification in the later Mohist texts and comparisons across traditions under shared assumptions. We study consistency, satisfiability, derivability, independence, redundancy, implicit assumptions and unexpected consequences.

## Reproduce

With Git and [Elan](https://lean-lang.org/install/) installed, run these commands in order. No Mathlib checkout is required.

```sh
git clone https://github.com/rravvenu-bot/Lean-PHI.git
cd Lean-PHI
lake build
lake env lean Audit.lean
lake env leanchecker -v LeanPhi
```

The original 114 named results and the 148 results in the second study, including its integer models, have no axiom dependencies. Explicit hypotheses and modelling decisions still matter. The audit covers compiler-generated theorems, the import tree, both sets of 36 indexed results and the joint theorem.

For a new formal contribution, add a module under `LeanPhi/`, import it in [LeanPhi.lean](LeanPhi.lean), and add a note under `studies/`. Cite a primary passage, identify interpretive decisions and test cases, state assumptions as parameters, check `#print axioms` and report the commands you ran. Preserve existing readings and give an explicit model where possible. See [CONTRIBUTING.md](CONTRIBUTING.md) for the full review procedure.
