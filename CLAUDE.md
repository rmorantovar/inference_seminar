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
- Build the notes: `cd texts && latexmk -pdf manuscript.tex` (manuscript.tex `\input`s files from `texts/sections/sessionN/`)

## Notebook / notes split (session 4 onward)

- The notebook holds **code only** (short markdown headers pointing to equation numbers). Theory, derivations and seminar discussion go in `texts/sections/sessionN/*.tex` (one folder per session), one file per notebook step (`step1.tex`, `step1b.tex`, `eq4.tex`, ...), each `\input` from `texts/manuscript.tex`.
- Notebook steps and tex sections share names ("Step 1", "Step 1b") and cite the paper's equation numbers (e.g. "Eq. 11–12") so the two stay cross-referenced. Keep this convention when adding steps.
- **Overleaf ownership split.** An Overleaf project is linked to this GitHub repo through Overleaf's GitHub sync. Sync is manual and only happens when someone presses the button in Overleaf. To avoid merge conflicts, each file is edited on one side only:
  - `texts/sections/**/*.tex` are edited **only in this repo**. Their headers say "Edit here, not in Overleaf." The manuscript wraps them in `\section{Session N: ...}`, so section files start at `\subsection` and go down to `\paragraph`. They can use only packages and macros from the manuscript preamble, such as `\E` (= `\mathbb{E}`) and `booktabs`. If one needs something else, ask the user to add it in Overleaf.
  - The manuscript (`texts/manuscript.tex`: preamble, title, the `\input` list, and any prose around the sections) is edited **only in Overleaf**. Don't modify it here. If a new section needs an `\input` line, tell the user to add it in Overleaf.
  - Overleaf pushes its changes to GitHub as commits, so run `git pull` before editing locally. After pushing, the user pulls the changes into Overleaf from Overleaf's GitHub menu.
- Session 4 is a minimal numerical reproduction of LaMont (2026), Genetics 233(4), iyag122 (`literature/LaMont_2026.pdf`; author's code: github.com/chelate/fitness_potential_paper). Units: time in units of $N_e$, $\sigma = 2N_e f$, $\theta = 2N_e\mu$. Numerical results are typically checked several independent ways (e.g. Moran simulation vs. Kolmogorov backward equation vs. weak-selection formula).
