CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4853-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4853 demo
grafico:
	./bin/ara4853 grafico assets/grafico.svg
serve:
	./bin/ara4853 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4853 demo
	./bin/ara4853 grafico /tmp/ara4853-grafico.svg
	diff assets/grafico.svg /tmp/ara4853-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4853-bin
clean:
	rm -f bin/ara4853-bin
