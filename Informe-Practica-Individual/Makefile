MAIN = informe-practica-individual
TEXINPUTS = ./ieee//:

all:
	TEXINPUTS=$(TEXINPUTS) pdflatex -interaction=nonstopmode $(MAIN).tex
	TEXINPUTS=$(TEXINPUTS) pdflatex -interaction=nonstopmode $(MAIN).tex

clean:
	rm -f *.aux *.log *.out *.toc *.fls *.fdb_latexmk

.PHONY: all clean
