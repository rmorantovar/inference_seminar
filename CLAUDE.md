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

- Run a notebook headless (needs `pip install nbconvert`, not in requirements): `jupyter nbconvert --to notebook --execute --inplace session_4_selection_phylogenies.ipynb`
- Build the notes: `cd texts && latexmk manuscript.tex` (settings in `texts/.latexmkrc`; output goes to `texts/build/`, gitignored). manuscript.tex `\input`s files from `texts/sections/sessionN/`. In VS Code, LaTeX Workshop (settings in `.vscode/settings.json`) rebuilds on save; section files start with `% !TEX root = ../../manuscript.tex` so saving one builds the manuscript.
- Bibliography: biblatex + biber, entries in `texts/references.bib`, printed by `\printbibliography` at the end of the manuscript. The TeX Live 2026 universal `biber` wrapper fails on this Mac (`lipo` error); `.latexmkrc` uses `~/.local/bin/biber` (the arm64 slice, extracted with `lipo ... -thin arm64`) when it exists.

## Notebook / notes split (session 4 onward)

- The notebook holds **code only** (short markdown headers pointing to equation numbers). Theory, derivations and seminar discussion go in `texts/sections/sessionN/*.tex` (one folder per session), one file per notebook step (`step1.tex`, `step1b.tex`, `eq4.tex`, ...), each `\input` from `texts/manuscript.tex`.
- Notebook steps and tex sections share names ("Step 1", "Step 1b") and cite the paper's equation numbers (e.g. "Eq. 11–12") so the two stay cross-referenced. Keep this convention when adding steps.
- **Overleaf sync.** An Overleaf project is linked to this GitHub repo through Overleaf's GitHub sync. Sync is manual and only happens when someone presses the button in Overleaf.
  - Everything, including `texts/manuscript.tex` (preamble, title, the `\input` list), is edited **in this repo**. The user pulls into Overleaf when they need it there; avoid editing in Overleaf between syncs to prevent merge conflicts.
  - The manuscript wraps section files in `\section{Session N: ...}`, so section files start at `\subsection` and go down to `\paragraph`. Shared packages and macros (e.g. `\E` = `\mathbb{E}`, `booktabs`, the `board` box) live in `texts/preamble.tex`, `\input` right after `\documentclass`; add new ones there. It is a reusable template (also used in other repos) that works with `article` and `revtex4-2`. Write `.bib` entries with classic fields (`journal`, `year`) so both biber and bibtex read them.
  - Overleaf may still push commits to GitHub, so run `git pull` before editing locally.

- Session 4 is a minimal numerical reproduction of LaMont (2026), Genetics 233(4), iyag122 (`literature/LaMont_2026.pdf`; author's code: github.com/chelate/fitness_potential_paper). Units: time in units of $N_e$, $\sigma = 2N_e f$, $\theta = 2N_e\mu$. Numerical results are typically checked several independent ways (e.g. Moran simulation vs. Kolmogorov backward equation vs. weak-selection formula).
