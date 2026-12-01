# ============================================================================
# SZTU-Thesis 顶层 Makefile
# ============================================================================

.PHONY: all thesis clean wordcount zip

all:
	@bash build.sh

thesis:
	@bash build.sh 05

clean:
	@bash texclear.sh

wordcount:
	@texcount -ch -inc "本科/05-毕业论文/main.tex"

zip: clean
	@rm -f SZTU-Thesis.zip
	@zip -qr SZTU-Thesis.zip README.md LICENSE build.sh texclear.sh Makefile .vscode template 本科 研究生
	@echo "已打包生成 SZTU-Thesis.zip"
