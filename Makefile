CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara6156
test:
	$(CRYSTAL) spec
demo:
	./bin/ara6156 demo
grafico:
	./bin/ara6156 grafico assets/grafico.svg
serve:
	./bin/ara6156 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara6156 demo
	./bin/ara6156 grafico /tmp/ara6156-grafico.svg
	diff assets/grafico.svg /tmp/ara6156-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara6156-bin
clean:
	rm -f bin/ara6156
