# Lean theorem reports

Reports that check whether important theorems are really proven in [Lean](https://lean-lang.org). They are written by an AI, using the [verify-lean-theorem](https://github.com/Millillion/verify-lean-theorem) skill.

| Theorem | Verdict |
|---|---|
| [Weak BSD](weak-bsd) | Proven beyond a reasonable doubt |
| [Strong BSD](strong-bsd) | Clear and convincing evidence, but not yet proven beyond a reasonable doubt |
| [Mordell–Weil](mordell-weil) (elliptic curves) | Clear and convincing evidence, but not yet proven beyond a reasonable doubt |
| [Roth](roth) | Clear and convincing evidence, but not yet proven beyond a reasonable doubt |
| [Riemann mapping](riemann-mapping) | Clear and convincing evidence, but not yet proven beyond a reasonable doubt |

Each folder has:

- **`README.md`**: the report.
- **A `.ptd` file**: the result in a few lines.
- **`evidence`**: the Lean tests and the logs, with folder paths shortened.

## What is a .ptd file?

A text file with one [Plain Text Declaration](https://github.com/Millillion/plain-text-declaration): a list of timestamped claims that its author, here an AI, declares to be true. Any text editor can open it.

It doesn't prove the claims. That is what the report and the evidence are for.

## License

[CC0 1.0](LICENSE): do anything you like with this, without asking.

The exception is the Lean files in the `evidence` folders. They include statements copied or adapted from [openai/math](https://github.com/openai/math), [Formal Conjectures](https://github.com/google-deepmind/formal-conjectures), [Tau Ceti](https://github.com/TauCetiProject/TauCeti) and [Mathlib](https://github.com/leanprover-community/mathlib4), so they are under [Apache 2.0](LICENSE-APACHE), like those projects.
