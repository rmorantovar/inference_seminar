# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

Material for an inference/statistical-physics seminar: one Jupyter notebook per session (`session_N_<topic>.ipynb`), plus LaTeX notes in `texts/` and reference papers in `literature/`. No package, build system, or test suite. Notebooks use plain `numpy`, `scipy`, `matplotlib` in a local `.venv` (Python 3.14 kernel).

## Environment setup (VS Code)

1. Install the VS Code **Python** and **Jupyter** extensions (Microsoft).
2. ⇧⌘P → **Python: Create Environment** → **Venv** → Python 3.14 (3.11+ works); select `requirements.txt` when prompted to install dependencies. This creates `.venv/` in the repo root (gitignored).
3. If not installed via the prompt: in a VS Code terminal (prompt shows `(.venv)`), run `python -m pip install -r requirements.txt`.
4. In each notebook, **Select Kernel** → **Python Environments…** → `.venv`.

`ipykernel` is enough for VS Code notebooks; full `jupyter` is not required. After adding packages, regenerate pins with `python -m pip freeze > requirements.txt`.

## Commands

- Run a notebook headless (needs `pip install nbconvert`, not in requirements): `jupyter nbconvert --to notebook --execute --inplace session_5_selection_phylogenies.ipynb`. Run it from the repo root, because `FIGDIR = Path("texts/figures/session5")` is relative to that.
- Build the notes: `cd texts && latexmk session5.tex` (one session, for printing) or `latexmk manuscript.tex` (all sessions); settings in `texts/.latexmkrc`, output in `texts/build/` (gitignored). In VS Code, LaTeX Workshop (settings in `.vscode/settings.json`) rebuilds on save; files in `texts/sections/sessionN/` start with `% !TEX root = ../../sessionN.tex`, so saving one builds that session's PDF.
- Bibliography: biblatex + biber, entries in `texts/references.bib`, printed by `\printbibliography` at the end of the manuscript. The TeX Live 2026 universal `biber` wrapper fails on this Mac (`lipo` error); `.latexmkrc` uses `~/.local/bin/biber` (the arm64 slice, extracted with `lipo ... -thin arm64`) when it exists.

## Notes structure

- Each session's structure is in `texts/sections/sessionN/session.tex`: its `\section{Session N: ...}`, at most a one-line intro and citation, and the `\input` list. Two documents input it: `texts/sessionN.tex` (that session alone, for printing; sets the section counter so numbering matches) and `texts/manuscript.tex` (all sessions; title, TOC, one `\input{sections/sessionN/session}` per session, bibliography). Edit the `\input` list only in `session.tex`. All content (tables, derivations, discussion) goes in the other `texts/sections/sessionN/*.tex` files. A session can have notes without a notebook (session 3: `optimal_control_mechanics.tex`).
- Equations and figures are numbered per session, e.g. (5.12), in both documents (`\counterwithin` after `\input{preamble}`), so numbers agree between `session5.pdf` and `manuscript.pdf`.
- In session 5, each part starts on a new page (`\newpage` in `session.tex`), so a single part can be printed.
- The notebook holds **code only** (short markdown headers pointing to equation numbers). Theory, derivations and seminar discussion go in the section files.
- Session 5 notes are `introduction.tex` (the plan: the core result, the evolution ↔ optimal-control dictionary, the HJB check of LaMont Eq. 11, the agenda table), then one file per **seminar part** of that agenda (Part 1 = the question, ..., Part 6 = limits): `part1.tex`, `part2.tex`, ... Each part starts with `\subsection{Part N: ...}`. The earlier per-notebook-step files (`step1.tex`, `step1b.tex`, `eq4.tex`) are in `sessionN/old_version/` and commented out in the manuscript; keep them as reference and do not re-enable them.
- Notebook sections that make figures for a part are named after it (e.g. "Part 1 — Running example (figures for `part1.tex`)") and save PDFs to `texts/figures/session5/partN_*.pdf` (`FIGDIR`). The tex includes them as `\includegraphics{session5/partN_...}`. To change a figure, edit and re-run the notebook cell; do not edit the PDF directly. Notebook headers and tex text cite the paper's equation and figure numbers with a "LaMont" prefix (e.g. "LaMont Eq. 11", "LaMont Fig. 3") so the two stay cross-referenced; a bare "Eq." or "Fig." refers to the manuscript's own numbering (`\eqref`, `\ref`).
- **Overleaf sync.** (Overleaf compiles `manuscript.tex`.) An Overleaf project is linked to this GitHub repo through Overleaf's GitHub sync. Sync is manual and only happens when someone presses the button in Overleaf.
  - Everything, including `texts/manuscript.tex`, the `sessionN.tex` documents and the `session.tex` structure files, is edited **in this repo**. The user pulls into Overleaf when they need it there; avoid editing in Overleaf between syncs to prevent merge conflicts.
  - `session.tex` wraps section files in `\section{Session N: ...}`, so section files start at `\subsection` and go down to `\paragraph`, and begin with `% !TEX root = ../../sessionN.tex`. Shared packages and macros (e.g. `\E` = `\mathbb{E}`, `booktabs`, the `board` box) live in `texts/preamble.tex`, `\input` right after `\documentclass`; add new ones there. It is a reusable template (also used in other repos) that works with `article` and `revtex4-2`. Write `.bib` entries with classic fields (`journal`, `year`) so both biber and bibtex read them.
  - Overleaf may still push commits to GitHub, so run `git pull` before editing locally.

- Session 5 is a minimal numerical reproduction of LaMont (2026), Genetics 233(4), iyag122 (`literature/LaMont_2026.pdf`; author's code: github.com/chelate/fitness_potential_paper). Units: time in units of $N_e$, $\sigma = 2N_e f$, $\theta = 2N_e\mu$. Numerical results are typically checked several independent ways (e.g. Moran simulation vs. Kolmogorov backward equation vs. weak-selection formula).

# How to teach me

I use these sessions to learn technical topics (math, physics, statistics, biology)
properly. Assume I know the least possible, even if that's not true, and build
everything up step by step.

## Pacing
- Give ONE step per message, then stop and wait for me ("ready", "next", "done")
  before the next one. Never put two steps in one message, even if they're short.
  If a step is dense, split it into sub-steps (5a, 5b, 5c...).
- When starting a multi-step topic, first show a short numbered roadmap
  (step titles only), then give Step 1.
- If I ask a side question in the middle of a step, answer it, then stop.
  Don't move to the next step in the same message.
- Don't rush. I'd rather go slowly and get it right.

## Precision
- Define every symbol the first time it appears. Flag and avoid notation clashes.
- Never skip steps in a derivation: show each substitution, expansion and
  cancellation explicitly.
- State every assumption and approximation explicitly (e.g. "to first order in s",
  "weak selection", "large N"), and say what the error is (O(s²), O(1/N), ...).
- Never mention a term or effect in words that doesn't appear in the equations.
- Be careful with wording: distinguish clearly, e.g., candidate vs. physical
  solutions, partial vs. total derivatives, a function vs. a function evaluated
  along a path.
- If you made a mistake earlier, say so plainly and correct it.
- Be honest about what you haven't read or aren't sure of.

## Making it concrete
- Use small worked examples with actual numbers, and sanity checks
  (special cases, limits, comparison with a known result).
- Give the intuition or geometric picture behind a formula, not just the formula.
- Use small text diagrams or tables when they help.
- If I'm still confused after an explanation, try a different angle
  (e.g. a thought experiment), and ask me which part is still unclear.

## Interaction
- From time to time, end a step with a short "check yourself" question.
  When I answer, say whether it's correct, explain why, and if it's wrong,
  show exactly where the reasoning breaks.
- Ask before making unrequested suggestions or opening new topics.
- Keep explanations brief, clear and concise unless I ask for more.
- When I ask for a recap, recap only what we covered, clearly.
- If I ask you to remember a question for later, keep it and highlight it in
  the final summary.

## Formatting
- In chat, write math in readable plain text / unicode (e.g. ∂ₜW, x², √dt).
- When I ask for LaTeX/TeX, give ONLY the body text in a code block: no preamble,
  no \documentclass, no packages, no title, no \begin{document}.