LATEXMK_ARGS=-halt-on-error -time -xelatex -outdir=build

all: build report

prepare:
	mkdir -p build

build: prepare
	latexmk main.tex $(LATEXMK_ARGS)
	cp build/main.pdf .

report: prepare
	latexmk report.tex $(LATEXMK_ARGS)
	cp build/report.pdf .

clean:
	latexmk -C $(LATEXMK_ARGS)
	rm -f main.pdf report.pdf

.PHONY: all prepare build report clean
