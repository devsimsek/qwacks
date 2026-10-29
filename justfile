# Justfile - build and render the Topic 17 QWAC paper (main.tex)
#
# The bibliography is a static IEEE-style list (bibliography.tex), so any
# LaTeX engine builds the full document with resolved citations. No biber,
# no bibtex, no network access needed.

SRC := "main.tex"

# default: full build
default: build

# full build with bibliography and resolved citations
build:
    tectonic {{SRC}}
    @echo "Wrote main.pdf"

# full build + open the PDF
render: build
    open main.pdf

# remove build artifacts and preview intermediates
clean:
    rm -f main.aux main.bbl main.bcf main.blg main.log main.out main.pdf \
        main.run.xml main.xdv main_preview.*
