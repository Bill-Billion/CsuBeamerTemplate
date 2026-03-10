LATEXMK_ARGS=-halt-on-error -time -xelatex -outdir=build

all: build

prepare:
	mkdir -p build

build: prepare
	latexmk main.tex $(LATEXMK_ARGS)
	cp build/main.pdf .

clean:
	latexmk -C $(LATEXMK_ARGS)

.PHONY: all prepare build clean
