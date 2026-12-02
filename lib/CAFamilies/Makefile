JULIA ?= $(HOME)/.local/bin/julia

.PHONY: check build test strict clean

check:
	bin/cafam check

strict:
	bin/cafam check --strict

build:
	bin/cafam build

test:
	$(JULIA) --project=. test/runtests.jl

clean:
	rm -rf build
