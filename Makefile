CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3527-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3527 demo
grafico:
	./bin/ara3527 grafico assets/grafico.svg
serve:
	./bin/ara3527 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3527 demo
	./bin/ara3527 grafico /tmp/ara3527-grafico.svg
	diff assets/grafico.svg /tmp/ara3527-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3527-bin
clean:
	rm -f bin/ara3527-bin
