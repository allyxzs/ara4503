CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4503-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4503 demo
grafico:
	./bin/ara4503 grafico assets/grafico.svg
serve:
	./bin/ara4503 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4503 demo
	./bin/ara4503 grafico /tmp/ara4503-grafico.svg
	diff assets/grafico.svg /tmp/ara4503-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4503-bin
clean:
	rm -f bin/ara4503-bin
