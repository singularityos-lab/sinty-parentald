BIN := sinty-parentald
PREFIX ?= /usr
FOUNDATION ?= foundation
FOUNDATIONC ?= foundationc

.PHONY: all build test check install clean

all: build

build:
	$(FOUNDATION) build . -o $(BIN)

test:
	$(FOUNDATION) test .

check:
	$(FOUNDATIONC) format --check .
	$(FOUNDATIONC) lint .

install: build
	install -Dm755 $(BIN) $(DESTDIR)$(PREFIX)/libexec/$(BIN)
	install -Dm644 packaging/sinty-parentald.conf $(DESTDIR)$(PREFIX)/share/dbus-1/system.d/sinty-parentald.conf
	install -Dm644 packaging/dev.sinty.Parental1.service $(DESTDIR)$(PREFIX)/share/dbus-1/system-services/dev.sinty.Parental1.service

clean:
	rm -f $(BIN)
