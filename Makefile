# ============================================================================
# 深圳技术大学本科毕业论文（设计）LaTeX 模板 Makefile
# ============================================================================

THESIS   := sztuthesis_main
TEX_DIR  := content

.PHONY: all pvc view wordcount clean cleanall coverimg zip

all: $(THESIS).pdf

$(THESIS).pdf: $(THESIS).tex $(wildcard $(TEX_DIR)/*.tex) $(wildcard *.bib) SZTUthesis.cls
	@bash ./build.sh

pvc:
	latexmk -xelatex -pvc $(THESIS).tex

view: $(THESIS).pdf
	@if command -v open >/dev/null 2>&1; then \
		open $(THESIS).pdf; \
	elif command -v xdg-open >/dev/null 2>&1; then \
		xdg-open $(THESIS).pdf; \
	else \
		echo "请手动打开 $(THESIS).pdf"; \
	fi

wordcount:
	@texcount $(THESIS).tex -inc -ch-only | awk '/total/ {getline; print "纯中文字数\t\t\t:",$$4}'
	@texcount $(THESIS).tex -inc -chinese | awk '/total/ {getline; print "总字数（英文单词 + 中文字）\t:",$$4}'

coverimg:
	@bash ./build.sh --coverimg

clean:
	@bash ./texclear.sh

cleanall: clean
	@rm -f $(THESIS).pdf

zip:
	git archive --format=zip --output=thesis.zip HEAD
