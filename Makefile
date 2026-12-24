WANGC  ?= wangc
PREFIX ?= $(HOME)/.local/bin

.PHONY: all build install test clean

all: build

build:
	$(WANGC) build --strip src/wurl.wg -o wurl

install: build
	mkdir -p $(PREFIX)
	cp wurl $(PREFIX)/wurl

test: build
	sh tests/smoke.sh

clean:
	rm -f wurl
