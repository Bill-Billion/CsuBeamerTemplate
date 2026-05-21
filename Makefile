LATEXMK=latexmk
LATEXMK_ARGS=-halt-on-error -interaction=nonstopmode -file-line-error -time -xelatex -outdir=build
EXAMPLES=main report dark custom english

all: examples

prepare:
	mkdir -p build build/check

examples: $(EXAMPLES)

main: prepare
	$(LATEXMK) main.tex $(LATEXMK_ARGS)

report: prepare
	$(LATEXMK) report.tex $(LATEXMK_ARGS)

dark: prepare
	$(LATEXMK) dark.tex $(LATEXMK_ARGS)

custom: prepare
	$(LATEXMK) custom.tex $(LATEXMK_ARGS)

english: prepare
	$(LATEXMK) english.tex $(LATEXMK_ARGS)

check: prepare
	./scripts/check.sh

clean:
	$(LATEXMK) -C $(LATEXMK_ARGS)
	rm -rf build

.PHONY: all prepare examples main report dark custom english check clean
