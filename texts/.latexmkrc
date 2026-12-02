# latexmk config for the notes. Run from texts/: latexmk manuscript.tex
$pdf_mode = 1;
$out_dir = 'build';
# Bibliography: biblatex + biber, reading references.bib.
$bibtex_use = 2;
# The TeX Live 2026 universal biber wrapper fails with recent macOS lipo
# ("extracting arm64 binary with lipo failed"). Workaround: extract the native
# binary once with
#   lipo /usr/local/texlive/2026/bin/universal-darwin/biber -thin arm64 -output ~/.local/bin/biber
# and it is picked up here; otherwise the default biber is used.
my $local_biber = "$ENV{HOME}/.local/bin/biber";
$biber = (-x $local_biber ? $local_biber : 'biber') . ' %O %S';
